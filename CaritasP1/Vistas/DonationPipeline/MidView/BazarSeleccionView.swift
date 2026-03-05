import SwiftUI
import MapKit

struct BazarSeleccionView: View {
    @Binding var folioActual: folio
    @ObservedObject var listaCate: CategoriasModel
    var images: [Image]
    @StateObject var bazarViewModel = BazarViewModel()
    @State var bazarSeleccionado: bazar? = nil
    @State var mostrarQuestion = false
    @State var nombre: String = ""
    @State var telefono: String = ""
    @State var Anonimo = false

    let Mty = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 25.659099, longitude: -100.368795),
        span: MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.2)
    )

    var categoriaMap: [Int: String] {
        listaCate.categorias.reduce(into: [Int: String]()) { result, categoria in
            if let key = categoria.db_id_categoria { result[key] = categoria.nombre }
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 15) {
                    // Bazar Selection Section
                    GroupBox {
                        Map(initialPosition: MapCameraPosition.region(Mty)) {
                            ForEach(bazarViewModel.bazares) { bazar in
                                let coordinate = CLLocationCoordinate2D(latitude: bazar.coordenadas_x,
                                                                        longitude: bazar.coordenadas_y)
                                Annotation(bazar.nombre, coordinate: coordinate) {
                                    Button {
                                        seleccionar(bazarSeleccionado: bazar)
                                        self.bazarSeleccionado = bazar
                                    } label: {
                                        let bg = bazar.seleccionBazar ? Color.red : Color.color
                                        if let idCat = bazar.id_categoria,
                                           let name = categoriaMap[idCat] {
                                            Image(name)
                                                .resizable()
                                                .frame(width: 25, height: 25)
                                                .background(bg)
                                                .clipShape(Circle())
                                        } else {
                                            Image(systemName:"questionmark.circle")
                                                .frame(width: 25, height: 25)
                                                .background(bg)
                                                .clipShape(Circle())
                                        }
                                    }
                                }
                            }
                        }
                        .frame(height: 300)
                    } label: {
                        Label("Seleccione el bazar de su preferencia", systemImage: "checklist")
                            .foregroundColor(.color1)
                            .font(.title3)
                            .bold()
                    }
                    
                    // Personal Data Section
                    GroupBox {
                        VStack(alignment: .leading, spacing: 10) {
                            Button {
                                Anonimo.toggle()
                            } label: {
                                HStack {
                                    Image(systemName: Anonimo ? "checkmark.square" : "square")
                                        .foregroundColor(.color1)
                                    Text("Donación Anónima")
                                        .font(.headline)
                                        .foregroundColor(.primary)
                                    Spacer()
                                }
                            }
                            
                            if !Anonimo {
                                Divider()
                                    .padding(.vertical, 5)
                                
                                Text("Nombre")
                                    .font(.title2)
                                TextField("Nombre", text: $nombre)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                
                                Text("Teléfono")
                                    .font(.title2)
                                TextField("Teléfono", text: $telefono)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .keyboardType(.phonePad)
                            }
                        }
                        .padding()
                    } label: {
                        HStack {
                            Image(systemName: "person.fill")
                            Text("Ingresar datos personales")
                                .font(.title2)
                                .foregroundColor(.color1)
                        }
                        .padding(.vertical)
                    }
                    
                    NavigationLink(destination: FolioView(folioActual: $folioActual, listaCate: listaCate, selectedBazar: bazarSeleccionado, images: images)) {
                        Text("Confirmar Donación")
                            .padding()
                            .background(Color.color1)
                            .foregroundColor(.white)
                            .cornerRadius(20)
                    }
                    .padding(.top, 10)
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color.color1, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Button {
                        mostrarQuestion = true
                    } label: { Image(systemName: "questionmark").foregroundStyle(.white) }
                    .sheet(isPresented: $mostrarQuestion) { Contacto() }
                }
                ToolbarItem(placement: .principal) {
                    Text("Donación").foregroundColor(.white).font(.title)
                }
            }
            .onAppear {
                Task { await bazarViewModel.fetch(); await listaCate.fetchFromSupabase() }
            }
        }
    }

    func seleccionar(bazarSeleccionado: bazar) {
        if let index = bazarViewModel.bazares.firstIndex(where: { $0.id_bazar == bazarSeleccionado.id_bazar }) {
            let estabaSeleccionado = bazarViewModel.bazares[index].seleccionBazar
            for i in bazarViewModel.bazares.indices { bazarViewModel.bazares[i].seleccionBazar = false }
            if !estabaSeleccionado { bazarViewModel.bazares[index].seleccionBazar = true }
        }
    }
}

#Preview {
    BazarSeleccionView(
        folioActual: .constant(folio(id_folio: nil, id_donador: 1, fecha_in: Date(), fecha_out: nil, status: 1, desc: "Preview")),
        listaCate: CategoriasModel(),
        images: []
    )
}

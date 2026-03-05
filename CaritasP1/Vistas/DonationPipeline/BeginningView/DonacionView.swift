import SwiftUI

struct DonacionView: View {
    @EnvironmentObject var usuarioVM: UsuariosViewModel
    
    @State private var isShowingCamera = false
    @State var images: [Image] = []
    @State var texto = ""
    @State var VistaCate = false
    @StateObject var listaCate = CategoriasModel()
    @State var mostrarQuestion = false
    @State var shouldNavigate = false
    
    @State var folioActual: folio

    init() {
        _folioActual = State(initialValue: folio(
            id_folio: nil,
            id_donador: nil,
            fecha_in: Date(),
            fecha_out: nil,
            status: 1,
            desc: ""
        ))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 10) {
                    Image(systemName: "camera.viewfinder")
                        .resizable()
                        .frame(width: 100, height: 100)
                        .symbolEffect(.scale.up.wholeSymbol, options: .repeat(.periodic(delay: 5.0)))
                        .padding(.vertical, 20)
                    
                    Text("Por lo menos 2 imágenes, por favor")
                        .foregroundColor(.gray)
                        .font(.caption)
                    
                    Button {
                        self.isShowingCamera = true
                    } label: {
                        HStack {
                            Image(systemName: "paperclip")
                                .foregroundStyle(.black)
                            Text("Tomar foto")
                                .foregroundStyle(.black)
                        }
                        .padding(20)
                        .background(Color.color1.opacity(0.4))
                        .cornerRadius(30)
                    }
                    .padding(.bottom, 15)
                    .sheet(isPresented: $isShowingCamera) {
                        ImagePicker(isShowing: $isShowingCamera, images: $images)
                    }
                    
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 120))], spacing: 10) {
                        ForEach(0..<images.count, id: \.self) { i in
                            images[i]
                                .resizable()
                                .scaledToFill()
                                .frame(width: 120, height: 120)
                                .clipped()
                                .cornerRadius(10)
                        }
                    }
                    
                    GroupBox {
                        Button {
                            VistaCate = true
                        } label: {
                            HStack {
                                Image(systemName: "plus")
                                Text("Agregar Categoría")
                                Spacer()
                            }
                            .padding(10)
                        }
                        .sheet(isPresented: $VistaCate) {
                            CategoriasDView(agregaCategoria: listaCate)
                        }
                        
                        GroupBox {
                            Text("Has seleccionado:")
                                .padding(.bottom, 5)
                            if listaCate.seleccionadas.isEmpty {
                                Text("Ninguna categoría seleccionada.")
                                    .foregroundColor(.gray)
                            } else {
                                ForEach(listaCate.seleccionadas, id: \.self) { categoria in
                                    HStack {
                                        Image(systemName: "checkmark")
                                        Text(categoria.nombre)
                                            .foregroundColor(.color1)
                                        Spacer()
                                    }
                                }
                            }
                        }
                    } label: {
                        Label("Categorías", systemImage: "checklist")
                            .foregroundColor(.color1)
                            .font(.title3)
                            .bold()
                    }
                    
                    GroupBox {
                        TextEditor(text: $texto)
                            .frame(height: 100)
                            .padding(8)
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.gray, lineWidth: 1)
                            )
                    } label: {
                        VStack(alignment: .leading) {
                            Label("Descripción", systemImage: "pencil")
                                .font(.title3)
                                .bold()
                                .foregroundColor(.color1)
                            Text("Describa brevemente su donación.")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                    
                    Button {
                        // Update folio with current values
                        folioActual.desc = texto
                        folioActual.id_donador = usuarioVM.UsuarioActual?.id_usuario
                        print("📝 Button tapped - Updated folio:")
                        print("   - desc: '\(texto)'")
                        print("   - id_donador: \(folioActual.id_donador ?? -1)")
                        print("   - usuarioVM.UsuarioActual?.id_usuario: \(usuarioVM.UsuarioActual?.id_usuario ?? -1)")
                        shouldNavigate = true
                    } label: {
                        Text("Continuar")
                            .padding()
                            .background(Color.color1)
                            .foregroundColor(.white)
                            .cornerRadius(20)
                    }
                    .padding(.top, 20)
                    
                    NavigationLink(destination: BazarSeleccionView(folioActual: $folioActual, listaCate: listaCate, images: images), isActive: $shouldNavigate) {
                        EmptyView()
                    }
                }
                .padding()
            }
            .onAppear {
                folioActual.id_donador = usuarioVM.UsuarioActual?.id_usuario
                print("👤 User ID set: \(folioActual.id_donador ?? -1)")
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color.color1, for: .navigationBar)
            .toolbar {
                ToolbarItem() {
                    Button {
                        mostrarQuestion = true
                    } label: { Image(systemName: "questionmark").foregroundStyle(.white) }
                    .sheet(isPresented: $mostrarQuestion) { Contacto() }
                }
                ToolbarItem(placement: .principal) {
                    Text("Donación").foregroundColor(.white).font(.title2)
                }
            }
        }
        .onAppear {
            folioActual.id_donador = usuarioVM.UsuarioActual?.id_usuario
            print("👤 User ID set: \(folioActual.id_donador ?? -1)")
        }
        .onReceive(usuarioVM.$UsuarioActual) { user in
            folioActual.id_donador = user?.id_usuario
            print("👤 User ID updated via onReceive: \(folioActual.id_donador ?? -1)")
        }
    }
    
}


#Preview {
    DonacionView().environmentObject(UsuariosViewModel())
}

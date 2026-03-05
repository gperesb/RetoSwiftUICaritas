//
//  BazaresView.swift
//  CaritasP1
//
//  Created by Ale Ordaz on 19/10/25.
//

import SwiftUI
import MapKit

struct BazaresView: View {
    let Mty = MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 25.659099, longitude: -100.368795),
            span: MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.2)
        )
    
    @StateObject var bazarViewModel = BazarViewModel()
    @StateObject var categoriaViewModel = CategoriasModel()
    @State var mostrarQuestion : Bool = false
    @State var bazarSeleccionado: bazar? = nil
    @State var mostrarPerfil : Bool = false //CAMBIO

    var categoriaMap: [Int: String] {
        return categoriaViewModel.categorias.reduce(into: [Int: String]()) { result, categoria in
            if let key = categoria.db_id_categoria {
                result[key] = categoria.nombre
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack{
                    Text("Bazares")
                        .font(Font.largeTitle.bold())
                        .padding(.leading)
                    Image("pajaro")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50)
                    Spacer()
                }
                Divider()
                
                Map(initialPosition: .region(Mty)) {
                    ForEach(bazarViewModel.bazares) { bazar in
                
                        Annotation(bazar.nombre, coordinate: CLLocationCoordinate2D(
                            latitude: bazar.coordenadas_x,
                            longitude: bazar.coordenadas_y
                        )){
                            Button {
                                bazarSeleccionado = bazar
                            } label: {
                                if let idCategoria = bazar.id_categoria,
                                   let nombreImagen = categoriaMap[idCategoria] {

                                    Image(nombreImagen)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)
                                        .frame(width: 25, height: 25)
                                        .background(.color)
                                        .clipShape(Circle())
                                } else {
                                    Image(systemName:"questionmark.circle")
                                        .foregroundStyle(.white)
                                        .frame(width: 25, height: 25)
                                        .background(.color)
                                        .clipShape(Circle())
                                }
                            }
                        }
                    }
                    
                }
                .sheet(item: $bazarSeleccionado) { bazar in
                            InfoBazares(bazarSeleccionado: bazar)
                                .presentationDetents([.fraction(0.50), .medium, .large])
                                .presentationDragIndicator(.visible)
                }

                    
            }
            .padding(.top)
            
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color.color, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        mostrarQuestion = true
                    } label: {
                        Image(systemName: "questionmark")
                            .foregroundStyle(.white)
                    }
                    .sheet(isPresented: $mostrarQuestion) {
                        Contacto()
                            .presentationDetents([.fraction(0.30), .medium, .large])
                        
                            .presentationDragIndicator(.visible)
                    }
                }
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        mostrarPerfil = true
                    } label: {
                        Image(systemName: "person")
                            .foregroundStyle(.white)
                    }
                }
            }
        }
        .onAppear{
            Task{
                await bazarViewModel.fetch()
                await categoriaViewModel.fetchFromSupabase()
            }
        }
        .sheet(isPresented: $mostrarPerfil) {
            PerfilView()
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
    }
}
    

#Preview {
    BazaresView()
}

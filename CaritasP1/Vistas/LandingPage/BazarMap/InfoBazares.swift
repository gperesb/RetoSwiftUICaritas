//
//  InfoBazares.swift
//  CaritasP1
//
//  Created by Alumno on 07/11/25.
//

import SwiftUI
import MapKit

struct InfoBazares: View {
    let bazarSeleccionado : bazar
    @StateObject var categoriaViewModel = CategoriasModel()
    var categoriaMap: [Int: String] {
        return categoriaViewModel.categorias.reduce(into: [Int: String]()) { result, categoria in
            if let key = categoria.db_id_categoria {
                result[key] = categoria.nombre
            }
        }
    }
    
    var Mty: MKCoordinateRegion {
        return MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: bazarSeleccionado.coordenadas_x, longitude: bazarSeleccionado.coordenadas_y),
        span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
        )
    }
    
    
    var body: some View {
        NavigationStack {
            VStack {
                    Text(bazarSeleccionado.nombre)
                        .font(.title)
                        .bold()
                    Text(bazarSeleccionado.direccion)
                        .font(.title3)
                if let idCategoria = bazarSeleccionado.id_categoria,
                   let nombreImagen = categoriaMap[idCategoria] {
                    Text(nombreImagen)
                } else {
                }
                
                Divider()
                
                Map(initialPosition: .region(Mty)) {
                        Annotation(bazarSeleccionado.nombre, coordinate: CLLocationCoordinate2D(
                            latitude: bazarSeleccionado.coordenadas_x,
                            longitude: bazarSeleccionado.coordenadas_y)){
                                if let idCategoria = bazarSeleccionado.id_categoria,
                                   let nombreImagen = categoriaMap[idCategoria] {
                                    Image(nombreImagen)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)
                                        .frame(width: 35, height: 35)
                                        .background(.color)
                                        .clipShape(Circle())
                                } else {
                                    Image(systemName:"questionmark.circle")
                                        .foregroundStyle(.white)
                                        .frame(width: 40, height: 40)
                                        .background(.color)
                                        .clipShape(Circle())
                                }
                            }
                    
                    }
                }

                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150, height: 70)
                    
            }
            .padding()
            .onAppear {
                    Task {
                        await categoriaViewModel.fetchFromSupabase()
                    }
                }
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color.color, for: .navigationBar)
        }
    }


#Preview {
    InfoBazares(bazarSeleccionado: bazar(nombre: "Bazar 1", coordenadas_x: 25.659099, coordenadas_y: -100.368795, direccion: "Calle: Av. México 1234", id_categoria: 7))
}

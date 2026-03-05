//
//  DonacionesView.swift
//  CaritasP1
//
//  Created by Alumno on 24/11/25.
//

import SwiftUI

struct DonacionesView: View {
    
    let foliosDePrueba: [folio] = [
        folio(id: UUID(), id_folio: 1, id_donador: 4, fecha_in: Date(), fecha_out: nil, status: 1),
        folio(id: UUID(), id_folio: 2, id_donador: 7, fecha_in: Date(), fecha_out: nil, status: 1),
        folio(id: UUID(), id_folio: 3, id_donador: 2, fecha_in: Date(), fecha_out: nil, status: 2)
    ]
    @State var mostrarQuestion: Bool = false
    @State var mostrarPerfil: Bool = false
    @State var statusSeleccion = "Pendiente"
    
    @StateObject var folioViewModel = FolioViewModel()
    @StateObject var statusViewModel = CatStatusViewModel()
    
    var StatusMap: [Int: String] {
        return statusViewModel.statuses.reduce(into: [Int: String]()) { result, status in
            result[status.id_status] = status.nombre
        }
    }
    
    
    var body: some View {
        NavigationStack {
            VStack {
                
                HStack{
                    Text("Donaciones")
                        .font(.largeTitle.bold())
                        .padding(.leading)
                    Image("pajaro")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50)
                    Spacer()
                }
                
                
                HStack {
                    ForEach(["Pendiente", "Entregado", "Cancelado"], id: \.self) { estado in
                        Button {
                            statusSeleccion = estado
                        } label: {
                            Text(estado)
                                .foregroundStyle(.white)
                                .padding(15)
                                .background(statusSeleccion == estado ? .color : .color.opacity(0.6))
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                        }
                        Spacer()
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)
                
                // -------- LISTA --------
                List(foliosDePrueba) { folio in
                    NavigationLink {
                        FolioInfoView(folioSeleccionado: folio)
                    } label: {
                        VStack(alignment: .leading) {
                            Text("Folio \(folio.id_folio)")
                                .font(.headline)
                            Text(folio.fecha_in.formatted(date: .numeric, time: .omitted))
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .listRowBackground(Color.white)
                }
                .scrollContentBackground(.hidden)
                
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
            .sheet(isPresented: $mostrarPerfil) {
                PerfilView()
                    .presentationDetents([.medium, .large])
                    .presentationDragIndicator(.visible)
            }
        }  }
}

#Preview {

    DonacionesView()

}

//
//  FolioInfoView.swift
//  CaritasP1
//
//  Created by Alumno on 24/11/25.
//

import SwiftUI

struct FolioInfoView: View {

    var folioSeleccionado : folio
    @StateObject var statusViewModel = CatStatusViewModel()
 
    
    var StatusMap: [Int: String] {
        return statusViewModel.statuses.reduce(into: [Int: String]()) { result, status in
            result[status.id_status] = status.nombre
        }
    }

    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            
        
            HStack {
                Text("N° Folio:")
                    .bold()
                Text("\(folioSeleccionado.id_folio)")
            }
            .font(.largeTitle)
            .padding(.top, 20)
        
            .bold()
            .padding(25)
                        
            Rectangle()
                .frame(height: 5)
                .foregroundColor(.color)
                .padding(.horizontal)
            

            HStack {
                Text("Fecha de creación:")
                    .bold()
                Text(folioSeleccionado.fecha_in, format: Date.FormatStyle()
                    .day(.twoDigits)
                    .month(.twoDigits)
                    .year(.twoDigits)
                )            }
            .font(.system(size: 20))
            .padding()
            
            
            HStack {
                Text("Fecha de Entrega:")
                .bold()
                if let fechaSalida = folioSeleccionado.fecha_out {
                    Text(fechaSalida, format: Date.FormatStyle()
                        .day(.twoDigits)
                        .month(.twoDigits)
                        .year(.twoDigits)
                    )
                } else {
                    Text("N/A")
                        .foregroundColor(.gray)
                }
            }
            .font(.system(size: 20))
            .padding()
                        
            HStack {
                Text("Estatus:")
                    .bold()
                Text(StatusMap[folioSeleccionado.status!] ?? "Cargando...")
            }
            .font(.system(size: 20))
            .padding()
                

            Spacer()
        }
        .padding()
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(Color.color, for: .navigationBar)
        .onAppear{
            Task{
                await statusViewModel.fetch()
            }
        }
    }
     
}

#Preview {
    FolioInfoView(folioSeleccionado:
        folio(id: UUID(), id_folio: 1, id_donador: 4, fecha_in: Date(), fecha_out: nil, status: 1)
    )
}

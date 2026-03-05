//
//  CategoriasDView.swift
//  CaritasP1
//
//  Created by Ale Ordaz on 28/10/25.
//

import SwiftUI



import SwiftUI

struct CategoriasDView: View {
    @ObservedObject var agregaCategoria: CategoriasModel
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                GroupBox(
                    label: Label("Selecciona las categorías que deseas donar", systemImage: "checklist.checked")
                        .foregroundColor(.color1)
                        .font(.title2)
                        .bold()
                ) {
                    VStack(alignment: .leading, spacing: 16) {
                        ForEach(agregaCategoria.categorias.indices, id: \.self) { index in
                            HStack {
                                Image(systemName: agregaCategoria.categorias[index].seleccionado ? "checkmark.square.fill" : "square")
                                    .foregroundColor(.color1)
                                    .onTapGesture {
                                        agregaCategoria.categorias[index].seleccionado.toggle()
                                    }
                                Text(agregaCategoria.categorias[index].nombre)
                                    .font(.body)
                            }
                            .padding(.horizontal)
                        }

                        Button(action: {
                            dismiss()
                        }) {
                            Text("Guardar")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.color1.opacity(0.8))
                                .foregroundColor(.white)
                                .cornerRadius(30)
                        }
                        .padding(.top, 20)
                    }
                    .padding()
                }
                .padding()
            }
            .navigationTitle("Categorías")
        }
    }
}



#Preview {
    CategoriasDView(agregaCategoria: CategoriasModel())
}

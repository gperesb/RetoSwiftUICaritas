//
//  ProductosPView.swift
//  CaritasP1
//
//  Created by Ale Ordaz on 21/10/25.
//

import SwiftUI

struct ProductosPView: View {
    let secciones: [SeccionProhibidos] = [
        .init(
            titulo: "Seguridad e higiene",
            icono: "exclamationmark.triangle.fill",
            color: .orange,
            items: [
                "Medicamentos caducados o sin empaque original",
                "Productos de higiene abiertos o usados",
                "Artículos que representen riesgo sanitario"
            ]
        ),
        .init(
            titulo: "Alimentos",
            icono: "xmark.octagon.fill",
            color: .red,
            items: [
                "Alimentos preparados",
                "Productos perecederos sin cadena de frío",
                "Latas abolladas, oxidadas o sin etiqueta"
            ]
        ),
        .init(
            titulo: "Ropa y calzado",
            icono: "tshirt",
            color: .blue,
            items: [
                "Ropa sucia, muy desgastada o rota",
                "Zapatos sin par o con suela muy dañada"
            ]
        ),
        .init(
            titulo: "Otros",
            icono: "nosign",
            color: .gray,
            items: [
                "Objetos que promuevan violencia o discriminación",
                "Artículos en mal estado que no puedan reutilizarse"
            ]
        )
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {

                    // Tarjeta de advertencia principal
                    HStack(alignment: .top, spacing: 14) {
                        Image(systemName: "hand.raised.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 42, height: 42)
                            .padding(8)
                            .background(Color.red.opacity(0.15))
                            .clipShape(Circle())
                            .foregroundColor(.red)

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Productos no aceptados")
                                .font(.system(size: 20, weight: .bold, design: .rounded))

                            Text("Para cuidar la seguridad, dignidad y salud de las personas que reciben los apoyos, algunos productos no pueden ser aceptados en el centro de acopio.")
                                .font(.system(size: 14, weight: .regular, design: .rounded))
                                .foregroundColor(.gray)
                        }

                        Spacer(minLength: 0)
                    }
                    .padding()
                    .background(Color.color.opacity(0.06))
                    .clipShape(.rect(cornerRadius: 18))
                    .padding(.top, 12)

                    // Lista de secciones
                    VStack(spacing: 16) {
                        ForEach(secciones) { seccion in
                            SeccionProhibidosView(seccion: seccion)
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .navigationTitle("Productos prohibidos")
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color.color, for: .navigationBar)
        }
    }
}

// MODELO
struct SeccionProhibidos: Identifiable {
    let id = UUID()
    let titulo: String
    let icono: String
    let color: Color
    let items: [String]
}

// COMPONENTE
struct SeccionProhibidosView: View {
    let seccion: SeccionProhibidos

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: seccion.icono)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 26, height: 26)
                    .padding(6)
                    .background(seccion.color.opacity(0.12))
                    .clipShape(Circle())
                    .foregroundColor(seccion.color)

                Text(seccion.titulo)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))

                Spacer()
            }

            VStack(alignment: .leading, spacing: 6) {
                ForEach(seccion.items, id: \.self) { item in
                    HStack(alignment: .top, spacing: 8) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.red)

                        Text(item)
                            .font(.system(size: 13, weight: .regular, design: .rounded))
                            .foregroundColor(.gray)
                    }
                }
            }
        }
        .padding()
        .background(Color.color.opacity(0.05))
        .clipShape(.rect(cornerRadius: 16))
    }
}

#Preview {
    ProductosPView()
}

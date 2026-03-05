//
//  NosotrosView.swift
//  CaritasP1
//
//  Created by Ale Ordaz on 21/10/25.
//

import SwiftUI

struct NosotrosView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Encabezado con logo
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 220)
                        .padding(.top, 10)

                    // Tarjeta principal
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Sobre Cáritas de Monterrey")
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundColor(.black)

                        Text("Somos un organismo de la Iglesia Católica que, fundamentado en el amor, brinda servicios asistenciales, de promoción humana y desarrollo comunitario a las personas más vulnerables, sin distinción de credo o religión.")
                            .font(.system(size: 15, weight: .regular, design: .rounded))
                            .foregroundColor(.gray)
                    }
                    .padding()
                    .background(Color.color.opacity(0.06))
                    .clipShape(.rect(cornerRadius: 18))

                    // Secciones de información
                    VStack(spacing: 16) {
                        InfoRowNosotros(
                            titulo: "Misión",
                            descripcion: "Hacer realidad la comunicación de bienes, acercando apoyo alimentario, médico y comunitario a quienes más lo necesitan.",
                            icono: "target",
                            color: .green
                        )

                        InfoRowNosotros(
                            titulo: "Visión",
                            descripcion: "Ser un referente de servicio y confianza, optimizando recursos para ampliar el alcance y la calidad de nuestros programas.",
                            icono: "eye.fill",
                            color: .blue
                        )

                        InfoRowNosotros(
                            titulo: "Valores",
                            descripcion: "Caridad, servicio, humildad, respeto, profesionalismo y mejora continua en todas nuestras acciones.",
                            icono: "star.fill",
                            color: .orange
                        )

                        InfoRowNosotros(
                            titulo: "Contacto",
                            descripcion: "Si tienes dudas sobre donaciones o voluntariado, acércate con nosotros. ¡Tu ayuda transforma vidas!",
                            icono: "phone.fill",
                            color: .red
                        )
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .navigationTitle("Nosotros")
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color.color, for: .navigationBar)
        }
    }
}

struct InfoRowNosotros: View {
    let titulo: String
    let descripcion: String
    let icono: String
    let color: Color

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: icono)
                .resizable()
                .scaledToFit()
                .frame(width: 32, height: 32)
                .padding(8)
                .background(color.opacity(0.1))
                .clipShape(Circle())
                .foregroundColor(color)

            VStack(alignment: .leading, spacing: 6) {
                Text(titulo)
                    .font(.system(size: 17, weight: .semibold, design: .rounded))

                Text(descripcion)
                    .font(.system(size: 14, weight: .regular, design: .rounded))
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .padding()
        .background(Color.color.opacity(0.05))
        .clipShape(.rect(cornerRadius: 16))
    }
}

#Preview {
    NosotrosView()
}

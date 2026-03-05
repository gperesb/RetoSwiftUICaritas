//
//  RegistroView.swift
//  CaritasP1
//
//  Created by Ale Ordaz on 13/10/25.
//

import SwiftUI


struct ContentView: View {
    @State var opcionSeleccionadaNosotros: String = "Misión"
    @State var mostrarPerfil = false
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300)

                ZStack {
                    Rectangle()
                        .fill(Color.color.opacity(0.6))
                        .frame(height: 200)
                        .clipShape(.rect(cornerRadius: 30))

                    HStack {
                        VStack(spacing: 15) {
                            Text("Bienvenido/a")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundColor(.white)

                            Text("¡Tu ayuda transforma vidas!")
                                .font(.system(size: 17, weight: .regular, design: .rounded))
                                .foregroundColor(.white)
                                .padding(.leading, 10)

                            NavigationLink(destination: inicioSesionView()) {
                                Text("Ingresa ahora")
                                    .font(.headline)
                                    .padding()
                                    .background(Color.color)
                                    .foregroundColor(.white)
                                    .cornerRadius(10)
                            }
                        }
                        .padding()

                        Image("pajaro")
                            .resizable()
                            .frame(width: 100, height: 110)
                            .clipShape(Circle())
                    }
                }
                .padding(.bottom, 30)
                ScrollView {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Conoce más")
                        .font(.title)
                        .bold()
                        .foregroundColor(.black)

                    HStack {
                        Button {
                            opcionSeleccionadaNosotros = "Misión"
                        } label: {
                            Text("Misión")
                                //.foregroundColor(.color)
                                .foregroundStyle(opcionSeleccionadaNosotros == "Misión" ? .color : .gray)
                        }

                        Spacer()

                        Button {
                            opcionSeleccionadaNosotros = "Visión"
                        } label: {
                            Text("Visión")
                                //.foregroundColor(.color)
                                .foregroundStyle(opcionSeleccionadaNosotros == "Visión" ? .color : .gray)
                        }

                        Spacer()

                        Button {
                            opcionSeleccionadaNosotros = "Valores"
                        } label: {
                            Text("Valores")
                                //.foregroundColor(.color)
                                .foregroundStyle(opcionSeleccionadaNosotros == "Valores" ? .color : .gray)
                        }

                        Spacer()

                        Button {
                            opcionSeleccionadaNosotros = "Política Privacidad"
                        } label: {
                            Text("Política de Privacidad")
                                //.foregroundColor(.color)
                                .foregroundStyle(opcionSeleccionadaNosotros == "Política Privacidad" ? .color : .gray)
                        }
                    }
                    .padding(.top, 10)
                    .padding(.bottom, 20)
                }
                
                    VStack {
                        info(opcion: opcionSeleccionadaNosotros)
                    }
                }
            }
            .padding(.horizontal)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color.color, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        mostrarPerfil = true
                    } label: {
                        Image(systemName: "questionmark")
                            .foregroundStyle(.white)
                    }
                }
            }
            .sheet(isPresented: $mostrarPerfil) {
                Contacto()
                    .presentationDetents([.fraction(0.30), .medium, .large])
                    .presentationDragIndicator(.visible)
            }
        }
    }
}
    


struct info : View {
    var opcion : String
    var body: some View {
        let contenido = obtenerTarjeta(opcion: opcion)

        HStack {
            VStack(alignment: .leading, spacing: 15) {
                Text(contenido.titulo)
                    .font(.headline)
                    
                Text(contenido.descripcion)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            Spacer()
            Image(systemName: contenido.icono)
                .resizable()
                .frame(width: 50, height: 50)
                .foregroundColor(contenido.color)
        }
        .padding()
        .background(Color.color.opacity(0.05))
        .cornerRadius(10)
    }
    func obtenerTarjeta(opcion: String) -> (titulo: String, descripcion: String, icono: String, color: Color){
        switch opcion {
        case "Misión":
            return ("Nuestra Misión", "Cáritas de Monterrey, A.B.P. es un organismo de la Iglesia Católica, fundamentado en el amor,  que proporciona servicios asistenciales, de promoción humana y desarrollo comunitario a nuestros hermanos más desprotegidos, sin distinción de credo o religión, haciando realidad la cristiana comunicación de bienes.", "target", .green)
        case "Visión":
            return ("Nuestra Visión", "Gracias a Dios, a la sensibilidad y a la confianza de la comunidad, en Cáritas de Monterrey, A.B.P. contamos con un liderazgo, que mediante la optimización de los recursos ha incrementado los servicios asistenciales, de promoción humana y administrativos, atenunando las necesidades de los más desprotegidos, a través de una infraestructura adecuada con las personas en capacitación continua y comprometidas por amor.", "eye", .blue)
        case "Valores":
            return ("Nuestros Valores", "Caridad, Espiritualidad, Servicio, Humildad, Respeto, Profesionalismo, Mejora continua", "star", .orange)
        case "Política Privacidad":
            return ("Privacidad", "Tu información está protegida bajo estándares internacionales.", "lock.shield", .red)
        default:
            return ("", "", "questionmark.circle", .gray)
        }
    }
}
#Preview {
    ContentView()
}

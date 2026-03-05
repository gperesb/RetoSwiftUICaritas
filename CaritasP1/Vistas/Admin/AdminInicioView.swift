//
//  AdminInicioView.swift
//  CaritasP1
//
//  Created by Alumno on 18/11/25.
//
import SwiftUI

struct AdminInicioView: View {
    @State private var mostrarQuestion = false
    @State private var mostrarPerfil1 = false

    var body: some View {
        TabView {
            NavigationStack {
                VStack {
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300)
                    
                    HStack {
                        Text("Bienvenido")
                            .font(.largeTitle.bold())
                    }
                    .padding(.bottom, 50)
                    
                    GroupBox {
                        NavigationLink(destination: DonacionView()) {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text("Iniciar ahora")
                                        .font(.headline)
                                        .foregroundStyle(.white)
                                    
                                    Text("Comienza tu nueva donación")
                                        .font(.caption)
                                        .foregroundStyle(.white.opacity(0.8))
                                }
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .font(.headline)
                                    .foregroundStyle(.white.opacity(0.9))
                            }
                            .padding()
                            .frame(width: 250, height: 150)
                            .frame(maxWidth: .infinity)
                            .background(
                                LinearGradient(
                                    colors: [.color, .color.opacity(0.7)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .shadow(radius: 4)
                        }
                    } label: {
                        HStack {
                            Text("Crea una donación")
                                .font(.headline)
                            Image(systemName: "hands.sparkles.fill")
                        }
                    }
                    
                    Spacer()
                }
                .padding()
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
                            mostrarPerfil1 = true
                        } label: {
                            Image(systemName: "person")
                                .foregroundStyle(.white)
                        }
                        .sheet(isPresented: $mostrarPerfil1) {
                            PerfilAdminView()
                                .presentationDetents([.fraction(0.50), .medium, .large])
                        }
                    }
                }
            }
            .tabItem {
                Label("Crear", systemImage: "square.and.pencil")
            }

            NavigationStack {
                QRView()
            }
            .tabItem {
                Label("QR", systemImage: "qrcode.viewfinder")
            }

            NavigationStack {
                DonacionesView()
            }
            .tabItem {
                Label("Donaciones", systemImage: "folder")
            }
        }
    }
}

#Preview {
    AdminInicioView()
}

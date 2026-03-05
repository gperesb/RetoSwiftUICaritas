//
//  PerfilAdminView.swift
//  CaritasP1
//
//  Created by Ale Ordaz on 28/11/25.
//

import SwiftUI

struct PerfilAdminView: View {
    @EnvironmentObject var adminVM: AdministradoresViewModel
    @Environment(\.dismiss) var dismiss
    @State private var showLogoutAlert = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                if let admin = adminVM.administradorActual {
                    VStack(spacing: 10) {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 80))
                            .foregroundStyle(.color)
                        
                        Text(admin.nombre.isEmpty ? "Administrador" : admin.nombre)
                            .font(.title2)
                            .bold()
                        
                        Text(admin.correo)
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                    }
                    .padding(.vertical, 30)
                    
                    Divider()
                        .padding(.horizontal)
                    
                    Spacer()
                    
                    Button(role: .destructive) {
                        showLogoutAlert = true
                    } label: {
                        HStack {
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                            Text("Cerrar Sesión")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red.opacity(0.1))
                        .foregroundStyle(.red)
                        .cornerRadius(15)
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 30)
                }
            }
            .navigationTitle("Perfil Admin")
            .navigationBarTitleDisplayMode(.inline)
            .alert("Cerrar Sesión", isPresented: $showLogoutAlert) {
                Button("Cancelar", role: .cancel) { }
                Button("Cerrar Sesión", role: .destructive) {
                    adminVM.logout()
                    dismiss()
                }
            } message: {
                Text("¿Estás seguro que deseas cerrar sesión?")
            }
        }
    }
}

#Preview {
    PerfilAdminView()
        .environmentObject(AdministradoresViewModel())
}

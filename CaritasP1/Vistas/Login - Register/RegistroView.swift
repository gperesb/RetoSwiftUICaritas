//
//  RegistroView.swift
//  CaritasP1
//
//  Updated with proper registration and auto-login
//

import SwiftUI

struct RegistroView: View {
    @StateObject var usuarioVM = UsuariosViewModel()
    @Environment(\.dismiss) var dismiss
    @State private var mostrarAP = false
    @State private var nombre: String = ""
    @State private var correo: String = ""
    @State private var contraseña: String = ""
    @State private var confirmarContraseña: String = ""
    @State private var Empresa = false
    @State private var Aviso = false
    @State private var mostrarPrincipal = false
    @State private var mostrarError = false
    @State private var mensajeError = ""
    @State private var isLoading = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 340, height: 240)
                    
                    Text("Registro")
                        .font(.largeTitle)
                        .bold()
                        .padding(.bottom, 20)
                    
                    Section {
                        ZStack {
                            Rectangle()
                                .fill(Color.white)
                                .frame(height: 420)
                                .clipShape(.rect(cornerRadius: 20))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                )
                            
                            VStack(spacing: 15) {
                                // Nombre
                                VStack(alignment: .leading, spacing: 5) {
                                    Text("Nombre")
                                        .font(.title3)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                    TextField("Nombre completo", text: $nombre)
                                        .textFieldStyle(.roundedBorder)
                                        .textInputAutocapitalization(.words)
                                        .autocorrectionDisabled()
                                }
                                
                                // Correo
                                VStack(alignment: .leading, spacing: 5) {
                                    Text("Correo electrónico")
                                        .font(.title3)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                    TextField("Correo electrónico", text: $correo)
                                        .textFieldStyle(.roundedBorder)
                                        .keyboardType(.emailAddress)
                                        .textInputAutocapitalization(.never)
                                        .autocorrectionDisabled()
                                        .onChange(of: correo) { oldValue, newValue in
                                            correo = newValue.lowercased()
                                        }
                                }
                                
                                // Contraseña
                                VStack(alignment: .leading, spacing: 5) {
                                    Text("Contraseña")
                                        .font(.title3)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                    SecureField("Contraseña", text: $contraseña)
                                        .textFieldStyle(.roundedBorder)
                                        .textInputAutocapitalization(.never)
                                        .autocorrectionDisabled()
                                }
                                
                                // Confirmar Contraseña
                                VStack(alignment: .leading, spacing: 5) {
                                    Text("Confirmar contraseña")
                                        .font(.title3)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                    SecureField("Confirmar contraseña", text: $confirmarContraseña)
                                        .textFieldStyle(.roundedBorder)
                                        .textInputAutocapitalization(.never)
                                        .autocorrectionDisabled()
                                }
                                
                                // Checkboxes
                                VStack(spacing: 10) {
                                    Button(action: {
                                        Empresa.toggle()
                                    }) {
                                        HStack {
                                            Image(systemName: Empresa ? "checkmark.square.fill" : "square")
                                                .foregroundColor(.color)
                                                .font(.title3)
                                            Text("Es una empresa")
                                                .font(.callout)
                                                .foregroundColor(.primary)
                                            Spacer()
                                        }
                                    }
                                    
                                    Button(action: {
                                        Aviso.toggle()
                                    }) {
                                        HStack {
                                            Image(systemName: Aviso ? "checkmark.square.fill" : "square")
                                                .foregroundColor(.color)
                                                .font(.title3)
                                            Text("Acepto el ")
                                                .font(.callout)
                                                .foregroundColor(.primary)
                                            Button{
                                                mostrarAP = true
                                            }label:{
                                                Text("Aviso de Privacidad")
                                                    .font(.callout)
                                                    
                                            }
                                            .sheet(isPresented: $mostrarAP) {
                                                AvisoPrivacidadView()
                                            }
                                            Spacer()
                                        }
                                        
                                    }
                                }
                                .padding(.top, 5)
                            }
                            .hideKeyboardOnTap()
                            .padding()
                        }
                        .padding(.horizontal)
                    }
                    .padding(.bottom, 15)
                    
                    // Register Button
                    Button {
                        Task {
                            await registrarUsuario()
                        }
                    } label: {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                .frame(width: 150)
                        } else {
                            Text("Continuar")
                                .padding()
                                .frame(width: 150)
                        }
                    }
                    .background(isFormValid() ? Color.color : Color.gray)
                    .foregroundColor(.white)
                    .cornerRadius(20)
                    .disabled(!isFormValid() || isLoading)
                    .padding(.bottom, 20)
                    
                    // Login Link
                    HStack {
                        Text("¿Ya tienes una cuenta?")
                        NavigationLink(destination: inicioSesionView()) {
                            Text("Inicia Sesión")
                                .font(.headline)
                                .foregroundColor(.color)
                        }
                    }
                }
                .padding()
            }
            .fullScreenCover(isPresented: $mostrarPrincipal) {
                InicioDonacion(usuarioVM: usuarioVM)
            }
            .alert("Error", isPresented: $mostrarError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(mensajeError)
            }
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color.color, for: .navigationBar)
        }
        .task {
            await usuarioVM.fetch()
        }
    }
    
    // MARK: - Form Validation
    private func isFormValid() -> Bool {
        return !nombre.isEmpty &&
               !correo.isEmpty &&
               correo.contains("@") &&
               !contraseña.isEmpty &&
               contraseña.count >= 6 &&
               contraseña == confirmarContraseña &&
               Aviso
    }
    
    // MARK: - Register User
    private func registrarUsuario() async {
        isLoading = true
        
        // Validate email format
        guard correo.contains("@") && correo.contains(".") else {
            mensajeError = "Por favor ingresa un correo electrónico válido"
            mostrarError = true
            isLoading = false
            return
        }
        
        // Validate password length
        guard contraseña.count >= 6 else {
            mensajeError = "La contraseña debe tener al menos 6 caracteres"
            mostrarError = true
            isLoading = false
            return
        }
        
        // Validate password match
        guard contraseña == confirmarContraseña else {
            mensajeError = "Las contraseñas no coinciden"
            mostrarError = true
            isLoading = false
            return
        }
        
        // Check if privacy policy is accepted
        guard Aviso else {
            mensajeError = "Debes aceptar el Aviso de Privacidad"
            mostrarError = true
            isLoading = false
            return
        }
        
        // Check if email already exists
        if usuarioVM.Usuarios.contains(where: { $0.correo.lowercased() == correo.lowercased() }) {
            mensajeError = "Este correo ya está registrado"
            mostrarError = true
            isLoading = false
            return
        }
        
        // Create user
        await usuarioVM.create(
            nombre: nombre.trimmingCharacters(in: .whitespaces),
            correo: correo.lowercased(),
            contrasena: contraseña
        )
        
        // Check for errors
        if let error = usuarioVM.errorMessage {
            mensajeError = error
            mostrarError = true
            isLoading = false
            return
        }
        
        // Wait a moment for the database to update
        try? await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
        
        // Fetch updated users list
        await usuarioVM.fetch()
        
        // Auto-login after registration
        await usuarioVM.login(correo: correo.lowercased(), contrasena: contraseña)
        
        if usuarioVM.UsuarioActual != nil {
            // Registration and login successful
            isLoading = false
            mostrarPrincipal = true
        } else {
            mensajeError = "Usuario creado exitosamente. Por favor inicia sesión."
            mostrarError = true
            isLoading = false
            
            // Navigate back to login after 2 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                dismiss()
            }
        }
    }
}

#Preview {
    RegistroView()
}

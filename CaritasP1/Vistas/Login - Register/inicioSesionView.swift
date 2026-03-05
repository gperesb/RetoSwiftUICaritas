//
//  inicioSesionView.swift
//

import SwiftUI

struct inicioSesionView: View {
    @StateObject var usuarioVM = UsuariosViewModel()
    
    @StateObject var adminVM = AdministradoresViewModel()
    
    @State private var mensaje : String = ""
    @State private var email = ""
    @State private var contraseña = ""
    @State private var mostrarPrincipal = false
    @State private var mostrarPrincipalAdmin = false
    @State private var mostrarError: Bool = false
    @State private var isCheckingAutoLogin = true
    
    var body: some View {
        NavigationStack{
            if isCheckingAutoLogin {
                VStack {
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 150)
                        .padding(.bottom, 20)
                    
                    ProgressView()
                        .scaleEffect(1.5)
                        .padding()
                    
                    Text("Verificando sesión...")
                        .foregroundColor(.gray)
                        .font(.subheadline)
                }
            } else {
                VStack(spacing: 20){
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 340, height: 240)
                    Text("Iniciar Sesión")
                        .font(.largeTitle)
                        .bold()
                        .padding(.bottom,20)
                    
                    Section {
                        VStack(spacing: 15){
                            TextField("Correo electrónico", text: $email)
                                .textFieldStyle(.roundedBorder)
                                .keyboardType(.emailAddress)
                                .textInputAutocapitalization(.never)
                                .autocorrectionDisabled()
                                .onChange(of: email) { oldValue, newValue in
                                    email = newValue.lowercased()
                                }
                            
                            SecureField("Contraseña", text: $contraseña)
                                .textFieldStyle(.roundedBorder)
                                //.textInputAutocapitalization(.never)
                                
                        }
                        .padding()
                    }
                    
                    Button {
                        Task {
                            await loginUser()
                        }
                    } label: {
                        Text("Continuar")
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.color)
                            .foregroundColor(.white)
                            .cornerRadius(20)
                    }
                    .padding(.horizontal)
                    
                    HStack{
                        Text("¿Eres nuevo?")
                        NavigationLink(destination: RegistroView()) {
                            Text("Registrate")
                                .font(.headline)
                                .foregroundColor(.color)
                        }
                    }
                }
                .fullScreenCover(isPresented: $mostrarPrincipal) {
                    InicioDonacion(usuarioVM: usuarioVM).environmentObject(usuarioVM) // TODO: fix
                        .environmentObject(usuarioVM)
                }
                .fullScreenCover(isPresented: $mostrarPrincipalAdmin) {
                    AdminInicioView()
                }
                .alert(isPresented: $mostrarError) {
                    Alert(title: Text("Error"), message: Text(mensaje), dismissButton: .default(Text("OK")))
                }
                .padding()
            }
        }
        .task {
            await checkAutoLogin()
        }
    }
    
    // MARK: - Auto Login Check
    private func checkAutoLogin() async {
        await usuarioVM.fetch()
        usuarioVM.cargarUsuarioGuardado()
        
        if usuarioVM.UsuarioActual != nil {
            mostrarPrincipal = true
        }
        isCheckingAutoLogin = false
    }
    
    // MARK: - Login User
    private func loginUser() async {
        await usuarioVM.login(correo: email.lowercased(), contrasena: contraseña)
        
        if let _ = usuarioVM.errorMessage {
            await adminVM.login(correo: email.lowercased(), contrasena: contraseña)
            
            if let adminError = adminVM.errorMessage {
                mensaje = adminError
                mostrarError = true
            } else if adminVM.administradorActual != nil {
                mostrarPrincipalAdmin = true
            }
        } else if usuarioVM.UsuarioActual != nil {
            mostrarPrincipal = true
        } else {
            mensaje = "Usuario no encontrado"
            mostrarError = true
        }
    }
}

#Preview {
    inicioSesionView()
}

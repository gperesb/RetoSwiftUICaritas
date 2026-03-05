//
//  InicioDonacion.swift
//  CaritasP1
//
//  Updated with proper environment object passing
//

import SwiftUI
import Charts

struct InicioDonacion: View {
    @ObservedObject var usuarioVM: UsuariosViewModel
    @StateObject var folioVM = FolioViewModel()
    @Environment(\.dismiss) var dismiss
    @State var mostrarVistaCategorias : Bool = false
    @State var mostrarVistaProductosP : Bool = false
    @State var mostrarVistaNosotros : Bool = false
    @State var mostrarQuestion : Bool = false
    @State var mostrarPerfil : Bool = false
    
    var body: some View {
        TabView {
            NavigationStack {
                ScrollView{
                    VStack(spacing : 0){
                        Image("pajaro")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                            .padding(.bottom)
                        
                        if let usuario = usuarioVM.UsuarioActual {
                            Text("Bienvenid@, \(usuario.nombre.isEmpty ? usuario.correo : usuario.nombre)")
                                .font(.title)
                                .padding()
                        }
                        Text("¡Tu ayuda transforma vidas!")
                            .font(.title3.bold())
                            .padding(.bottom, 20)
                        
                        HStack(spacing: 15) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 25)
                                    .fill(Color.color1.opacity(0.35))
                                    .frame(width: 170, height: 120)
                                    .shadow(color: .black.opacity(0.1), radius: 4, y: 3)
                                
                                VStack(spacing: 4) {
                                    HStack(spacing: 6) {
                                        Image(systemName: "checkmark.seal.fill")
                                            .foregroundStyle(.white)
                                            .font(.title2)
                                        
                                        Text("\(folioVM.numeroCompletadas)")
                                            .font(.system(size: 28, weight: .bold))
                                            .foregroundStyle(.white)
                                    }
                                    
                                    Text("Donaciones completadas")
                                        .font(.caption)
                                        .foregroundStyle(.white.opacity(0.9))
                                }
                                .padding(.top, 6)
                            }
                            
                            ZStack {
                                RoundedRectangle(cornerRadius: 25)
                                    .fill(Color.color1.opacity(0.35))
                                    .frame(width: 170, height: 120)
                                    .shadow(color: .black.opacity(0.1), radius: 4, y: 3)
                                
                                VStack(spacing: 4) {
                                    HStack(spacing: 6) {
                                        Image(systemName: "clock.fill")
                                            .foregroundStyle(.white)
                                            .font(.title2)
                                        //TODO: hacer que el numero de donaciones pendientes funcione
                                        Text("\(folioVM.numeroPendientes)")
                                            .font(.system(size: 28, weight: .bold))
                                            .foregroundStyle(.white)
                                    }
                                    
                                    Text("Donaciones pendientes")
                                        .font(.caption)
                                        .foregroundStyle(.white.opacity(0.9))
                                }
                                .padding(.top, 6)
                            }
                        }
                        .padding(.bottom, 25)
                        
                        // Crear donacion
                        HStack {
                            Text("Crea una donación")
                                .padding(.leading, 35)
                                .font(.title3.bold())
                            Spacer()
                        }
                        
                        NavigationLink(destination: DonacionView().environmentObject(usuarioVM)) {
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
                        .padding()
                        
                        // Conoce mas
                        HStack{
                            Text("Conoce más")
                                .padding(.leading, 35)
                                .font(.title3.bold())
                            Spacer()
                        }
                        .padding(.bottom)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 10) {
                                // CUADRO3
                                ZStack {
                                    Rectangle()
                                        .foregroundColor(.color.opacity(0.2))
                                        .frame(width: 150, height: 170)
                                        .clipShape(.rect(cornerRadius: 30))
                                    VStack{
                                        Image("logo")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 90, height: 85)
                                            .shadow(radius: 5)
                                        Text("Nosotros")
                                            .font(.headline)
                                            .padding(.bottom,1)
                                        Button{
                                            mostrarVistaNosotros = true
                                        }label:{
                                            Text("Info >")
                                                .padding(2)
                                                .padding(.horizontal)
                                                .background(Color.color)
                                                .foregroundStyle(.white)
                                                .cornerRadius(30)
                                                .font(.caption)
                                        }
                                        .sheet(isPresented: $mostrarVistaNosotros) {
                                            NosotrosView()
                                        }
                                    }
                                }
                                // CUADRO1
                                ZStack {
                                    Rectangle()
                                        .foregroundColor(.color.opacity(0.2))
                                        .frame(width: 150, height: 170)
                                        .clipShape(.rect(cornerRadius: 30))
                                    VStack{
                                        Image(systemName: "hands.sparkles.fill")
                                            .font(.system(size: 50))
                                            .padding(.bottom,3)
                                        Text("Categorías")
                                            .font(.headline)
                                            .padding(.bottom,8)
                                        Button{
                                            mostrarVistaCategorias=true
                                        }label:{
                                            Text("Info >")
                                                .padding(2)
                                                .padding(.horizontal)
                                                .background(Color.color)
                                                .foregroundStyle(.white)
                                                .cornerRadius(30)
                                                .font(.caption)
                                        }
                                        .sheet(isPresented: $mostrarVistaCategorias){
                                            CategoriasView()
                                        }
                                    }
                                }
                                // CUADRO2
                                ZStack {
                                    Rectangle()
                                        .foregroundColor(.color.opacity(0.2))
                                        .frame(width: 150, height: 170)
                                        .clipShape(.rect(cornerRadius: 30))
                                    VStack{
                                        Image(systemName: "clear")
                                            .font(.system(size: 50))
                                            .padding(.bottom,3)
                                        
                                        Text("Productos")
                                            .font(.subheadline)
                                            .bold()
                                        Text("Prohibidos")
                                            .font(.subheadline)
                                            .bold()
                                            .padding(.bottom,8)
                                        
                                        Button{
                                            mostrarVistaProductosP=true
                                        }label:{
                                            Text("Info >")
                                                .padding(2)
                                                .padding(.horizontal)
                                                .background(Color.color)
                                                .foregroundStyle(.white)
                                                .cornerRadius(30)
                                                .font(.caption)
                                        }
                                        .sheet(isPresented: $mostrarVistaProductosP) {
                                            ProductosPView()
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.top, 20)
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
                        .sheet(isPresented: $mostrarPerfil) {
                            PerfilView()
                                .environmentObject(usuarioVM)
                                .presentationDetents([.fraction(0.50), .medium, .large])
                                .onDisappear {
                                    // Check if user logged out
                                    if usuarioVM.UsuarioActual == nil {
                                        dismiss() // Dismiss InicioDonacion entirely
                                    }
                                }
                        }
                    }
                }
            }
            .tabItem {
                Label("Inicio", systemImage: "house")
            }
            
            NavigationStack{
                BazaresView()
            }
            .tabItem {
                Label("Bazares", systemImage: "map")
            }
            
            NavigationStack{
                TodasDonacionesView()
            }
            .tabItem {
                Label("Donación", systemImage: "heart.fill")
            }
        }
        .task {
            if let usuario = usuarioVM.UsuarioActual {
                await folioVM.fetchCounts(forUserID: usuario.id_usuario)
            }
        }
        .accentColor(.color)
    }
}

struct Contacto : View {
    var body: some View {
        VStack(spacing : 10){
            Text("¿Necesitas Ayuda?")
                .font(.title)
            Text("Contacta a nuestro equipo de ayuda")
            Text("caritas@caritas.org.mx")
        }
    }
}

#Preview {
    InicioDonacion(usuarioVM: UsuariosViewModel())
}

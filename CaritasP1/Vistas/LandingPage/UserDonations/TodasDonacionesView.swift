import SwiftUI

struct TodasDonacionesView: View {
    @StateObject var folioVM = FolioViewModel()
    @EnvironmentObject var usuariosVM: UsuariosViewModel
    @State var mostrarQuestion: Bool = false
    @State var mostrarPerfil: Bool = false
    @State var statusSeleccion = "Pendiente"
    
    // Computed property to filter folios based on selected status
    var foliosFiltrados: [folio] {
        switch statusSeleccion {
        case "Pendiente":
            return folioVM.folios.filter { $0.status == 1 }
        case "Entregado":
            return folioVM.folios.filter { $0.status == 2 }
        case "Cancelado":
            return folioVM.folios.filter { $0.status == 3 }
        default:
            return folioVM.folios
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    Text("Donaciones")
                        .font(Font.largeTitle.bold())
                        .padding(.leading)
                    Image("pajaro")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50)
                    Spacer()
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Button {
                            statusSeleccion = "Pendiente"
                        } label: {
                            Text("Pendiente")
                                .foregroundStyle(.white)
                                .padding(15)
                                .background(statusSeleccion == "Pendiente" ? .color : .color.opacity(0.6))
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                        }
                        
                        Spacer()
                        
                        Button {
                            statusSeleccion = "Entregado"
                        } label: {
                            Text("Entregado")
                                .foregroundStyle(.white)
                                .padding(15)
                                .background(statusSeleccion == "Entregado" ? .color : .color.opacity(0.6))
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                        }
                        
                        Spacer()
                        
                        Button {
                            statusSeleccion = "Cancelado"
                        } label: {
                            Text("Cancelado")
                                .foregroundStyle(.white)
                                .padding(15)
                                .background(statusSeleccion == "Cancelado" ? .color : .color.opacity(0.6))
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                }
                
                if folioVM.isLoading {
                    Spacer()
                    ProgressView("Cargando donaciones...")
                        .progressViewStyle(CircularProgressViewStyle())
                    Spacer()
                } else if foliosFiltrados.isEmpty {
                    Spacer()
                    VStack(spacing: 10) {
                        Image(systemName: "tray")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        Text("No hay donaciones \(statusSeleccion.lowercased())s")
                            .font(.headline)
                            .foregroundColor(.gray)
                    }
                    Spacer()
                } else {
                    List(foliosFiltrados) { folio in
                        NavigationLink {
                            FolioQRView(folio: folio)
                            //Text("Folio #\(folio.id_folio ?? 0)")
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 5) {
                                    Text("Folio #\(folio.id_folio ?? 0)")
                                        .font(.headline)
                                        .foregroundColor(.color1)
                                    
                                    Text("Fecha: \(folio.fecha_in, style: .date)")
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                    
                                    if let desc = folio.desc, !desc.isEmpty {
                                        Text(desc)
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                            .lineLimit(2)
                                    }
                                }
                                
                                Spacer()
                                
                                // Status indicator
                                Circle()
                                    .fill(statusColor(for: folio.status))
                                    .frame(width: 12, height: 12)
                            }
                            .padding(.vertical, 5)
                        }
                        .listRowBackground(Color.color.opacity(0.6))
                    }
                    .scrollContentBackground(.hidden)
                    .background(Color.white)
                }
            }
            .padding(.top)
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
                }
            }
            .sheet(isPresented: $mostrarPerfil) {
                PerfilView()
                    .presentationDetents([.medium, .large])
                    .presentationDragIndicator(.visible)
            }
            .onAppear {
                Task {
                    // Fetch folios filtered by current user
                    if let userID = usuariosVM.usuarioID {
                        await fetchUserDonations(userID: userID)
                    } else {
                        print("⚠️ No user logged in")
                    }
                }
            }
            .refreshable {
                if let userID = usuariosVM.usuarioID {
                    await fetchUserDonations(userID: userID)
                }
            }
        }
    }
    
    // Helper function to fetch donations for specific user
    private func fetchUserDonations(userID: Int) async {
        folioVM.isLoading = true
        do {
            print("🔍 Fetching donations for user ID: \(userID)")
            let response = try await SupabaseManager.shared.client
                .from("folio")
                .select("*")
                .eq("id_donador", value: userID)
                .order("fecha_in", ascending: false)
                .execute()
            
            print("📦 Response data: \(String(data: response.data, encoding: .utf8) ?? "No data")")
            
            let decoder = JSONDecoder()
            // Create a custom date formatter for "yyyy-MM-dd" format
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd"
            dateFormatter.locale = Locale(identifier: "en_US_POSIX")
            dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)
            decoder.dateDecodingStrategy = .formatted(dateFormatter)
            
            let datos = try decoder.decode([folio].self, from: response.data)
            print("✅ Decoded \(datos.count) folios")
            folioVM.folios = datos
            folioVM.isLoading = false
        } catch {
            folioVM.errorMessage = error.localizedDescription
            folioVM.isLoading = false
            print("❌ Error fetching user donations: \(error)")
        }
    }
    
    // Helper function to get status color
    private func statusColor(for status: Int?) -> Color {
        switch status {
        case 1: return .orange  // Pendiente
        case 2: return .red   // Cancelado
        case 3: return .green     // Entregado
        default: return .gray
        }
    }
}

#Preview {
    TodasDonacionesView()
        .environmentObject(UsuariosViewModel())
}

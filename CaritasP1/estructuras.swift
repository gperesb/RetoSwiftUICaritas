//
//  estructuras.swift
//  CaritasP1
//
//  Created by Ale Ordaz on 29/10/25.
//

import Foundation
import SwiftUI

// MARK: - Helpers

fileprivate func makeJSONDecoder() -> JSONDecoder {
    let decoder = JSONDecoder()
    decoder.dateDecodingStrategy = .iso8601
    return decoder
}

// MARK: - cat_categoria  (tabla: cat_categoria)

struct cat_categoria: Identifiable, Hashable, Codable {
    var id_categoria: UUID = UUID()
    var nombre: String
    var db_id_categoria: Int?
    var seleccionado: Bool = false
    
    var id: UUID { id_categoria }
    
    enum CodingKeys: String, CodingKey {
        case nombre
        case db_id_categoria = "id_categoria"
    }
    
    // Custom initializer for creating categories manually (in CategoriasModel.init)
    init(nombre: String, db_id_categoria: Int? = nil, seleccionado: Bool = false) {
        self.id_categoria = UUID()
        self.nombre = nombre
        self.db_id_categoria = db_id_categoria
        self.seleccionado = seleccionado
    }
    
    // Decoder will use this automatically
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.nombre = try container.decode(String.self, forKey: .nombre)
        self.db_id_categoria = try container.decodeIfPresent(Int.self, forKey: .db_id_categoria)
        self.seleccionado = false // default value
        self.id_categoria = UUID() // generate new UUID for SwiftUI identity
    }
}
@MainActor
class CategoriasModel: ObservableObject {
    @Published var categorias: [cat_categoria] = []
    
    var seleccionadas: [cat_categoria] {
        categorias.filter { $0.seleccionado }
    }
    
    private let table = "cat_categoria"
    
    init() {
        // Start with hardcoded categories as fallback (no db_id_categoria yet)
        self.categorias = [
            cat_categoria(nombre: "Alimentos"),
            cat_categoria(nombre: "Ropa y Calzado"),
            cat_categoria(nombre: "Muebles"),
            cat_categoria(nombre: "Artículos Infantiles"),
            cat_categoria(nombre: "Electrodomésticos"),
            cat_categoria(nombre: "Higiene Personal"),
            cat_categoria(nombre: "Medicinas"),
            cat_categoria(nombre: "Electrónicos")
        ]
        
        // Fetch real data with IDs from database
        Task {
            await fetchFromSupabase()
        }
    }
    
    func fetchFromSupabase() async {
        do {
            let response = try await SupabaseManager.shared.client
                .from(table)
                .select("*")
                .execute()
            
            let decoder = makeJSONDecoder()
            let datos = try decoder.decode([cat_categoria].self, from: response.data)
            
            if !datos.isEmpty {
                print("✅ Loaded \(datos.count) categories from database:")
                for cat in datos {
                    print("  📌 \(cat.nombre) - ID: \(cat.db_id_categoria ?? -999)")
                }
                
                // Preserve user selections when updating from database
                let selectedNames = Set(seleccionadas.map { $0.nombre })
                self.categorias = datos.map { categoria in
                    var updated = categoria
                    updated.seleccionado = selectedNames.contains(categoria.nombre)
                    return updated
                }
            } else {
                print("⚠️ No categories returned from database, using hardcoded list")
            }
        } catch {
            print("❌ Error loading cat_categoria: \(error.localizedDescription)")
            print("   Using hardcoded categories as fallback")
        }
    }
}

// MARK: - bazar

struct bazar: Codable, Hashable, Identifiable {
    var id_bazar: Int? = nil
    var nombre: String
    var coordenadas_x: Double
    var coordenadas_y: Double
    var direccion: String
    var id_categoria: Int? = nil
    
    var seleccionBazar: Bool = false
    
    let id = UUID()
    
    enum CodingKeys: String, CodingKey {
        case id_bazar
        case nombre
        case coordenadas_x
        case coordenadas_y
        case direccion
        case id_categoria
    }
}

@MainActor
class BazarModel: ObservableObject {
    @Published var bazares1: [bazar] = []
    
    var seleccionadas: [bazar] {
        bazares1.filter { $0.seleccionBazar }
    }
    
    init() {
        self.bazares1 = [
            bazar(nombre: "Bazar 1",  coordenadas_x: 25.659099, coordenadas_y: -100.368795, direccion: "Calle: Av. México 1234"),
            bazar(nombre: "Bazar 2",  coordenadas_x: 25.699100, coordenadas_y: -100.357371, direccion: "Calle: Av. México 1234"),
            bazar(nombre: "Bazar 3",  coordenadas_x: 25.792111, coordenadas_y: -100.307333, direccion: "Calle: Av. México 1234"),
            bazar(nombre: "Bazar 4",  coordenadas_x: 25.752822, coordenadas_y: -100.291883, direccion: "Calle: Av. México 1234"),
            bazar(nombre: "Bazar 5",  coordenadas_x: 25.699635, coordenadas_y: -100.460744, direccion: "Calle: Av. México 1234"),
            bazar(nombre: "Bazar 6",  coordenadas_x: 25.676987, coordenadas_y: -100.322132, direccion: "Calle: Av. México 1234"),
            bazar(nombre: "Bazar 7",  coordenadas_x: 25.682759, coordenadas_y: -100.310422, direccion: "Calle: Av. México 1234"),
            bazar(nombre: "Bazar 8",  coordenadas_x: 25.617953, coordenadas_y: -100.143310, direccion: "Calle: Av. México 1234"),
            bazar(nombre: "Bazar 9",  coordenadas_x: 25.728050, coordenadas_y: -100.331948, direccion: "Calle: Av. México 1234"),
            bazar(nombre: "Bazar 10", coordenadas_x: 25.674543, coordenadas_y: -100.258460, direccion: "Calle: Av. México 1234"),
            bazar(nombre: "Bazar 11", coordenadas_x: 25.674920, coordenadas_y: -100.208676, direccion: "Calle: Av. México 1234"),
            bazar(nombre: "Bazar 12", coordenadas_x: 25.679300, coordenadas_y: -100.340522, direccion: "Calle: Av. México 1234"),
            bazar(nombre: "Bazar 13", coordenadas_x: 25.682815, coordenadas_y: -100.422123, direccion: "Calle: Av. México 1234"),
            bazar(nombre: "Bazar 14", coordenadas_x: 25.784085, coordenadas_y: -100.407282, direccion: "Calle: Av. México 1234")
        ]
    }
}

@MainActor
class BazarViewModel: ObservableObject {
    @Published var bazares: [bazar] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let table = "bazar"
    
    func fetch() async {
        isLoading = true
        errorMessage = nil
        do {
            let response = try await SupabaseManager.shared.client
                .from(table)
                .select("*")
                .execute()
            
            let decoder = makeJSONDecoder()
            let datos = try decoder.decode([bazar].self, from: response.data)
            self.bazares = datos
            isLoading = false
        } catch {
            errorMessage = error.localizedDescription
            isLoading = false
        }
    }
    
    func create(nombre: String,
                coordenadas_x: Double,
                coordenadas_y: Double,
                direccion: String,
                id_categoria: Int?) async {
        do {
            var payload: [String: Any] = [
                "nombre": nombre,
                "coordenadas_x": coordenadas_x,
                "coordenadas_y": coordenadas_y,
                "direccion": direccion
            ]
            if let id_categoria {
                payload["id_categoria"] = id_categoria
            }
            let body = try JSONSerialization.data(withJSONObject: payload, options: [])
            _ = try await SupabaseManager.shared.client
                .from(table)
                .insert(body)
                .execute()
            await fetch()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func update(_ baz: bazar) async {
        guard let id = baz.id_bazar else { return }
        do {
            var payload: [String: Any] = [
                "nombre": baz.nombre,
                "coordenadas_x": baz.coordenadas_x,
                "coordenadas_y": baz.coordenadas_y,
                "direccion": baz.direccion
            ]
            if let id_categoria = baz.id_categoria {
                payload["id_categoria"] = id_categoria
            }
            let body = try JSONSerialization.data(withJSONObject: payload, options: [])
            _ = try await SupabaseManager.shared.client
                .from(table)
                .update(body)
                .eq("id_bazar", value: id)
                .execute()
            await fetch()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func delete(id_bazar: Int) async {
        do {
            _ = try await SupabaseManager.shared.client
                .from(table)
                .delete()
                .eq("id_bazar", value: id_bazar)
                .execute()
            await fetch()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}


// MARK: - folio

struct folio: Codable, Identifiable, Hashable {
    var id = UUID()
    
    var id_folio: Int?
    var id_donador: Int?
    var fecha_in: Date
    var fecha_out: Date?
    var status: Int?
    var desc : String?
    
    enum CodingKeys: String, CodingKey {
        case id_folio
        case id_donador
        case fecha_in
        case fecha_out
        case status
        case desc
        
    }
}

@MainActor
class FolioViewModel: ObservableObject {
    @Published var folios: [folio] = []
    @Published var numeroPendientes: Int = 0
    @Published var numeroCompletadas: Int = 0
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let table = "folio"
    
    func fetch() async {
        isLoading = true
        errorMessage = nil
        do {
            let response = try await SupabaseManager.shared.client
                .from(table)
                .select("*")
                .execute()
            
            let decoder = makeJSONDecoder()
            let datos = try decoder.decode([folio].self, from: response.data)
            self.folios = datos
            isLoading = false
        } catch {
            errorMessage = error.localizedDescription
            isLoading = false
        }
    }
    func fetchCounts(forUserID id_donador: Int? = nil) async {
        do {
                    var pendientesQuery = SupabaseManager.shared.client
                        .from(table)
                        .select("*", head: false, count: .exact)
                        .eq("status", value: 0)
                        
                    // Inicialización de la consulta base para Completadas
                    var completadasQuery = SupabaseManager.shared.client
                        .from(table)
                        .select("*", head: false, count: .exact)
                        .eq("status", value: 1)
                        
                    // Aplicar el filtro condicional al reasignar la variable 'var'
                    if let id_donador = id_donador {
                        pendientesQuery = pendientesQuery.eq("id_donador", value: id_donador)
                        completadasQuery = completadasQuery.eq("id_donador", value: id_donador)
                    }
                        
                    let pendientesResponse = try await pendientesQuery.execute()
                    let completadasResponse = try await completadasQuery.execute()
            
            self.numeroPendientes = pendientesResponse.count ?? 0
            self.numeroCompletadas = completadasResponse.count ?? 0
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func fetchCountsBazar(forBazarID id_bazar: Int? = nil) async {
        do {
            var pendientesQuery = SupabaseManager.shared.client
                .from(table)
                .select("*", head: false, count: .exact)
                .eq("status", value: 1)
            
            var completadasQuery = SupabaseManager.shared.client
                .from(table)
                .select("*", head: false, count: .exact)
                .eq("status", value: 3)
            
            
            if let id_bazar = id_bazar {
                pendientesQuery = pendientesQuery.eq("id_bazar", value: id_bazar)
                completadasQuery = completadasQuery.eq("id_bazar", value: id_bazar)
            }
            
            let pendientesResponse = try await pendientesQuery.execute()
            let completadasResponse = try await completadasQuery.execute()
            
            self.numeroPendientes = pendientesResponse.count ?? 0
            self.numeroCompletadas = completadasResponse.count ?? 0
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func update(_ f: folio) async {
        do {
            let formatter = ISO8601DateFormatter()
            var payload: [String: Any] = [
                "id_donador": f.id_donador,
                "fecha_in": formatter.string(from: f.fecha_in),
                "status": f.status
            ]
            if let fecha_out = f.fecha_out {
                payload["fecha_out"] = formatter.string(from: fecha_out)
            }
            let body = try JSONSerialization.data(withJSONObject: payload, options: [])
            _ = try await SupabaseManager.shared.client
                .from(table)
                .update(body)
                .eq("id_folio", value: f.id_folio)
                .execute()
            await fetch()
            await fetchCounts()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func delete(id_folio: Int) async {
        do {
            _ = try await SupabaseManager.shared.client
                .from(table)
                .delete()
                .eq("id_folio", value: id_folio)
                .execute()
            await fetch()
            await fetchCounts()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

// MARK: - usuarios

struct usuarios: Codable, Identifiable, Hashable {
    var id_usuario: Int
    var nombre: String
    var correo: String
    var contrasena: String
    
    var id: Int { id_usuario }
}

@MainActor
class UsuariosViewModel: ObservableObject {
    @Published var Usuarios: [usuarios] = []
    @Published var UsuarioActual: usuarios?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let usuarioIDKey = "usuarioID"
    
    var usuarioID: Int? {
        get {
            let value = UserDefaults.standard.integer(forKey: usuarioIDKey)
            return value == 0 ? nil : value
        }
        set {
            if let value = newValue {
                UserDefaults.standard.set(value, forKey: usuarioIDKey)
            } else {
                UserDefaults.standard.removeObject(forKey: usuarioIDKey)
            }
        }
    }
    
    private let table = "usuarios"
    
    func fetch() async {
        isLoading = true
        errorMessage = nil
        do {
            let response = try await SupabaseManager.shared.client
                .from(table)
                .select("*")
                .execute()
            
            let decoder = makeJSONDecoder()
            let datosDecodificados = try decoder.decode([usuarios].self, from: response.data)
            self.Usuarios = datosDecodificados
            self.isLoading = false
        } catch {
            self.errorMessage = error.localizedDescription
            self.isLoading = false
        }
    }
    
    func create(nombre: String, correo: String, contrasena: String) async {
        do {
            let payload: [String: Any] = [
                "nombre": nombre,
                "correo": correo,
                "contrasena": contrasena
            ]
            let body = try JSONSerialization.data(withJSONObject: payload, options: [])
            _ = try await SupabaseManager.shared.client
                .from(table)
                .insert(body)
                .execute()
            await fetch()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func update(usuario: usuarios) async {
        do {
            let payload: [String: Any] = [
                "nombre": usuario.nombre,
                "correo": usuario.correo,
                "contrasena": usuario.contrasena
            ]
            let body = try JSONSerialization.data(withJSONObject: payload, options: [])
            _ = try await SupabaseManager.shared.client
                .from(table)
                .update(body)
                .eq("id_usuario", value: usuario.id_usuario)
                .execute()
            await fetch()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func delete(id_usuario: Int) async {
        do {
            _ = try await SupabaseManager.shared.client
                .from(table)
                .delete()
                .eq("id_usuario", value: id_usuario)
                .execute()
            await fetch()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    // LOGIN
    func login(correo: String, contrasena: String) async {
        errorMessage = nil
        
        if Usuarios.isEmpty {
            await fetch()
        }
        
        if let user = Usuarios.first(where: { $0.correo == correo }) {
            if user.contrasena == contrasena {
                self.UsuarioActual = user
                self.usuarioID = user.id_usuario
            } else {
                self.errorMessage = "Contraseña incorrecta."
            }
        } else {
            self.errorMessage = "Este correo no está registrado."
        }
    }
    
    func cargarUsuarioGuardado() {
        if let id = usuarioID {
            if let user = Usuarios.first(where: { $0.id_usuario == id }) {
                self.UsuarioActual = user
            }
        }
    }
    
    func logout() {
        UsuarioActual = nil
        usuarioID = nil
    }
}

// MARK: - bazar_administrador

struct bazar_administrador: Codable, Identifiable, Hashable {
    var id_bazar: Int
    var id_administrador: Int
    
    var id: String { "\(id_bazar)-\(id_administrador)" }
}

@MainActor
class BazarAdministradorViewModel: ObservableObject {
    @Published var relaciones: [bazar_administrador] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let table = "bazar_administrador"
    
    func fetch() async {
        isLoading = true
        errorMessage = nil
        do {
            let response = try await SupabaseManager.shared.client
                .from(table)
                .select("*")
                .execute()
            
            let decoder = makeJSONDecoder()
            let datos = try decoder.decode([bazar_administrador].self, from: response.data)
            self.relaciones = datos
            isLoading = false
        } catch {
            errorMessage = error.localizedDescription
            isLoading = false
        }
    }
    
    func create(id_bazar: Int, id_administrador: Int) async {
        do {
            let payload: [String: Any] = [
                "id_bazar": id_bazar,
                "id_administrador": id_administrador
            ]
            let body = try JSONSerialization.data(withJSONObject: payload, options: [])
            _ = try await SupabaseManager.shared.client
                .from(table)
                .insert(body)
                .execute()
            await fetch()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func delete(id_bazar: Int, id_administrador: Int) async {
        do {
            _ = try await SupabaseManager.shared.client
                .from(table)
                .delete()
                .eq("id_bazar", value: id_bazar)
                .eq("id_administrador", value: id_administrador)
                .execute()
            await fetch()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

// MARK: - administradores

struct administradores: Codable, Identifiable, Hashable {
    var id_administrador: Int
    var nombre: String
    var correo: String
    var contrasena: String
    
    var id: Int { id_administrador }
}

@MainActor
class AdministradoresViewModel: ObservableObject {
    @Published var administradoresList: [administradores] = []
    @Published var administradorActual: administradores?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let administradorIDKey = "administradorID"
    
    var administradorID: Int? {
        get {
            let value = UserDefaults.standard.integer(forKey: administradorIDKey)
            return value == 0 ? nil : value
        }
        set {
            if let value = newValue {
                UserDefaults.standard.set(value, forKey: administradorIDKey)
            } else {
                UserDefaults.standard.removeObject(forKey: administradorIDKey)
            }
        }
    }
    
    private let table = "administradores"
    
    func fetch() async {
        isLoading = true
        errorMessage = nil
        do {
            let response = try await SupabaseManager.shared.client
                .from(table)
                .select("*")
                .execute()
            
            let decoder = makeJSONDecoder()
            let datos = try decoder.decode([administradores].self, from: response.data)
            self.administradoresList = datos
            isLoading = false
        } catch {
            errorMessage = error.localizedDescription
            isLoading = false
        }
    }
    
    func create(nombre: String, correo: String, contrasena: String) async {
        do {
            let payload: [String: Any] = [
                "nombre": nombre,
                "correo": correo,
                "contrasena": contrasena
            ]
            let body = try JSONSerialization.data(withJSONObject: payload, options: [])
            _ = try await SupabaseManager.shared.client
                .from(table)
                .insert(body)
                .execute()
            await fetch()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func update(_ admin: administradores) async {
        do {
            let payload: [String: Any] = [
                "nombre": admin.nombre,
                "correo": admin.correo,
                "contrasena": admin.contrasena
            ]
            let body = try JSONSerialization.data(withJSONObject: payload, options: [])
            _ = try await SupabaseManager.shared.client
                .from(table)
                .update(body)
                .eq("id_administrador", value: admin.id_administrador)
                .execute()
            await fetch()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func delete(id_administrador: Int) async {
        do {
            _ = try await SupabaseManager.shared.client
                .from(table)
                .delete()
                .eq("id_administrador", value: id_administrador)
                .execute()
            await fetch()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    // LOGIN
    func login(correo: String, contrasena: String) async {
        errorMessage = nil
        
        if administradoresList.isEmpty {
            await fetch()
        }
        
        if let admin = administradoresList.first(where: { $0.correo == correo }) {
            if admin.contrasena == contrasena {
                self.administradorActual = admin
                self.administradorID = admin.id_administrador
            } else {
                self.errorMessage = "Contraseña incorrecta."
            }
        } else {
            self.errorMessage = "Este correo no está registrado."
        }
    }
    
    func cargarAdministradorGuardado() {
        if let id = administradorID {
            if let admin = administradoresList.first(where: { $0.id_administrador == id }) {
                self.administradorActual = admin
            }
        }
    }
    
    func logout() {
        administradorActual = nil
        administradorID = nil
    }
}

// MARK: - cat_status

struct cat_status: Codable, Identifiable, Hashable {
    var id_status: Int
    var nombre: String
    
    var id: Int { id_status }
}

@MainActor
class CatStatusViewModel: ObservableObject {
    @Published var statuses: [cat_status] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let table = "cat_status"
    
    func fetch() async {
        isLoading = true
        errorMessage = nil
        do {
            let response = try await SupabaseManager.shared.client
                .from(table)
                .select("*")
                .execute()
            
            let decoder = makeJSONDecoder()
            let datos = try decoder.decode([cat_status].self, from: response.data)
            self.statuses = datos
            isLoading = false
        } catch {
            errorMessage = error.localizedDescription
            isLoading = false
        }
    }
}

// MARK: - cat_status_folio

/// Estructura auxiliar para poder hacer joins del folio y el status en vistas).
struct cat_status_folio: Codable, Identifiable, Hashable {
    var id_folio: Int
    var nombre: String
    
    var id: Int { id_folio }
}

// MARK: Extensiones Utilities

extension View {
    func hideKeyboardOnTap() -> some View {
        self.onTapGesture {
            UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
        }
    }
}

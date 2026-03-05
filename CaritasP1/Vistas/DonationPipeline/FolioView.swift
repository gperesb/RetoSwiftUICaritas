import SwiftUI

struct FolioView: View {
    @Binding var folioActual: folio
    @ObservedObject var listaCate: CategoriasModel
    var selectedBazar: bazar?
    var images: [Image]
    @State var mostrarQuestion = false
    @State var isPublishing = false
    @State var publishSuccess = false
    @State var publishError: String?
    @State var showAlert = false
    @State var nextFolioId: Int = 0
    @State var isLoadingFolioId = true
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    GroupBox {
                        VStack(alignment: .leading, spacing: 10) {
                            if isLoadingFolioId {
                                HStack {
                                    ProgressView()
                                    Text("Cargando información del folio...")
                                        .foregroundColor(.gray)
                                }
                            } else {
                                Text("Folio ID: #\(nextFolioId)")
                                    .font(.title2)
                                    .bold()
                                
                                if let desc = folioActual.desc, !desc.isEmpty {
                                    Text("Descripción: \(desc)")
                                        .font(.body)
                                }
                                
                                if let bazar = selectedBazar {
                                    HStack {
                                        Image(systemName: "location.fill")
                                        Text("Bazar: \(bazar.nombre)")
                                    }
                                    .foregroundColor(.color1)
                                }
                                
                                if let idDonador = folioActual.id_donador {
                                    Text("Donador ID: \(idDonador)")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                
                                Text("Fecha: \(folioActual.fecha_in, style: .date)")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding()
                    } label: {
                        Label("Información del Folio", systemImage: "doc.text")
                            .foregroundColor(.color1)
                            .font(.title3)
                            .bold()
                    }
                    
                    // Categories
                    if !listaCate.seleccionadas.isEmpty {
                        GroupBox {
                            VStack(alignment: .leading, spacing: 8) {
                                ForEach(listaCate.seleccionadas, id: \.self) { categoria in
                                    HStack {
                                        Image(systemName: "tag.fill")
                                            .foregroundColor(.color1)
                                        Text(categoria.nombre)
                                        Spacer()
                                    }
                                }
                            }
                            .padding()
                        } label: {
                            Label("Categorías", systemImage: "square.grid.2x2")
                                .foregroundColor(.color1)
                                .font(.title3)
                                .bold()
                        }
                    }
                    
                    // Display images
                    GroupBox {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Imágenes de la donación")
                                .font(.title3)
                                .bold()
                            
                            if images.isEmpty {
                                Text("No hay imágenes adjuntas")
                                    .foregroundColor(.gray)
                                    .padding()
                            } else {
                                Text("\(images.count) imagen(es) adjuntada(s)")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                
                                LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 10) {
                                    ForEach(0..<images.count, id: \.self) { i in
                                        images[i]
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 100, height: 100)
                                            .clipped()
                                            .cornerRadius(10)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 10)
                                                    .stroke(Color.color1, lineWidth: 2)
                                            )
                                    }
                                }
                            }
                        }
                        .padding()
                    } label: {
                        Label("Fotos", systemImage: "photo.on.rectangle")
                            .foregroundColor(.color1)
                            .font(.title3)
                            .bold()
                    }
                    
                    // Publish button
                    Button {
                        Task {
                            await publishFolio()
                        }
                    } label: {
                        if isPublishing {
                            HStack {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                Text("Publicando...")
                                    .foregroundColor(.white)
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.color1.opacity(0.7))
                            .cornerRadius(20)
                        } else {
                            Text("Publicar Donación")
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.color1)
                                .foregroundColor(.white)
                                .cornerRadius(20)
                        }
                    }
                    .disabled(isPublishing || isLoadingFolioId)
                    .padding(.horizontal)

                    Spacer()
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color.color1, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Button { mostrarQuestion = true } label: { Image(systemName: "questionmark").foregroundStyle(.white) }
                        .sheet(isPresented: $mostrarQuestion) { Contacto() }
                }
                ToolbarItem(placement: .principal) {
                    Text("Folio").foregroundColor(.white).font(.title)
                }
            }
            .alert(publishSuccess ? "¡Éxito!" : "Error", isPresented: $showAlert) {
                Button("OK") {
                    if publishSuccess {
                        dismiss()
                    }
                }
            } message: {
                if publishSuccess {
                    Text("La donación #\(nextFolioId) se ha publicado correctamente")
                } else {
                    Text(publishError ?? "Error desconocido")
                }
            }
            .task {
                await fetchLastFolioId()
            }
        }
    }
    
    func fetchLastFolioId() async {
        isLoadingFolioId = true
        do {
            let response = try await SupabaseManager.shared.client
                .from("folio")
                .select("*")
                .order("id_folio", ascending: false)
                .limit(1)
                .execute()
            
            // Debug: Print raw response
            if let jsonString = String(data: response.data, encoding: .utf8) {
                print("📥 Raw response from database:")
                print(jsonString)
            }
            
            let decoder = JSONDecoder()
            // Custom date decoding to handle both date-only and ISO8601 formats
            decoder.dateDecodingStrategy = .custom { decoder in
                let container = try decoder.singleValueContainer()
                let dateString = try container.decode(String.self)
                
                // Try ISO8601 with time first
                let iso8601Formatter = ISO8601DateFormatter()
                if let date = iso8601Formatter.date(from: dateString) {
                    return date
                }
                
                // Try date-only format (yyyy-MM-dd)
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "yyyy-MM-dd"
                dateFormatter.locale = Locale(identifier: "en_US_POSIX")
                dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)
                if let date = dateFormatter.date(from: dateString) {
                    return date
                }
                
                throw DecodingError.dataCorruptedError(in: container, debugDescription: "Cannot decode date string \(dateString)")
            }
            
            do {
                let folios = try decoder.decode([folio].self, from: response.data)
                print("✅ Successfully decoded \(folios.count) folio(s)")
                
                if let lastFolio = folios.first, let lastId = lastFolio.id_folio {
                    nextFolioId = lastId + 1
                    print("🔢 Last folio ID: \(lastId), Next ID will be: \(nextFolioId)")
                } else {
                    // If no folios exist, start with 1
                    nextFolioId = 1
                    print("⚠️ No folios found in database, starting with ID: 1")
                }
            } catch let decodingError {
                print("❌ Decoding error details:")
                print(decodingError)
                if let decodingError = decodingError as? DecodingError {
                    switch decodingError {
                    case .keyNotFound(let key, let context):
                        print("Missing key: \(key.stringValue)")
                        print("Context: \(context.debugDescription)")
                    case .typeMismatch(let type, let context):
                        print("Type mismatch for type: \(type)")
                        print("Context: \(context.debugDescription)")
                    case .valueNotFound(let type, let context):
                        print("Value not found for type: \(type)")
                        print("Context: \(context.debugDescription)")
                    case .dataCorrupted(let context):
                        print("Data corrupted: \(context.debugDescription)")
                    @unknown default:
                        print("Unknown decoding error")
                    }
                }
                throw decodingError
            }
        } catch {
            print("❌ Error fetching last folio ID:")
            print("Error type: \(type(of: error))")
            print("Error description: \(error.localizedDescription)")
            print("Full error: \(error)")
            nextFolioId = 1 // Default to 1 if error
        }
        isLoadingFolioId = false
    }
    
    func publishFolio() async {
        isPublishing = true
        publishError = nil
        
        // Define payload structs
        struct FolioInsert: Encodable {
            let id_donador: Int
            let fecha_in: String
            let status: Int
            let desc: String?
            let fecha_out: String?
        }
        
        struct FolioFotoInsert: Encodable {
            let id_folio: Int
            let url_foto: String
        }
        
        struct FolioCategoriaInsert: Encodable {
            let id_folio: Int
            let id_categoria: Int
        }
        
        do {
            print("🚀 Starting folio publication...")
            guard let idDonador = folioActual.id_donador else {
                throw NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "ID de donador no disponible. Por favor, inicie sesión nuevamente."])
            }
            
            // 1️⃣ Insert folio
            let formatter = ISO8601DateFormatter()
            let folioPayload = FolioInsert(
                id_donador: idDonador,
                fecha_in: formatter.string(from: folioActual.fecha_in),
                status: folioActual.status ?? 1,
                desc: folioActual.desc,
                fecha_out: folioActual.fecha_out != nil ? formatter.string(from: folioActual.fecha_out!) : nil
            )
            
            print("📝 Folio payload: \(folioPayload)")
            
            let folioResponse = try await SupabaseManager.shared.client
                .from("folio")
                .insert(folioPayload)
                .select()
                .execute()
            
            // Decode response
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .custom { decoder in
                let container = try decoder.singleValueContainer()
                let dateString = try container.decode(String.self)
                
                let isoFormatter = ISO8601DateFormatter()
                if let date = isoFormatter.date(from: dateString) {
                    return date
                }
                
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "yyyy-MM-dd"
                dateFormatter.locale = Locale(identifier: "en_US_POSIX")
                dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)
                if let date = dateFormatter.date(from: dateString) {
                    return date
                }
                
                throw DecodingError.dataCorruptedError(in: container, debugDescription: "Cannot decode date string \(dateString)")
            }
            
            let createdFolios = try decoder.decode([folio].self, from: folioResponse.data)
            guard let createdFolio = createdFolios.first, let idFolio = createdFolio.id_folio else {
                throw NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "No se pudo obtener el ID del folio creado"])
            }
            
            print("✅ Folio created with ID: \(idFolio)")
            
            // 2️⃣ Upload images and create folio_foto records
            print("📸 Uploading \(images.count) image(s)...")
            for (index, image) in images.enumerated() {
                if let uiImage = image.asUIImage(), let imageData = uiImage.jpegData(compressionQuality: 0.8) {
                    let fileName = "folio_f\(idFolio)_\(index + 1).jpg"
                    let filePath = "folios/\(fileName)"
                    
                    print("📤 Uploading image \(index + 1): \(filePath)")
                    _ = try await SupabaseManager.shared.client.storage
                        .from("ImageBucket")
                        .upload(path: filePath, file: imageData, options: .init(contentType: "image/jpeg"))
                    
                    let publicURL = try SupabaseManager.shared.client.storage
                        .from("ImageBucket")
                        .getPublicURL(path: filePath)
                    
                    print("🔗 Image URL: \(publicURL.absoluteString)")
                    
                    let fotoPayload = FolioFotoInsert(id_folio: idFolio, url_foto: publicURL.absoluteString)
                    try await SupabaseManager.shared.client
                        .from("folio_foto")
                        .insert(fotoPayload)
                        .execute()
                    
                    print("✅ Image \(index + 1) record created in database")
                }
            }
            
            // 3️⃣ Associate categories
            print("🏷️ Creating category associations...")
            for categoria in listaCate.seleccionadas {
                if let idCategoria = categoria.db_id_categoria {
                    let categoriaPayload = FolioCategoriaInsert(id_folio: idFolio, id_categoria: idCategoria)
                    try await SupabaseManager.shared.client
                        .from("folio_categoria")
                        .insert(categoriaPayload)
                        .execute()
                    
                    print("✅ Category \(categoria.nombre) associated with folio")
                }
            }
            
            // Success
            print("🎉 Folio publication completed successfully!")
            publishSuccess = true
            showAlert = true
            
        } catch {
            print("❌ Error publishing folio:")
            print("Error type: \(type(of: error))")
            print("Error description: \(error.localizedDescription)")
            publishError = "Error: \(error.localizedDescription)"
            publishSuccess = false
            showAlert = true
        }
        
        isPublishing = false
    }


    @MainActor
    func uploadImagesAndCategories(idFolio: Int) async throws {
        // MARK: 1️⃣ Upload images
        print("📸 Uploading \(images.count) image(s)...")
        
        for (index, image) in images.enumerated() {
            guard let uiImage = image.asUIImage(),
                  let imageData = uiImage.jpegData(compressionQuality: 0.8) else {
                print("⚠️ Failed to convert image \(index + 1) to Data")
                continue
            }
            
            let fileName = "folio_f\(idFolio)_\(index + 1).jpg"
            let filePath = "folios/\(fileName)"
            
            print("📤 Uploading image \(index + 1) to path: \(filePath)")
            try await SupabaseManager.shared.client.storage
                .from("ImageBucket")
                .upload(path: filePath, file: imageData, options: .init(contentType: "image/jpeg"))
            
            let publicURL = try SupabaseManager.shared.client.storage
                .from("ImageBucket")
                .getPublicURL(path: filePath)
            
            print("🔗 Image URL: \(publicURL.absoluteString)")
            
            // Insert image record in folio_foto
            struct FolioFotoInsert: Encodable {
                let id_folio: Int
                let url_foto: String
            }
            let fotoPayload = FolioFotoInsert(id_folio: idFolio, url_foto: publicURL.absoluteString)
            
            try await SupabaseManager.shared.client
                .from("folio_foto")
                .insert([fotoPayload])
                .execute()
            
            print("✅ Image \(index + 1) record created in database")
        }
        
        // MARK: 2️⃣ Insert relational table folio_categoria
        let categoriaPayloads = listaCate.seleccionadas.compactMap { categoria -> [String: Int]? in
            guard let idCategoria = categoria.db_id_categoria else { return nil }
            return [
                "id_folio": idFolio,
                "id_categoria": idCategoria
            ]
        }
        
        guard !categoriaPayloads.isEmpty else {
            print("⚠️ No categories selected, skipping relational insert")
            return
        }
        
        print("🏷️ Inserting \(categoriaPayloads.count) categories for folio \(idFolio)...")
        try await SupabaseManager.shared.client
            .from("folio_categoria")
            .insert(categoriaPayloads)
            .execute()
        
        print("✅ All categories inserted for folio \(idFolio)")
    }



}

// Extension to convert SwiftUI Image to UIImage
extension Image {
    func asUIImage() -> UIImage? {
        let controller = UIHostingController(rootView: self)
        let view = controller.view
        
        let targetSize = CGSize(width: 1024, height: 1024)
        view?.bounds = CGRect(origin: .zero, size: targetSize)
        view?.backgroundColor = .clear
        
        let renderer = UIGraphicsImageRenderer(size: targetSize)
        return renderer.image { _ in
            view?.drawHierarchy(in: controller.view.bounds, afterScreenUpdates: true)
        }
    }
}

#Preview {
    FolioView(
        folioActual: .constant(folio(id_folio: nil, id_donador: 1, fecha_in: Date(), fecha_out: nil, status: 1, desc: "Preview")),
        listaCate: CategoriasModel(),
        selectedBazar: nil,
        images: []
    )
}

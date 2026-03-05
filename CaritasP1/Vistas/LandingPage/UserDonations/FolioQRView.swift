import SwiftUI
import Foundation
import CoreImage.CIFilterBuiltins

struct FolioQRView: View {
    @EnvironmentObject var usuariosVM: UsuariosViewModel
    let folio: folio
    
    let context = CIContext()
    let filter = CIFilter.qrCodeGenerator()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Header
                VStack(spacing: 5) {
                    Text("Folio #\(folio.id_folio ?? 0)")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.color1)
                    
                    Text(statusText(for: folio.status))
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 8)
                        .background(statusColor(for: folio.status))
                        .cornerRadius(20)
                }
                .padding(.top, 20)
                
                // QR Code
                GroupBox {
                    VStack(spacing: 15) {
                        Text("Código QR")
                            .font(.headline)
                            .foregroundColor(.color1)
                        
                        Image(uiImage: generateQRCode(folio: String(folio.id_folio ?? 0)))
                            .interpolation(.none)
                            .resizable()
                            .frame(width: 200, height: 200)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                        
                        Text("Presenta este código al realizar tu donación")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                }
                
                // Folio Details
                GroupBox {
                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            Image(systemName: "calendar")
                                .foregroundColor(.color1)
                                .frame(width: 30)
                            VStack(alignment: .leading, spacing: 3) {
                                Text("Fecha de Creación")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                Text(folio.fecha_in, style: .date)
                                    .font(.body)
                                    .fontWeight(.medium)
                            }
                            Spacer()
                        }
                        
                        Divider()
                        
                        if let fecha_out = folio.fecha_out {
                            HStack {
                                Image(systemName: "calendar.badge.checkmark")
                                    .foregroundColor(.color1)
                                    .frame(width: 30)
                                VStack(alignment: .leading, spacing: 3) {
                                    Text("Fecha de Entrega")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                    Text(fecha_out, style: .date)
                                        .font(.body)
                                        .fontWeight(.medium)
                                }
                                Spacer()
                            }
                            
                            Divider()
                        }
                        
                        HStack {
                            Image(systemName: "info.circle")
                                .foregroundColor(.color1)
                                .frame(width: 30)
                            VStack(alignment: .leading, spacing: 3) {
                                Text("Estado")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                Text(statusText(for: folio.status))
                                    .font(.body)
                                    .fontWeight(.medium)
                            }
                            Spacer()
                        }
                        
                        if let desc = folio.desc, !desc.isEmpty {
                            Divider()
                            
                            HStack(alignment: .top) {
                                Image(systemName: "doc.text")
                                    .foregroundColor(.color1)
                                    .frame(width: 30)
                                VStack(alignment: .leading, spacing: 3) {
                                    Text("Descripción")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                    Text(desc)
                                        .font(.body)
                                        .fontWeight(.medium)
                                }
                                Spacer()
                            }
                        }
                    }
                    .padding()
                } label: {
                    HStack {
                        Image(systemName: "list.bullet.rectangle")
                        Text("Detalles de la Donación")
                            .font(.title3)
                            .foregroundColor(.color1)
                    }
                    .padding(.vertical, 5)
                }
                
                // Instructions
                GroupBox {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Image(systemName: "lightbulb.fill")
                                .foregroundColor(.yellow)
                            Text("Instrucciones")
                                .font(.headline)
                                .foregroundColor(.color1)
                        }
                        
                        Text("1. Lleva tu donación al bazar seleccionado")
                            .font(.subheadline)
                        
                        Text("2. Muestra este código QR al personal")
                            .font(.subheadline)
                        
                        Text("3. El personal escaneará el código para registrar tu donación")
                            .font(.subheadline)
                    }
                    .padding()
                }
            }
            .padding()
        }
        .navigationTitle("Detalle de Folio")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(Color.color1, for: .navigationBar)
    }
    
    func generateQRCode(folio: String) -> UIImage {
        let data = Data(folio.utf8)
        filter.setValue(data, forKey: "inputMessage")
        
        if let qrCodeImage = filter.outputImage {
            if let qrCodeCgImage = context.createCGImage(qrCodeImage, from: qrCodeImage.extent) {
                return UIImage(cgImage: qrCodeCgImage)
            }
        }
        return UIImage(systemName: "xmark.circle") ?? UIImage()
    }
    
    func statusText(for status: Int?) -> String {
        switch status {
        case 1: return "Pendiente"
        case 2: return "Cancelado"
        case 3: return "Entregado"
        default: return "Desconocido"
        }
    }
    
    func statusColor(for status: Int?) -> Color {
        switch status {
        case 1: return .orange
        case 2: return .red
        case 3: return .green
        default: return .gray
        }
    }
}

#Preview {
    NavigationStack {
        FolioQRView(folio: folio(
            id_folio: 12345,
            id_donador: 1,
            fecha_in: Date(),
            fecha_out: nil,
            status: 0,
            desc: "Donación de ropa y alimentos"
        ))
        .environmentObject(UsuariosViewModel())
    }
}

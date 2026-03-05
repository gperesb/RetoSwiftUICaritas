//
//  CameraView.swift
//  CaritasP1
//
//  Created by Ale Ordaz on 27/10/25.
//

import Foundation
import AVFoundation
import SwiftUI

struct ImagePicker: UIViewControllerRepresentable {
    @Binding var isShowing: Bool
    @Binding var images: [Image]    
    
    func makeCoordinator() -> Coordinator {
        return Coordinator(isShowing: $isShowing, images: $images)
    }
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.sourceType = .camera
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        @Binding var isShowing: Bool
        @Binding var images: [Image]
        
        init(isShowing: Binding<Bool>, images: Binding<[Image]>) {
            _isShowing = isShowing
            _images = images
        }
        
        func imagePickerController(_ picker: UIImagePickerController,
                                   didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let uiImage = info[.originalImage] as? UIImage {
                images.append(Image(uiImage: uiImage))
            }
            isShowing = false
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            isShowing = false
        }
    }
}


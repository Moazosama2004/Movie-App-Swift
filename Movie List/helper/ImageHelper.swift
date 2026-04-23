//
//  ImageHelper.swift
//  Movie List
//
//  Created by Moaz on 23/04/2026.
//

import UIKit


class ImageHelper {
    
    static func saveImageToDocuments(image: UIImage, fileName: String) -> String? {
        
        let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let fileURL = url.appendingPathComponent(fileName)
        
        if let data = image.jpegData(compressionQuality: 0.9) {
            do {
                try data.write(to: fileURL)
                return fileName
            } catch {
                print("Failed to save image: \(error)")
            }
        }
        
        return nil
    }
    
    static func loadImageFromDocuments(fileName: String) -> UIImage? {
        let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let fileURL = url.appendingPathComponent(fileName)
        return UIImage(contentsOfFile: fileURL.path)
    }
}

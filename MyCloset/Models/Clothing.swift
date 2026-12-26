import Foundation
import SwiftData

enum ClothingCategory:  String, Codable, CaseIterable {
    case shoes = "Ayakkabı"
    case jumper = "Kazak"
    case sweatshirt = "Sweatshirt"
    case shirt = "Bluz"
    case trousers = "Pantolon"
    case skirt = "Etek"
    case dress = "Elbise"
    case coat = "Mont"
}


  @Model class Clothing {
    var name: String
    var color: String
    var fabric: String
    var category: ClothingCategory
    @Attribute(.externalStorage) var photo: Data?
      @Relationship(inverse: \Outfit.clothes) var outfits: [Outfit] = []
      
      
      init (name: String, color: String, fabric: String, category:ClothingCategory, photo: Data?) {
          self.name = name
          self.color = color
          self.fabric = fabric
          self.category = category
          self.photo = photo
          
      }
}

import SwiftUI
import SwiftData
import PhotosUI
struct AddClothingView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var color = ""
    @State private var fabric = ""
    @State private var category = ClothingCategory.coat
    @State private var selectedItem: PhotosPickerItem?
    @State private var photoData: Data?
    var body: some View {
        Form {
            PhotosPicker("Fotoğraf Seç",
                selection: $selectedItem, matching: .images)
            if let photoData, let uiImage = UIImage(data: photoData) {
   Image(uiImage: uiImage)                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
}
            
        TextField("Adı", text: $name)
        TextField("Rengi", text: $color)
        TextField("Kumaş", text: $fabric)
        Picker("Kategori", selection: $category) {
            ForEach(ClothingCategory.allCases, id: \.self) { option in
                Text(option.rawValue).tag(option)
            }
        }
        Button("Kaydet") {
            let clothing = Clothing(name: name, color: color, fabric: fabric, category: category, photo: photoData)
            modelContext.insert(clothing)
            dismiss()
        }
    }
        .task(id: selectedItem) {
            photoData = try? await
            selectedItem?.loadTransferable(type: Data.self)
        }
    }
}

#Preview {
    AddClothingView()
}

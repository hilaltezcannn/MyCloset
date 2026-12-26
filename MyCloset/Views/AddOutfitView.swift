import SwiftUI
import SwiftData
struct AddOutfitView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
@Query private var clothes: [Clothing]
@State private var name = ""
@State private var selectedClothes: [Clothing] = []
    var body: some View {
        Form {
            TextField("Kombin Adı", text: $name)
            ForEach(clothes) { clothing in
                Button {
                    if selectedClothes.contains(clothing) {
                        selectedClothes.removeAll { $0 == clothing }
                    } else {
                        selectedClothes.append(clothing)
                    }
                    
                } label: {
                    HStack {
                        Text(clothing.name)
                        Spacer()
                        if selectedClothes.contains(clothing) {
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }
            Button("Kaydet") {
                let outfit = Outfit(name: name, clothes: selectedClothes)

                modelContext.insert(outfit)
                dismiss()
                
                
            }
            .disabled(name.isEmpty || selectedClothes.isEmpty)
        }
      
    }
}

#Preview {
    AddOutfitView()
}

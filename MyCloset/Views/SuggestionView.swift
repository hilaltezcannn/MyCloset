import SwiftUI
import SwiftData

struct SuggestionView: View {
    @Query private var clothes: [Clothing]
    @State private var suggestion: [Clothing] = []
    @State private var name = ""
    @Environment(\.modelContext) private var modelContext
    func randomClothing(_ categories: [ClothingCategory]) -> Clothing? {
        var result: [Clothing] = []
        for clothing in clothes {
            if  categories.contains(clothing.category){
                result.append(clothing)
            }
        }
        return result.randomElement()
    }
    func suggest() {
        suggestion = []
        if let top = randomClothing([.jumper, .sweatshirt, .shirt]) {
            suggestion.append(top)
        }
        if let bottom = randomClothing([.trousers, .skirt]) {            suggestion.append(bottom)
        }
        
        if let jacket = randomClothing([.coat]) {
            suggestion.append(jacket)
        }
        if let shoes = randomClothing([.shoes]) {
            suggestion.append(shoes)
        }
    }
    
    var body: some View {
        VStack(spacing: 20) {
            ForEach(suggestion) { clothing in
                if let photo = clothing.photo, let uiImage = UIImage(data: photo) {
                    
       Image(uiImage: uiImage)                    .resizable()
                        .scaledToFill()
                        .frame(width: 120, height: 130)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            Button("Kombin Öner") {
                suggest()
            }
            .buttonStyle(.borderedProminent)
            TextField("Kombin Adı", text: $name)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal, 40)
            Button("Kaydet") {
                let outfit = Outfit(name: name, clothes: suggestion)

                modelContext.insert(outfit)
                name = ""
                suggestion = []
                
                
            }
            .disabled(name.isEmpty || suggestion.isEmpty)
        }
            
        }
    }


#Preview {
    SuggestionView()
}

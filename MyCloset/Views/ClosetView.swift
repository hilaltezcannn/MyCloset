import SwiftUI
import SwiftData

struct ClosetView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var showAdd = false
    @State private var selectedCategory: ClothingCategory? = nil
    @Query private var clothes: [Clothing]
    let columns = [GridItem(.flexible()), GridItem(.flexible())]
    var filteredClothes: [Clothing] {
        if selectedCategory == nil {
            return clothes
        }
        var result: [Clothing] = []
        for clothing in clothes {
            if clothing.category == selectedCategory {
                result.append(clothing)
            }
        }
        return result
        
    }
    var body: some View {
        NavigationStack {
            ScrollView {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        Button("Tümü") {
                            selectedCategory = nil
                        }
                        .tint(selectedCategory == nil ? .blue : .gray)
                        ForEach(ClothingCategory.allCases, id: \.self) { option in
                            Button(option.rawValue) {
                                selectedCategory = option
                            }
                            .tint(selectedCategory == option ? .blue : .gray)
                        }
                    }
                    .buttonStyle(.bordered)
                    .buttonBorderShape(.capsule)
                    .padding(.horizontal)
                }
                LazyVGrid(columns: columns) {
                    ForEach(filteredClothes) { clothing in
                        VStack (alignment: .leading) {
                            if let photo = clothing.photo, let uiImage = UIImage(data: photo) {
                                
                   Image(uiImage: uiImage)                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 170, height: 200)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                            } else {
                               
                                    RoundedRectangle(cornerRadius: 12)
                                    .fill(.gray.opacity(0.2))
                                    
                                    .frame(width: 170, height: 200)
                                    .overlay {
                                        Image(systemName: "tshirt")
                                            .font(.largeTitle)
                                        
                                    }
                            }
                            
                            
                            Text(clothing.name)
                            
                            Text(clothing.category.rawValue)
                                .foregroundStyle(.secondary)
                        }
                        .contextMenu {
                            Button("Sil", role: .destructive) {
                                modelContext.delete(clothing)
                            }
                        }
                    }
                }
                .padding()
            }
        
        .navigationTitle("Dolabım")
        .toolbar {
            Button {
                showAdd = true
            } label: {
                Image(systemName: "plus")
            }
        }
        .sheet(isPresented: $showAdd){
            AddClothingView()
            
        }
    }
    }
}

#Preview {
    ClosetView()
}

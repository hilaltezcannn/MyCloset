import SwiftUI
import SwiftData

struct OutfitsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var outfits: [Outfit]
    @State private var showAdd = false
    var body: some View {
        NavigationStack {
            List(outfits) { outfit in
                VStack(alignment: .leading) {
                    Text(outfit.name)
                        .font(.headline)
                    ScrollView(.horizontal,
                               showsIndicators: false) {
                        HStack {
                            ForEach(outfit.clothes) { clothing in
                            
                                if let photo = clothing.photo, let uiImage = UIImage(data: photo) {
                                    
                       Image(uiImage: uiImage)                    .resizable()
                                        .scaledToFill()
                                        .frame(width: 80, height: 100)
                                        .clipShape(RoundedRectangle(cornerRadius: 12))
                                }
                            
                            }
                        }
                    }
                }
                .contextMenu {
                    Button("Sil", role: .destructive) {
                        modelContext.delete(outfit)
                    }
                }
            }
            .navigationTitle("Kombinlerim")
            .toolbar {
                Button {
                    showAdd = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showAdd){
                AddOutfitView()
                
            }
        }
    }
}

#Preview {
    OutfitsView()
}

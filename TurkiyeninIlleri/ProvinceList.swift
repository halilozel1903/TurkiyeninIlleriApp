import SwiftUI

struct ProvinceList: View {
    @State private var search = ""
    /// Nil shows every region.
    @State private var region: String?

    private let regions = Set(Province.all.map(\.region)).sorted()

    private var provinces: [Province] {
        Province.all.matching(search).filter { region == nil || $0.region == region }
    }

    var body: some View {
        NavigationStack {
            List(provinces) { province in
                NavigationLink(value: province) { ProvinceRow(province: province) }
            }
            .overlay {
                if provinces.isEmpty { ContentUnavailableView.search(text: search) }
            }
            .navigationTitle("Provinces")
            .navigationDestination(for: Province.self) { ProvinceDetail(province: $0) }
            .searchable(
                text: $search,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Name or plate number"
            )
            .toolbar {
                Menu("Region", systemImage: "line.3.horizontal.decrease") {
                    Picker("Region", selection: $region) {
                        Text("All regions").tag(String?.none)
                        ForEach(regions, id: \.self) { Text($0).tag(Optional($0)) }
                    }
                }
            }
        }
    }
}

private struct ProvinceRow: View {
    let province: Province

    var body: some View {
        HStack(spacing: 14) {
            Image(province.image)
                .resizable()
                .scaledToFit()
                .padding(4)
                .frame(width: 52, height: 52)
                .background(.white, in: .rect(cornerRadius: 10))
            VStack(alignment: .leading) {
                Text(province.name).font(.headline)
                Text(province.region).font(.subheadline).foregroundStyle(.secondary)
            }
            Spacer()
            Text(province.plateNumber)
                .font(.title3.monospacedDigit().bold())
                .foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    ProvinceList()
}

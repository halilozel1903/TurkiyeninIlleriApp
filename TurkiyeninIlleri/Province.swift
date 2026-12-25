import Foundation

/// One of the 81 provinces, as listed in provinces.json.
struct Province: Decodable, Hashable, Identifiable, Sendable {
    /// The number that license plates from here start with.
    let plate: Int
    let name: String
    /// The name of the municipality's logo in the assets. The photo has the same name with "-famous".
    let image: String
    let region: String
    let population: Int
    /// In square kilometers.
    let area: Double
    /// In meters.
    let altitude: Double
    let areaCodes: [Int]
    let latitude: Double
    let longitude: Double
    /// What the photo shows.
    let famousFor: String
    let districts: [String]

    var id: Int { plate }
    /// The plate number with two digits, as it is on a license plate.
    var plateNumber: String { plate < 10 ? "0\(plate)" : "\(plate)" }

    static let all: [Province] = {
        guard let url = Bundle.main.url(forResource: "provinces", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let provinces = try? JSONDecoder().decode([Province].self, from: data)
        else {
            assertionFailure("provinces.json is missing or broken")
            return []
        }
        return provinces
    }()
}

extension [Province] {
    /// Finds provinces by name or plate number. "istanbul", "Istanbul" and "34" all find İstanbul.
    func matching(_ search: String) -> [Province] {
        let search = search.simplified
        if search.isEmpty { return self }
        return filter { $0.name.simplified.contains(search) || $0.plateNumber == search || "\($0.plate)" == search }
    }
}

private extension String {
    /// Lowercase and without accents. The dotless ı is a letter of its own, so it needs its own step.
    var simplified: String {
        trimmingCharacters(in: .whitespaces)
            .folding(options: [.caseInsensitive, .diacriticInsensitive], locale: Locale(identifier: "en"))
            .replacingOccurrences(of: "ı", with: "i")
    }
}

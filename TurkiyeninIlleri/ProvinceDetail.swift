import SwiftUI

struct ProvinceDetail: View {
    let province: Province

    @State private var forecast: Forecast?
    @State private var error: String?

    var body: some View {
        List {
            Section {
                Image("\(province.image)-famous")
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .frame(height: 210)
                    .clipped()
                    .overlay(alignment: .bottomLeading) {
                        Text(province.famousFor)
                            .font(.headline)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(.regularMaterial, in: .capsule)
                            .padding(12)
                    }
                    .listRowInsets(EdgeInsets())
                    .accessibilityElement(children: .combine)
            }
            Section("Weather") { weather }
            Section("Facts") {
                LabeledContent("Plate number", value: province.plateNumber)
                LabeledContent("Region", value: province.region)
                LabeledContent("Population", value: province.population.formatted())
                LabeledContent("Area", value: "\(province.area.formatted()) km²")
                LabeledContent("Altitude", value: "\(province.altitude.formatted()) m")
                LabeledContent("Area code", value: province.areaCodes.map(String.init).joined(separator: ", "))
            }
            Section("\(province.districts.count) districts") {
                Text(province.districts.joined(separator: ", "))
            }
        }
        .navigationTitle(province.name)
        .navigationBarTitleDisplayMode(.inline)
        .task { await load() }
        .refreshable { await load() }
    }

    @ViewBuilder private var weather: some View {
        if let forecast {
            let condition = Condition(code: forecast.current.weatherCode)
            HStack {
                Label { Text(condition.text) } icon: { WeatherIcon(condition: condition) }
                Spacer()
                Text(degrees(forecast.current.temperature)).font(.title2.bold())
            }
            ForEach(forecast.days.dropFirst()) { day in
                HStack {
                    Text(day.date?.formatted(utcWeekday) ?? day.id)
                    Spacer()
                    WeatherIcon(condition: day.condition).accessibilityLabel(day.condition.text)
                    Text("\(degrees(day.min)) / \(degrees(day.max))").monospacedDigit()
                }
            }
            Text("Weather data by [Open-Meteo.com](https://open-meteo.com)")
                .font(.footnote)
                .foregroundStyle(.secondary)
        } else if let error {
            Label(error, systemImage: "exclamationmark.triangle")
            Button("Try again") { Task { await load() } }
        } else {
            ProgressView().frame(maxWidth: .infinity)
        }
    }

    /// The dates come without a time and are read as UTC, so they are also shown in UTC.
    private var utcWeekday: Date.FormatStyle {
        var style = Date.FormatStyle().weekday(.wide)
        style.timeZone = .gmt
        return style
    }

    private func degrees(_ value: Double) -> String {
        "\(value.formatted(.number.precision(.fractionLength(0))))°"
    }

    private func load() async {
        do {
            forecast = try await Forecast.load(for: province)
            error = nil
        } catch {
            if !Task.isCancelled { self.error = error.localizedDescription }
        }
    }
}

#Preview {
    NavigationStack { ProvinceDetail(province: Province.all[33]) }
}

private struct WeatherIcon: View {
    let condition: Condition

    var body: some View {
        let colors = condition.colors
        Image(systemName: condition.symbol)
            .symbolRenderingMode(.palette)
            .foregroundStyle(colors[0], colors[1], colors.last ?? colors[1])
    }
}

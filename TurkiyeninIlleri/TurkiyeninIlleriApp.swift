import SwiftUI

@main
struct TurkiyeninIlleriApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                ProvinceList()
                    .tabItem { Label("Provinces", systemImage: "map.fill") }
                QuizView()
                    .tabItem { Label("Quiz", systemImage: "questionmark.circle.fill") }
            }
            .tint(.red)
        }
    }
}

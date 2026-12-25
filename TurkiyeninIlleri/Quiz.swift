/// Questions about the provinces, made from the same data as the list.
struct Quiz: Sendable {
    struct Question: Hashable, Sendable {
        let text: String
        let choices: [String]
        let answer: String
    }

    let questions: [Question]
    private(set) var index = 0
    private(set) var score = 0
    /// The choice for the current question, or nil before the answer.
    private(set) var choice: String?

    var question: Question? { questions.indices.contains(index) ? questions[index] : nil }
    var isFinished: Bool { index >= questions.count }

    init(provinces: [Province], count: Int = 10) {
        var generator = SystemRandomNumberGenerator()
        self.init(provinces: provinces, count: count, using: &generator)
    }

    init(provinces: [Province], count: Int, using generator: inout some RandomNumberGenerator) {
        let regions = Set(provinces.map(\.region)).sorted()
        questions = provinces.shuffled(using: &generator).prefix(count).enumerated().map { index, province in
            // Three kinds of questions take turns.
            switch index % 3 {
            case 0:
                Self.question(
                    "Which province has the plate number \(province.plateNumber)?",
                    answer: province.name, from: provinces.map(\.name), using: &generator
                )
            case 1:
                Self.question(
                    "Which region is \(province.name) in?",
                    answer: province.region, from: regions, using: &generator
                )
            default:
                Self.question(
                    "What is the plate number of \(province.name)?",
                    answer: province.plateNumber, from: provinces.map(\.plateNumber), using: &generator
                )
            }
        }
    }

    /// Only the first choice counts.
    mutating func choose(_ choice: String) {
        guard self.choice == nil, let question else { return }
        self.choice = choice
        if choice == question.answer { score += 1 }
    }

    mutating func next() {
        guard choice != nil else { return }
        choice = nil
        index += 1
    }

    private static func question(
        _ text: String, answer: String, from all: [String], using generator: inout some RandomNumberGenerator
    ) -> Question {
        let wrong = all.filter { $0 != answer }.shuffled(using: &generator).prefix(3)
        return Question(text: text, choices: (wrong + [answer]).shuffled(using: &generator), answer: answer)
    }
}

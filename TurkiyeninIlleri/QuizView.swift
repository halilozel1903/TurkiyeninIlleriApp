import SwiftUI

struct QuizView: View {
    @State private var quiz = Quiz(provinces: Province.all)

    var body: some View {
        NavigationStack {
            Group {
                if let question = quiz.question {
                    QuestionView(quiz: $quiz, question: question)
                } else {
                    result
                }
            }
            .navigationTitle("Quiz")
        }
    }

    private var result: some View {
        ContentUnavailableView {
            Label("\(quiz.score) of \(quiz.questions.count) right", systemImage: "flag.checkered")
        } description: {
            Text("The list of provinces has all the answers.")
        } actions: {
            Button("Play again") { quiz = Quiz(provinces: Province.all) }
                .buttonStyle(.borderedProminent)
        }
    }
}

private struct QuestionView: View {
    @Binding var quiz: Quiz
    let question: Quiz.Question

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("Question \(quiz.index + 1) of \(quiz.questions.count)")
                    Spacer()
                    Text("Score: \(quiz.score)")
                }
                .foregroundStyle(.secondary)
                ProgressView(value: Double(quiz.index), total: Double(quiz.questions.count))
                Text(question.text)
                    .font(.title2.bold())
                    .padding(.vertical, 12)
                ForEach(question.choices, id: \.self) { choice in
                    Button {
                        quiz.choose(choice)
                    } label: {
                        HStack {
                            Text(choice)
                            Spacer()
                            if let symbol = symbol(for: choice) { Image(systemName: symbol) }
                        }
                        .padding()
                        .background(color(for: choice).opacity(0.18), in: .rect(cornerRadius: 14))
                        .contentShape(.rect)
                    }
                    .buttonStyle(.plain)
                    .disabled(quiz.choice != nil)
                    .accessibilityIdentifier("choice")
                }
                Button(quiz.index + 1 == quiz.questions.count ? "Finish" : "Next") { quiz.next() }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .frame(maxWidth: .infinity)
                    .opacity(quiz.choice == nil ? 0 : 1)
                    .disabled(quiz.choice == nil)
            }
            .padding()
        }
    }

    /// After the answer, the right choice is green and a wrong one is red.
    private func color(for choice: String) -> Color {
        guard let chosen = quiz.choice else { return .gray }
        if choice == question.answer { return .green }
        return choice == chosen ? .red : .gray
    }

    private func symbol(for choice: String) -> String? {
        guard let chosen = quiz.choice else { return nil }
        if choice == question.answer { return "checkmark" }
        return choice == chosen ? "xmark" : nil
    }
}

#Preview {
    QuizView()
}

import SwiftUI

struct ChallengeView: View {
    let challengeTest: ChallengeTest
    @Binding var numberOfAnswered: Int
    
    @Environment(\.verticalSizeClass) var verticalSizeClass
    @Environment(\.questionPerSession) var questionPerSession
    
    @State var showAnswers = false
    
    var body: some View {
        if verticalSizeClass == .compact {
            VStack {
                HStack {
                    Button(action: {
                        showAnswers = !showAnswers
                    }) {
                        QuestionView(question: challengeTest.challenge.question)
                    }
                    
                    if showAnswers {
                        Divider()
                        ChoicesView(challengeTest: challengeTest)
                    }
                }
                
                ScoreView(
                    numberOfQuestions: questionPerSession,
                    numberOfAnswered: $numberOfAnswered
                )
            }
        } else {
            
            VStack {
                Button(action: {
                    showAnswers = !showAnswers
                }) {
                    QuestionView(
                        question: challengeTest.challenge.question)
                    .frame(height: 300)
                }
                ScoreView(
                    numberOfQuestions: questionPerSession,
                    numberOfAnswered: $numberOfAnswered
                )
                
                if showAnswers {
                    Divider()
                    ChoicesView(challengeTest: challengeTest)
                        .frame(height: 300)
                        .padding()
                }
            }
        }
    }
}

struct ChallengeView_Previews: PreviewProvider {
    
    @State static var numberOfAnswered: Int = 0
    
  static let challengeTest = ChallengeTest(
    challenge: Challenge(
      question: "おねがい　します",
      pronunciation: "Onegai shimasu",
      answer: "Please"
    ),
    answers: ["Thank you", "Hello", "Goodbye"]
  )
  
  static var previews: some View {
    return ChallengeView(
        challengeTest: challengeTest,
        numberOfAnswered: $numberOfAnswered
    )
  }
}

//struct ChallengeView: View {
//  let challengeTest: ChallengeTest
//    @Binding var numberOfAnswered: Int
//    
//    @Environment(\.verticalSizeClass) var verticalSizeClass
//  
//  @State var showAnswers = false
//  
//  var body: some View {
//    VStack {
//      Button(action: {
//        showAnswers.toggle()
//      }) {
//          QuestionView(question: challengeTest.challenge.question)
//          .frame(height: 300)
//      }
//      
//      ScoreView(
//        numberOfQuestions: 5,
//        numberOfAnswered: $numberOfAnswered
//      )
//      
//      if showAnswers {
//        Divider()
//        ChoicesView(challengeTest: challengeTest)
//          .frame(height: 300)
//          .padding()
//      }
//    }
//  }
//}

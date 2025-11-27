import SwiftUI

struct HomeView: View {
    
    @State var selectedTab = 0
    
    @EnvironmentObject var userManager: UserManager
    @EnvironmentObject var challengesViewModel: ChallengesViewModel
    
    var body: some View {
      TabView(selection: $selectedTab) {
          PracticeView(
            challengeTest: $challengesViewModel.currentChallenge,
            userName: $userManager.profile.name,
            numberOfAnswered: .constant(challengesViewModel.numberOfAnswered)
          )
          .tabItem({
              VStack {
                  Image(systemName: "rectangle.dock")
                  Text("Challenge")
              }
          })
          .tag(1)
//          .environment(
//            \.questionsPerSession,
//             challengesViewModel.numberOfQuestions
//          )
          
          SettingsView()
              .tabItem({
                  VStack {
                      Image(systemName: "gear")
                      Text("Settings")
                  }
              })
              .tag(2)
      }
      .accentColor(.orange)
  }
}

struct HomeView_Previews: PreviewProvider {
  static var previews: some View {
    HomeView()
          .environmentObject(UserManager())
          .environmentObject(ChallengesViewModel())
  }
}

import SwiftUI

struct AwardsView: View {
  
  @EnvironmentObject var flightNavigation: AppEnvironment
  @State var selectedAward: AwardInformation?
  @Namespace var cardNamespace

  var awardArray: [AwardInformation] {
    flightNavigation.awardList
  }

  var awardColumns: [GridItem] {
    [GridItem(.adaptive(minimum: 150, maximum: 170))]
  }

  var activeAwards: [AwardInformation] {
    awardArray.filter { $0.awarded }
  }

  var inactiveAwards: [AwardInformation] {
    awardArray.filter { !$0.awarded }
  }

  var body: some View {
    ZStack {
      if let award = selectedAward {
        AwardDetails(award: award)
          .background(Color.white)
          .shadow(radius: 5.0)
          .clipShape(RoundedRectangle(cornerRadius: 20.0))
          .onTapGesture {
            withAnimation {
              selectedAward = nil
            }
          }
          .matchedGeometryEffect(
            id: award.hashValue,
            in: cardNamespace,
            anchor: .topLeading
          )
          .navigationTitle(award.title)
      } else {
        ScrollView {
          LazyVGrid(columns: awardColumns) {
            AwardGrid(
              title: "Awarded",
              awards: activeAwards,
              selected: $selectedAward,
              namespace: cardNamespace
            )
            AwardGrid(
              title: "Not Awarded",
              awards: inactiveAwards,
              selected: $selectedAward,
              namespace: cardNamespace
            )
          }
        }
        .navigationTitle("Your Awards")
      }
    }
    .background(
      Image("background-view")
        .resizable()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .edgesIgnoringSafeArea(.bottom)
    )
  }
}


struct AwardsView_Previews: PreviewProvider {
  static var previews: some View {
    NavigationStack {
      AwardsView()
    }
    .environmentObject(AppEnvironment())
  }
}

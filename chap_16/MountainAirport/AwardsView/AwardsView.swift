import SwiftUI

struct AwardGrid: View {
  
  var title: String
  var awards: [AwardInformation]
  
  var body: some View {
    Section(
      header: Text(title)
        .frame(maxWidth: .infinity)
        .font(.title)
        .foregroundColor(.white)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 10))
    ) {
      ForEach(awards) { award in
        NavigationLink(value: award) {
          AwardCardView(award: award)
            .foregroundColor(.black)
            .aspectRatio(0.67, contentMode: .fit)
        }
      }
    }
  }
}

struct AwardsView: View {
  @EnvironmentObject var flightNavigation: AppEnvironment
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
    NavigationStack {
      ScrollView {
        LazyVGrid(columns: awardColumns) {
          AwardGrid(title: "Awarded", awards: activeAwards)
          AwardGrid(title: "Not Awarded", awards: inactiveAwards)
        }
        .navigationDestination(for: AwardInformation.self) {
          award in
          AwardDetails(award: award)
        }
        .font(.title)
        .foregroundColor(.white)
        .padding()
      }
      .navigationTitle("Your Awards")
      .padding()
      .background(
        Image("background-view")
          .resizable()
          .frame(maxWidth: .infinity, maxHeight: .infinity)
      )
    }
  }
}

struct AwardsView_Previews: PreviewProvider {
  static var previews: some View {
    AwardsView()
      .environmentObject(AppEnvironment())
  }
}

//var awardColumns: [GridItem] {
//  [
//    GridItem(.flexible(minimum: 100, maximum: 160)),
//    GridItem(.flexible(minimum: 100, maximum: 160))
//  ]
//}

//LazyVGrid(columns: awardColumns, spacing: 15) {
//  ForEach(awardArray) { award in
//    NavigationLink(value: award) {
//      AwardCardView(award: award)
//        .foregroundColor(.black)
//        .aspectRatio(0.67, contentMode: .fit)
//        //.frame(width: 160, height: 220)
//    }
//  }
//}
//.navigationDestination(for: AwardInformation.self) {
//  award in
//  AwardDetails(award: award)
//}
//.font(.title)
//.foregroundColor(.white)
//.padding()


//LazyVGrid(
//  columns: [
//    GridItem(.fixed(160)),
//    GridItem(.fixed(160))
//  ],
//  spacing: 15
//) {
//  ForEach(awardArray) { award in
//    NavigationLink(value: award) {
//      AwardCardView(award: award)
//        .foregroundColor(.black)
//        .frame(width: 150, height: 220)
//    }
//  }
//}
//.navigationDestination(for: AwardInformation.self) {
//  award in
//  AwardDetails(award: award)
//}
//.font(.title)
//.foregroundColor(.white)
//.padding()
//}
//.navigationTitle("Your Awards")
//.padding()
//.background(
//Image("background-view")
//  .resizable()
//  .frame(maxWidth: .infinity, maxHeight: .infinity)
//)

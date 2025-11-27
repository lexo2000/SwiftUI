import SwiftUI

enum FlightViewId: CaseIterable {
  case showFlightStatus
  case searchFlights
  case showLastFlight
  case showAwards
  case timeline
}

struct ViewButton: Identifiable {
  var id: FlightViewId
  var title: String
  var subtitle: String
  var imageName: String
}

struct WelcomeView: View {
  @StateObject var flightInfo = FlightData()
  @StateObject private var appEnvironment = AppEnvironment()
  @State private var selectedView: FlightViewId?

  var sidebarButtons: [ViewButton] {
    var buttons: [ViewButton] = []

    buttons.append(
      ViewButton(
        id: .showFlightStatus,
        title: "Flight Status",
        subtitle: "Departure and arrival information",
        imageName: "airplane"
      )
    )

    buttons.append(
      ViewButton(
        id: .searchFlights,
        title: "Search Flights",
        subtitle: "Search Upcoming Flights",
        imageName: "magnifyingglass"
      )
    )

    buttons.append(
      ViewButton(
        id: .showAwards,
        title: "Your Awards",
        subtitle: "Earn rewards for your airport interactions",
        imageName: "star"
      )
    )

    buttons.append(
      ViewButton(
        id: .timeline,
        title: "Flight Timeline",
        subtitle: "Flight Timeline",
        imageName: "timelapse")
    )

    if
      let flightId = appEnvironment.lastFlightId,
      let flight = flightInfo.getFlightById(flightId) {
      buttons.append(
        ViewButton(
          id: .showLastFlight,
          title: "\(flight.flightName)",
          subtitle: "The Last Flight You Viewed",
          imageName: "suit.heart.fill"
        )
      )
    }

    return buttons
  }

  var body: some View {
    NavigationSplitView {
      WelcomeAnimation()
        .frame(height: 40)
        .padding()
      List(sidebarButtons, selection: $selectedView) { button in
        WelcomeButtonView(
          title: button.title,
          subTitle: button.subtitle,
          imageName: button.imageName
        )
      }
      .navigationTitle("Mountain Airport")
      .listStyle(.plain)
    } detail: {
      if let view = selectedView {
        switch view {
        case .showFlightStatus:
          FlightStatusBoard(flights: flightInfo.getDaysFlights(Date()))
        case .searchFlights:
          SearchFlights(flightData: flightInfo.flights)
        case .showLastFlight:
          if
            let id = appEnvironment.lastFlightId,
            let lastFlight = flightInfo.getFlightById(id) {
            FlightStatusBoard(
              flights: flightInfo.getDaysFlights(Date()),
              flightToShow: lastFlight
            )
          }
        case .showAwards:
          AwardsView()
        case .timeline:
          FlightTimelineView(
            flights: flightInfo.flights.filter {
              Calendar.current.isDate($0.localTime, inSameDayAs: Date())
            }
          )
        }
      } else {
        Text("Select an option in the sidebar.")
      }
    }
    .environmentObject(appEnvironment)
  }
}

struct ContentView_Previews: PreviewProvider {
  static var previews: some View {
    WelcomeView()
  }
}

import SwiftUI

struct FlightSearchDetails: View {
  var flight: FlightInformation
  @EnvironmentObject var lastFlightInfo: AppEnvironment
  
  @Binding var showModal: Bool
  @State private var rebookAlert = false
  
  @State private var phone = ""
  @State private var password = ""
  
  @State private var checkInFlight: CheckInInfo?
  @State private var showCheckIn = false
  
  @State private var showFlightHistory = false

  var body: some View {
    ZStack {
      Image("background-view")
        .resizable()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
      VStack(alignment: .leading) {
        HStack {
          FlightDetailHeader(flight: flight)
          Spacer()
          Button("Close") {
            showModal = false
          }
        }
        if flight.status == .canceled {
          if flight.isCheckInAvailable {
            Button("Check In for Flight") {
              checkInFlight = CheckInInfo(
                airline: flight.airline,
                flight: flight.number)
              showCheckIn = true
            }
            //.alert(
            .confirmationDialog(
              "Check In",
              isPresented: $showCheckIn,
              presenting: checkInFlight
            ) { checkIn in
              Button("Check In") {
                print( "Check-in for \(checkIn.airline) \(checkIn.flight)."
                )
              }
              Button("Reschedule", role: .destructive) {
                print("Reschedule flight.")
              }
              Button("Not Now", role: .cancel) { }
            } message: { checkIn in
              Text("Check in for \(checkIn.airline)" + "Flight \(checkIn.flight)")
            }
          }
        }
        Button("On-Time History") {
          showFlightHistory.toggle()
        }
        .popover(
          isPresented: $showFlightHistory,
          arrowEdge: .top
        ) {
          FlightTimeHistory(flight: flight)
        }
        FlightInfoPanel(flight: flight)
          .padding()
          .background(
            RoundedRectangle(cornerRadius: 20.0)
              .opacity(0.3)
          )
        Spacer()
      }.foregroundColor(.white)
      .padding()
    }.onAppear {
      lastFlightInfo.lastFlightId = flight.id
    }
    .interactiveDismissDisabled()
  }
}

struct FlightSearchDetails_Previews: PreviewProvider {
  static var previews: some View {
    FlightSearchDetails(
      flight: FlightData.generateTestFlight(date: Date()),
      showModal: .constant(true)
    ).environmentObject(AppEnvironment())
  }
}

//if flight.status == .canceled {
//  if flight.isCheckInAvailable {
//    Button("Check In for Flight") {
//      checkInFlight = CheckInInfo(
//        airline: flight.airline,
//        flight: flight.number)
//    }
//    .actionSheet(item: $checkInFlight) { checkIn in
//        
//      ActionSheet(
//        title: Text("Check In"),
//        message: Text("Check in for \(checkIn.airline)" + "Flight \(checkIn.flight)"),
//        buttons: [
//          .cancel(Text("Not now")),
//          .destructive(Text("Reschedule")) {
//            print("Reschedule flight.")
//          },
//          .default(Text("Check In")) {
//            print("Check-in for \(checkIn.airline) \(checkIn.flight).")
//          }
//        ]
//      )
//    }
//  }
//}

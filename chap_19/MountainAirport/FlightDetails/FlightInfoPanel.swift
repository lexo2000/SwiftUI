import SwiftUI

struct FlightInfoPanel: View {
  var flight: FlightInformation
  @State private var showTerminal = false

  var timeFormatter: DateFormatter {
    let tdf = DateFormatter()
    tdf.timeStyle = .short
    tdf.dateStyle = .none
    return tdf
  }

  var body: some View {
    HStack(alignment: .top) {
      Image(systemName: "info.circle")
        .resizable()
        .frame(width: 35, height: 35, alignment: .leading)
      VStack(alignment: .leading) {
        Text("Flight Details")
          .font(.title2)
        if flight.direction == .arrival {
          Text("Arriving at Gate \(flight.gate)")
          Text("Flying from \(flight.otherAirport)")
        } else {
          Text("Departing from Gate \(flight.gate)")
          Text("Flying to \(flight.otherAirport)")
        }
        Text(flight.flightStatus) + Text(" (\(timeFormatter.string(from: flight.localTime)))")
        Button {
          showTerminal.toggle()
        } label: {
          HStack {
            Image(systemName: "airplane.circle")
              .imageScale(.large)
              .padding(10)
              .rotationEffect(.degrees(showTerminal ? 90 : 270 ))
              .animation(.linear(duration: 1.0), value: showTerminal)
            Spacer()
            Text(showTerminal ? "Hide Terminal Map" : "Show Terminal Map")
            Spacer()
            Image(systemName: "airplane.circle")
              .imageScale(.large)
              .padding(10)
              .rotationEffect(.degrees(showTerminal ? 90 : 270 )) //  -90 630
              .scaleEffect(showTerminal ? 1.5 : 1.0)
//              .animation(.spring(
//                response: 0.55,
//                dampingFraction: 0.45,
//                blendDuration: 0
//              ), value: showTerminal)
//              .animation(.interpolatingSpring(
//                mass: 1,
//                stiffness: 100,
//                damping: 10,
//                initialVelocity: 0
//              ), value: showTerminal)
              //.animation(.default.speed(0.33), value: showTerminal) // 0.8
          }
        }
        if showTerminal {
          TerminalMapView(flight: flight)
        }
        Spacer()
      }
    }
  }
}

struct FlightInfoPanel_Previews: PreviewProvider {
  static var previews: some View {
    FlightInfoPanel(
      flight: FlightData.generateTestFlight(date: Date())
    )
  }
}

import SwiftUI

struct PieSegment: Identifiable {
  var id = UUID()
  var fraction: Double
  var name: String
  var color: Color
}

struct HistoryPieChart: View {
  
  var flightHistory: [FlightHistory]
  
  var onTimeCount: Int {
    flightHistory.filter { $0.timeDifference <= 0 }.count
  }
  
  var shortDelayCount: Int {
    flightHistory.filter { $0.timeDifference > 0 && $0.timeDifference <= 15 }.count
  }
  
  var longDelayCount: Int {
    flightHistory.filter { $0.timeDifference > 15 && $0.actualTime != nil }.count
  }
  
  var canceledCount: Int {
    flightHistory.filter { $0.status == .canceled }.count
  }
  
  var pieElements: [PieSegment] {
    let historyCount = Double(flightHistory.count)
    
    let onTimeFrac = Double(onTimeCount) / historyCount
    let shortFrac = Double(shortDelayCount) / historyCount
    let longFrac = Double(longDelayCount) / historyCount
    let cancelFrac = Double(canceledCount) / historyCount
    
    let darkRed = Color(red: 0.5, green: 0, blue: 0)
    
    let segments = [
      PieSegment(fraction: onTimeFrac, name: "On-Time", color: .green),
      PieSegment(fraction: shortFrac, name: "Short Delay", color: .yellow),
      PieSegment(fraction: longFrac, name: "Long Delay", color: .red),
      PieSegment(fraction: cancelFrac, name: "Canceled", color: darkRed)
    ]
    
    return segments.filter { $0.fraction > 0 }
  }
  
  var body: some View {
    HStack {
      GeometryReader { proxy in
        let proxySize = proxy.size
        let radius = min(proxySize.width, proxySize.height) / 2
        let center = CGPoint(x: proxySize.width / 2.0, y: proxySize.height / 2.0)
        var startAngle = 360.0
        
        ForEach(pieElements) { segment in
          let endAngle = startAngle - segment.fraction * 360.0
          
          Path { pieChart in
            pieChart.move(to: center)
            
            pieChart.addArc(
              center: center,
              radius: radius,
              startAngle: .degrees(startAngle),
              endAngle: .degrees(endAngle),
              clockwise: true
            )
            
            pieChart.closeSubpath()
            startAngle = endAngle
          }
          .foregroundColor(segment.color)
          .rotationEffect(.degrees(-90))
        }
      }
      VStack(alignment: .leading) {
        ForEach(pieElements) { segment in
          HStack {
            Rectangle()
              .frame(width: 20, height: 20)
              .foregroundColor(segment.color)
            Text(segment.name)
          }
        }
      }
    }
  }
}

#Preview {
    HistoryPieChart(
      flightHistory: FlightData.generateTestFlightHistory(date: Date()).history
    )
}

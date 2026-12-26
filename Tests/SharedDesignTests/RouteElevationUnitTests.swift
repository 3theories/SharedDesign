import Foundation
@testable import SharedDesign
import Testing

struct RouteElevationUnitTests {
    @Test func milesShowElevationInFeet() {
        let elevation = DistanceUnit.miles.elevation(meters: 21)
        #expect(elevation.unit == .feet)
        #expect(elevation.value.rounded() == 69)
    }

    @Test func kilometersKeepElevationInMeters() {
        #expect(DistanceUnit.kilometers.elevation(meters: 21) == Measurement(value: 21, unit: .meters))
    }

    @Test func axisLabelNamesTheUnitTheChartPlots() {
        #expect(DistanceUnit.miles.elevationAxisLabel != DistanceUnit.kilometers.elevationAxisLabel)
    }
}

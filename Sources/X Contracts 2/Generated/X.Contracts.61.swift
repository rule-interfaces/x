public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trends: Trends.Interface, Sendable {
        public protocol Interface {
            var by: XContracts2.Trends.By { get }
            var locations: XContracts2.Trends.Locations { get }
        }
    }
}

extension XContracts2.Trends: HTTP.Interface {}

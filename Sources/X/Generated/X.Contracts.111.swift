public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trends: Trends.Interface, Sendable {
        public protocol Interface {
            var by: X.API.Trends.By { get }
            var locations: X.API.Trends.Locations { get }
        }
    }
}

extension X.API.Trends: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts2.Trends {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct By: By.Interface, Sendable {
        public protocol Interface {
            var woeid: XContracts2.Trends.By.Woeid { get }
        }
    }
}

extension XContracts2.Trends.By: HTTP.Interface {}

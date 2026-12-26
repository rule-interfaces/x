public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts1.Calls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calendar: Calendar.Interface, Sendable {
        public protocol Interface {
            var link: XContracts1.Calls.Calendar.Link { get }
            var links: XContracts1.Calls.Calendar.Links { get }
        }
    }
}

extension XContracts1.Calls.Calendar: HTTP.Interface {}

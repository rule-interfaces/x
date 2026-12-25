public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Calls {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calendar: Calendar.Interface, Sendable {
        public protocol Interface {
            var link: X.API.Calls.Calendar.Link { get }
            var links: X.API.Calls.Calendar.Links { get }
        }
    }
}

extension X.API.Calls.Calendar: HTTP.Interface {}

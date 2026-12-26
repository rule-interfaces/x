public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts3.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timelines: Timelines.Interface, Sendable {
        public protocol Interface {
            var reverseChronological: XContracts3.Users.Timelines.ReverseChronological { get }
        }
    }
}

extension XContracts3.Users.Timelines: HTTP.Interface {}

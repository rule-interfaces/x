public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timelines: Timelines.Interface, Sendable {
        public protocol Interface {
            var reverseChronological: X.API.Users.Timelines.ReverseChronological { get }
        }
    }
}

extension X.API.Users.Timelines: HTTP.Interface {}

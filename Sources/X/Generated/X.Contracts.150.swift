public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Users {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compliance: Compliance.Interface, Sendable {
        public protocol Interface {
            var stream: X.API.Users.Compliance.Stream { get }
        }
    }
}

extension X.API.Users.Compliance: HTTP.Interface {}

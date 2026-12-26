public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts3.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compliance: Compliance.Interface, Sendable {
        public protocol Interface {
            var stream: XContracts3.Users.Compliance.Stream { get }
        }
    }
}

extension XContracts3.Users.Compliance: HTTP.Interface {}

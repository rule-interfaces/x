public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts3.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dm: Dm.Interface, Sendable {
        public protocol Interface {
            var block: XContracts3.Users.Dm.Block { get }
            var unblock: XContracts3.Users.Dm.Unblock { get }
        }
    }
}

extension XContracts3.Users.Dm: HTTP.Interface {}

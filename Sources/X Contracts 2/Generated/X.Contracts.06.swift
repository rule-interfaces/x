public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compliance: Compliance.Interface, Sendable {
        public protocol Interface {
            var jobs: XContracts2.Compliance.Jobs { get }
        }
    }
}

extension XContracts2.Compliance: HTTP.Interface {}

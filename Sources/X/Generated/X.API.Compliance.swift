public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compliance: Compliance.Interface, Sendable {
        public protocol Interface {
            var jobs: X.API.Compliance.Jobs { get }
        }
    }
}

extension X.API.Compliance: HTTP.Interface {}

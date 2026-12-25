public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Trends {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct By: By.Interface, Sendable {
        public protocol Interface {
            var woeid: X.API.Trends.By.Woeid { get }
        }
    }
}

extension X.API.Trends.By: HTTP.Interface {}

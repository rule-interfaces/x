public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Notes {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quota: Quota.Interface, Sendable {
        public protocol Interface {
            func get() async throws(X.Failure) -> X.GetCommunityNotesQuotaResponse
        }
    }
}

extension X.API.Notes.Quota: HTTP.Interface {}

extension X.API.Notes.Quota.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/notes/quota"
    }
}

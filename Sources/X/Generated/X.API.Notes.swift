public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notes: Notes.Interface, Sendable {
        public protocol Interface {
            var evaluate: X.API.Notes.Evaluate { get }
            var quota: X.API.Notes.Quota { get }
            var search: X.API.Notes.Search { get }
            func create(_ request: X.API.Notes.Request.Create) async throws(X.Failure) -> X.CreateCommunityNotesResponse
            func delete(id: String) async throws(X.Failure) -> X.DeleteCommunityNotesResponse
        }
    }
}

extension X.API.Notes: HTTP.Interface {}

extension X.API.Notes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/notes"
        HTTP.Body.json(X.API.Notes.Request.Create.self)
    }
}

extension X.API.Notes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/notes"
        \.id
    }
}

extension X.API.Notes {
    public enum Request {}
}

extension X.API.Notes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var info: X.CreateCommunityNotesInfo
        public var postId: String
        public var testMode: Bool

        public init(info: X.CreateCommunityNotesInfo, postId: String, testMode: Bool) {
            self.info = info
            self.postId = postId
            self.testMode = testMode
        }
    }
}

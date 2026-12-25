public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Notes {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluate: Evaluate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: X.API.Notes.Evaluate.Request.Create) async throws(X.Failure) -> X.EvaluateCommunityNotesResponse
        }
    }
}

extension X.API.Notes.Evaluate: HTTP.Interface {}

extension X.API.Notes.Evaluate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/notes/evaluate"
        HTTP.Body.json(X.API.Notes.Evaluate.Request.Create.self)
    }
}

extension X.API.Notes.Evaluate {
    public enum Request {}
}

extension X.API.Notes.Evaluate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var noteText: String
        public var postId: String

        public init(noteText: String, postId: String) {
            self.noteText = noteText
            self.postId = postId
        }
    }
}

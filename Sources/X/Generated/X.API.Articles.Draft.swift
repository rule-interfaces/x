public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Articles {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Draft: Draft.Interface, Sendable {
        public protocol Interface {
            func create(_ request: X.API.Articles.Draft.Request.Create) async throws(X.Failure) -> X.ArticleCreateDraftResponse
        }
    }
}

extension X.API.Articles.Draft: HTTP.Interface {}

extension X.API.Articles.Draft.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/articles/draft"
        HTTP.Body.json(X.API.Articles.Draft.Request.Create.self)
    }
}

extension X.API.Articles.Draft {
    public enum Request {}
}

extension X.API.Articles.Draft.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var contentState: X.ArticleCreateDraftContentState
        public var title: String
        public var coverMedia: X.ArticleCreateDraftCoverMedia?

        public init(contentState: X.ArticleCreateDraftContentState, title: String, coverMedia: X.ArticleCreateDraftCoverMedia? = nil) {
            self.contentState = contentState
            self.title = title
            self.coverMedia = coverMedia
        }
    }
}

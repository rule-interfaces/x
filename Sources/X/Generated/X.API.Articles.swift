public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Articles: Articles.Interface, Sendable {
        public protocol Interface {
            var draft: X.API.Articles.Draft { get }
            func publish(articleId: String) async throws(X.Failure) -> X.ArticlePublishResponse
        }
    }
}

extension X.API.Articles: HTTP.Interface {}

extension X.API.Articles.Publish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/articles"
        \.articleId
        "publish"
    }
}

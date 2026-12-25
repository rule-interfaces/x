public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Media.Library {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            func get(_ query: X.API.Media.Library.Categories.Request.GetQuery) async throws(X.Failure) -> X.GetMediaLibraryCategoriesResponse
        }
    }
}

extension X.API.Media.Library.Categories: HTTP.Interface {}

extension X.API.Media.Library.Categories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media/library/categories"
        HTTP.Query.form(X.API.Media.Library.Categories.Request.GetQuery.self)
    }
}

extension X.API.Media.Library.Categories {
    public enum Request {}
}

extension X.API.Media.Library.Categories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var lang: String?

        public init(lang: String? = nil) {
            self.lang = lang
        }
    }
}

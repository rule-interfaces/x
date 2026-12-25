import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Media {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Library: Library.Interface, Sendable {
        public protocol Interface {
            var categories: X.API.Media.Library.Categories { get }
            func create(_ request: X.API.Media.Library.Request.Create) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Media.Library.Reply.CreateHeaders, X.AddMediaToLibraryResponse>
            func replace(
                mediaKey: String,
                _ request: X.API.Media.Library.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Media.Library.Reply.ReplaceHeaders, X.UpdateMediaInLibraryResponse>
            func delete(mediaKey: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Media.Library.Reply.DeleteHeaders, X.RemoveMediaFromLibraryResponse>
        }
    }
}

extension X.API.Media.Library: HTTP.Interface {}

extension X.API.Media.Library.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/library"
        HTTP.Body.json(X.API.Media.Library.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Media.Library.Reply.CreateHeaders>, HTTP.Reply.JSON<X.AddMediaToLibraryResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Media.Library.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.AddMediaToLibraryResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Media.Library.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/media/library"
        \.mediaKey
        HTTP.Body.json(X.API.Media.Library.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Media.Library.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateMediaInLibraryResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Media.Library.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateMediaInLibraryResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Media.Library.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/media/library"
        \.mediaKey
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Media.Library.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.RemoveMediaFromLibraryResponse.Codec>>, X.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Media.Library.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.RemoveMediaFromLibraryResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Media.Library {
    public enum Request {}
}

extension X.API.Media.Library.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var mediaKey: String
        public var description: String?
        public var label: String?
        public var monetization: X.AddMediaToLibraryMonetization?
        public var name: String?
        public var title: String?

        public init(mediaKey: String, description: String? = nil, label: String? = nil, monetization: X.AddMediaToLibraryMonetization? = nil, name: String? = nil, title: String? = nil) {
            self.mediaKey = mediaKey
            self.description = description
            self.label = label
            self.monetization = monetization
            self.name = name
            self.title = title
        }
    }
}

extension X.API.Media.Library.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var label: String?
        public var monetization: X.UpdateMediaInLibraryMonetization?
        public var name: String?
        public var title: String?

        public init(description: String? = nil, label: String? = nil, monetization: X.UpdateMediaInLibraryMonetization? = nil, name: String? = nil, title: String? = nil) {
            self.description = description
            self.label = label
            self.monetization = monetization
            self.name = name
            self.title = title
        }
    }
}

extension X.API.Media.Library {
    public enum Reply {}
}

extension X.API.Media.Library.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.xRequestId = xRequestId
            }
        }
    }
}

extension X.API.Media.Library.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.xRequestId = xRequestId
            }
        }
    }
}

extension X.API.Media.Library.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("api-version")
            public var apiVersion: String?
            @Named("x-request-id")
            public var xRequestId: String?

            public init(apiVersion: String? = nil, xRequestId: String? = nil) {
                self.apiVersion = apiVersion
                self.xRequestId = xRequestId
            }
        }
    }
}

public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Media {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Library: Library.Interface, Sendable {
        public protocol Interface {
            var categories: X.API.Media.Library.Categories { get }
            func create(_ request: X.API.Media.Library.Request.Create) async throws(X.Failure) -> X.AddMediaToLibraryResponse
            func replace(mediaKey: String, _ request: X.API.Media.Library.Request.Replace) async throws(X.Failure) -> X.UpdateMediaInLibraryResponse
            func delete(mediaKey: String) async throws(X.Failure) -> X.RemoveMediaFromLibraryResponse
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
}

extension X.API.Media.Library.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/media/library"
        \.mediaKey
        HTTP.Body.json(X.API.Media.Library.Request.Replace.self)
    }
}

extension X.API.Media.Library.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/media/library"
        \.mediaKey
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

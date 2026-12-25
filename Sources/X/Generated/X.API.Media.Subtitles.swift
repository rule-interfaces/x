public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Media {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subtitles: Subtitles.Interface, Sendable {
        public protocol Interface {
            func create(_ request: X.API.Media.Subtitles.Request.Create) async throws(X.Failure) -> X.CreateMediaSubtitlesResponse
            func delete(_ request: X.API.Media.Subtitles.Request.Delete) async throws(X.Failure) -> X.DeleteMediaSubtitlesResponse
        }
    }
}

extension X.API.Media.Subtitles: HTTP.Interface {}

extension X.API.Media.Subtitles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/subtitles"
        HTTP.Body.json(X.API.Media.Subtitles.Request.Create.self)
    }
}

extension X.API.Media.Subtitles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/media/subtitles"
        HTTP.Body.json(X.API.Media.Subtitles.Request.Delete.self)
    }
}

extension X.API.Media.Subtitles {
    public enum Request {}
}

extension X.API.Media.Subtitles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var mediaCategory: X.API.Media.Subtitles.Request.Create.MediaCategory
        public var subtitles: X.CreateMediaSubtitlesSubtitles

        public init(id: String, mediaCategory: X.API.Media.Subtitles.Request.Create.MediaCategory, subtitles: X.CreateMediaSubtitlesSubtitles) {
            self.id = id
            self.mediaCategory = mediaCategory
            self.subtitles = subtitles
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var languageCode: String
        public var mediaCategory: String

        public init(id: String, languageCode: String, mediaCategory: String) {
            self.id = id
            self.languageCode = languageCode
            self.mediaCategory = mediaCategory
        }
    }
}

extension X.API.Media.Subtitles.Request.Create {
    public enum MediaCategory: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case amplifyVideo
        case tweetVideo
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "AmplifyVideo": .amplifyVideo
                case "TweetVideo": .tweetVideo
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .amplifyVideo: "AmplifyVideo"
            case .tweetVideo: "TweetVideo"
            case .other(let value): value
            }
        }
    }
}

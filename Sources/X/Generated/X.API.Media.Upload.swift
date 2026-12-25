public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Media {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            var initialize: X.API.Media.Upload.Initialize { get }
            func get(_ query: X.API.Media.Upload.Request.GetQuery) async throws(X.Failure) -> X.GetMediaUploadStatusResponse
            func create(_ request: X.API.Media.Upload.Request.Create) async throws(X.Failure) -> X.MediaUploadResponse
            func append(id: String, _ request: X.API.Media.Upload.Request.Append) async throws(X.Failure) -> X.AppendMediaUploadResponse
            func finalize(id: String) async throws(X.Failure) -> X.FinalizeMediaUploadResponse
        }
    }
}

extension X.API.Media.Upload: HTTP.Interface {}

extension X.API.Media.Upload.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/media/upload"
        HTTP.Query.form(X.API.Media.Upload.Request.GetQuery.self)
    }
}

extension X.API.Media.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/upload"
        HTTP.Body.json(X.API.Media.Upload.Request.Create.self)
    }
}

extension X.API.Media.Upload.Append: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/upload"
        \.id
        "append"
        HTTP.Body.json(X.API.Media.Upload.Request.Append.self)
    }
}

extension X.API.Media.Upload.Finalize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/upload"
        \.id
        "finalize"
    }
}

extension X.API.Media.Upload {
    public enum Request {}
}

extension X.API.Media.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var mediaId: String
        public var command: String?

        public init(mediaId: String, command: String? = nil) {
            self.mediaId = mediaId
            self.command = command
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var media: X.API.Media.Upload.Request.Create.Media
        public var mediaCategory: X.API.Media.Upload.Request.Create.MediaCategory
        public var additionalOwners: String?

        public init(media: X.API.Media.Upload.Request.Create.Media, mediaCategory: X.API.Media.Upload.Request.Create.MediaCategory, additionalOwners: String? = nil) {
            self.media = media
            self.mediaCategory = mediaCategory
            self.additionalOwners = additionalOwners
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Append: Hashable, Sendable, JSON.Coded {
        public var media: X.API.Media.Upload.Request.Append.Media
        public var segmentIndex: Int64

        public init(media: X.API.Media.Upload.Request.Append.Media, segmentIndex: Int64) {
            self.media = media
            self.segmentIndex = segmentIndex
        }
    }
}

extension X.API.Media.Upload.Request.Create {
    public enum Media: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textValue(String)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString { return .textValue(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .textValue(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension X.API.Media.Upload.Request.Create {
    public enum MediaCategory: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case tweetImage
        case tweetVideo
        case tweetGif
        case dmImage
        case dmVideo
        case dmGif
        case subtitles
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "tweet_image": .tweetImage
                case "tweet_video": .tweetVideo
                case "tweet_gif": .tweetGif
                case "dm_image": .dmImage
                case "dm_video": .dmVideo
                case "dm_gif": .dmGif
                case "subtitles": .subtitles
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .tweetImage: "tweet_image"
            case .tweetVideo: "tweet_video"
            case .tweetGif: "tweet_gif"
            case .dmImage: "dm_image"
            case .dmVideo: "dm_video"
            case .dmGif: "dm_gif"
            case .subtitles: "subtitles"
            case .other(let value): value
            }
        }
    }
}

extension X.API.Media.Upload.Request.Append {
    public enum Media: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textValue(String)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString { return .textValue(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .textValue(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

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
public import X_Types
public import X_Types_1

extension XContracts2.Media.Upload {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Initialize: Initialize.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: XContracts2.Media.Upload.Initialize.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Upload.Initialize.Reply.CreateHeaders, X.InitializeMediaUploadResponse>
        }
    }
}

extension XContracts2.Media.Upload.Initialize: HTTP.Interface {}

extension XContracts2.Media.Upload.Initialize.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/upload/initialize"
        HTTP.Body.json(XContracts2.Media.Upload.Initialize.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.Media.Upload.Initialize.Reply.CreateHeaders>, HTTP.Reply.JSON<X.InitializeMediaUploadResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.Media.Upload.Initialize.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.InitializeMediaUploadResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.Media.Upload.Initialize {
    public enum Request {}
}

extension XContracts2.Media.Upload.Initialize.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var additionalOwners: [String]?
        public var mediaCategory: XContracts2.Media.Upload.Initialize.Request.Create.MediaCategory?
        public var mediaType: XContracts2.Media.Upload.Initialize.Request.Create.MediaType?
        public var shared: Bool?
        public var totalBytes: Int64?

        public init(
            additionalOwners: [String]? = nil,
            mediaCategory: XContracts2.Media.Upload.Initialize.Request.Create.MediaCategory? = nil,
            mediaType: XContracts2.Media.Upload.Initialize.Request.Create.MediaType? = nil,
            shared: Bool? = nil,
            totalBytes: Int64? = nil
        ) {
            self.additionalOwners = additionalOwners
            self.mediaCategory = mediaCategory
            self.mediaType = mediaType
            self.shared = shared
            self.totalBytes = totalBytes
        }
    }
}

extension XContracts2.Media.Upload.Initialize {
    public enum Reply {}
}

extension XContracts2.Media.Upload.Initialize.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.Media.Upload.Initialize.Request.Create.MediaCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amplify_video": .amplifyVideo
            case "tweet_gif": .tweetGif
            case "tweet_image": .tweetImage
            case "tweet_video": .tweetVideo
            case "dm_gif": .dmGif
            case "dm_image": .dmImage
            case "dm_video": .dmVideo
            case "subtitles": .subtitles
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amplifyVideo: "amplify_video"
        case .tweetGif: "tweet_gif"
        case .tweetImage: "tweet_image"
        case .tweetVideo: "tweet_video"
        case .dmGif: "dm_gif"
        case .dmImage: "dm_image"
        case .dmVideo: "dm_video"
        case .subtitles: "subtitles"
        case .other(let value): value
        }
    }
}

extension XContracts2.Media.Upload.Initialize.Request.Create.MediaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "video/mp4": .videoMp4
            case "video/webm": .videoWebm
            case "video/mp2t": .videoMp2t
            case "video/quicktime": .videoQuicktime
            case "text/srt": .textSrt
            case "text/vtt": .textVtt
            case "image/jpeg": .imageJpeg
            case "image/gif": .imageGif
            case "image/bmp": .imageBmp
            case "image/png": .imagePng
            case "image/webp": .imageWebp
            case "image/pjpeg": .imagePjpeg
            case "image/tiff": .imageTiff
            case "model/gltf-binary": .modelGltfBinary
            case "model/vnd.usdz+zip": .modelVndUsdzZip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .videoMp4: "video/mp4"
        case .videoWebm: "video/webm"
        case .videoMp2t: "video/mp2t"
        case .videoQuicktime: "video/quicktime"
        case .textSrt: "text/srt"
        case .textVtt: "text/vtt"
        case .imageJpeg: "image/jpeg"
        case .imageGif: "image/gif"
        case .imageBmp: "image/bmp"
        case .imagePng: "image/png"
        case .imageWebp: "image/webp"
        case .imagePjpeg: "image/pjpeg"
        case .imageTiff: "image/tiff"
        case .modelGltfBinary: "model/gltf-binary"
        case .modelVndUsdzZip: "model/vnd.usdz+zip"
        case .other(let value): value
        }
    }
}

extension XContracts2.Media.Upload.Initialize.Request.Create {
    public enum MediaCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amplifyVideo
        case tweetGif
        case tweetImage
        case tweetVideo
        case dmGif
        case dmImage
        case dmVideo
        case subtitles
        case other(String)
    }
}

extension XContracts2.Media.Upload.Initialize.Request.Create {
    public enum MediaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case videoMp4
        case videoWebm
        case videoMp2t
        case videoQuicktime
        case textSrt
        case textVtt
        case imageJpeg
        case imageGif
        case imageBmp
        case imagePng
        case imageWebp
        case imagePjpeg
        case imageTiff
        case modelGltfBinary
        case modelVndUsdzZip
        case other(String)
    }
}

extension XContracts2.Media.Upload.Initialize.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.Media.Upload.Initialize.Reply.CreateHeaders {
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

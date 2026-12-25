public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinCallGuest: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var avatarUrl: String?

        public init(displayName: String, avatarUrl: String? = nil) {
            self.displayName = displayName
            self.avatarUrl = avatarUrl
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinCallMedia: Hashable, Sendable, JSON.Coded {
        public var audio: X.JoinCallMediaAudio?
        public var cameraDownlink: X.JoinCallMediaCameraDownlink?
        public var screenShare: X.JoinCallMediaScreenShare?
        public var type: String?
        public var video: X.JoinCallMediaVideo?

        public init(
            audio: X.JoinCallMediaAudio? = nil,
            cameraDownlink: X.JoinCallMediaCameraDownlink? = nil,
            screenShare: X.JoinCallMediaScreenShare? = nil,
            type: String? = nil,
            video: X.JoinCallMediaVideo? = nil
        ) {
            self.audio = audio
            self.cameraDownlink = cameraDownlink
            self.screenShare = screenShare
            self.type = type
            self.video = video
        }
    }
}

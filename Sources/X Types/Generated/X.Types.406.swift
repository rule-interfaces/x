public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUserSourceResponseDataSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var creationOrigin: X.CreateUserSourceResponseDataSourceCreationOrigin?
        public var creationTime: Int64?
        public var is360: Bool?
        public var isStreamActive: Bool?
        public var name: String?
        public var ownerId: Int64?
        public var rtmpRegion: String?
        public var rtmpStreamKey: String?
        public var rtmpUrl: String?
        public var rtmpsUrl: String?
        public var videoService: X.CreateUserSourceResponseDataSourceVideoService?

        public init(
            id: String,
            creationOrigin: X.CreateUserSourceResponseDataSourceCreationOrigin? = nil,
            creationTime: Int64? = nil,
            is360: Bool? = nil,
            isStreamActive: Bool? = nil,
            name: String? = nil,
            ownerId: Int64? = nil,
            rtmpRegion: String? = nil,
            rtmpStreamKey: String? = nil,
            rtmpUrl: String? = nil,
            rtmpsUrl: String? = nil,
            videoService: X.CreateUserSourceResponseDataSourceVideoService? = nil
        ) {
            self.id = id
            self.creationOrigin = creationOrigin
            self.creationTime = creationTime
            self.is360 = is360
            self.isStreamActive = isStreamActive
            self.name = name
            self.ownerId = ownerId
            self.rtmpRegion = rtmpRegion
            self.rtmpStreamKey = rtmpStreamKey
            self.rtmpUrl = rtmpUrl
            self.rtmpsUrl = rtmpsUrl
            self.videoService = videoService
        }
    }
}

public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSourceResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var streamKey: String
        public var createdAtMs: String?
        public var isStreamActive: Bool?
        public var name: String?
        public var region: String?
        public var rtmpUrl: String?
        public var rtmpsUrl: String?

        public init(
            id: String,
            streamKey: String,
            createdAtMs: String? = nil,
            isStreamActive: Bool? = nil,
            name: String? = nil,
            region: String? = nil,
            rtmpUrl: String? = nil,
            rtmpsUrl: String? = nil
        ) {
            self.id = id
            self.streamKey = streamKey
            self.createdAtMs = createdAtMs
            self.isStreamActive = isStreamActive
            self.name = name
            self.region = region
            self.rtmpUrl = rtmpUrl
            self.rtmpsUrl = rtmpsUrl
        }
    }
}

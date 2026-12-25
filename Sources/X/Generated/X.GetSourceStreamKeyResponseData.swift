public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSourceStreamKeyResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var streamKey: String

        public init(id: String, streamKey: String) {
            self.id = id
            self.streamKey = streamKey
        }
    }
}

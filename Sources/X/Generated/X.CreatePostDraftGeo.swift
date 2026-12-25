public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostDraftGeo: Hashable, Sendable, JSON.Coded {
        public var placeId: String

        public init(placeId: String) {
            self.placeId = placeId
        }
    }
}

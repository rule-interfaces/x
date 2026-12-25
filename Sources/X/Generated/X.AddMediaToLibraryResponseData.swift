public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddMediaToLibraryResponseData: Hashable, Sendable, JSON.Coded {
        public var mediaKey: String

        public init(mediaKey: String) {
            self.mediaKey = mediaKey
        }
    }
}

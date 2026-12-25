public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddPostToAmplifyProgramsResponseData: Hashable, Sendable, JSON.Coded {
        public var added: Bool

        public init(added: Bool) {
            self.added = added
        }
    }
}

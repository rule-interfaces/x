public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostEditControls: Hashable, Sendable, JSON.Coded {
        public var editableUntil: String?
        public var editsRemaining: Int64?
        public var isEditEligible: Bool?

        public init(editableUntil: String? = nil, editsRemaining: Int64? = nil, isEditEligible: Bool? = nil) {
            self.editableUntil = editableUntil
            self.editsRemaining = editsRemaining
            self.isEditEligible = isEditEligible
        }
    }
}

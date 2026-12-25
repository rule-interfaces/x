public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Topic: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var name: String?

        public init(description: String? = nil, id: String? = nil, name: String? = nil) {
            self.description = description
            self.id = id
            self.name = name
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileUpdateActivityResponsePayload: Hashable, Sendable, JSON.Coded {
        public var after: String?
        public var before: String?

        public init(after: String? = nil, before: String? = nil) {
            self.after = after
            self.before = before
        }
    }
}

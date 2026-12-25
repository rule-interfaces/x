public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinCallMediaCameraDownlink: Hashable, Sendable, JSON.Coded {
        public var encoding: String?

        public init(encoding: String? = nil) {
            self.encoding = encoding
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinCallMediaScreenShare: Hashable, Sendable, JSON.Coded {
        public var encoding: String?

        public init(encoding: String? = nil) {
            self.encoding = encoding
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinCallMediaVideo: Hashable, Sendable, JSON.Coded {
        public var encoding: String?

        public init(encoding: String? = nil) {
            self.encoding = encoding
        }
    }
}

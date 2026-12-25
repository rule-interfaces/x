public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BroadcastCohost: Hashable, Sendable, JSON.Coded {
        public var onAir: Bool?
        public var state: String?
        public var userId: String?

        public init(onAir: Bool? = nil, state: String? = nil, userId: String? = nil) {
            self.onAir = onAir
            self.state = state
            self.userId = userId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InviteBroadcastCohostResponseData: Hashable, Sendable, JSON.Coded {
        public var invited: Bool

        public init(invited: Bool) {
            self.invited = invited
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBroadcastCohostResponseData: Hashable, Sendable, JSON.Coded {
        public var onAir: Bool

        public init(onAir: Bool) {
            self.onAir = onAir
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveBroadcastCohostResponseData: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}

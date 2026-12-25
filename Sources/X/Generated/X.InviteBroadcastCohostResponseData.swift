public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InviteBroadcastCohostResponseData: Hashable, Sendable, JSON.Coded {
        public var invited: Bool

        public init(invited: Bool) {
            self.invited = invited
        }
    }
}

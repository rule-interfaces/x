public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlikeComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var favorite: X.UnlikeComplianceSchema.Favorite

        public init(eventAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, favorite: X.UnlikeComplianceSchema.Favorite) {
            self.eventAt = eventAt
            self.favorite = favorite
        }
    }
}

extension X.UnlikeComplianceSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Favorite: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var userId: String

        public init(id: String, userId: String) {
            self.id = id
            self.userId = userId
        }
    }
}

public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlinkCallCalendarResponseData: Hashable, Sendable, JSON.Coded {
        public var unlinked: Bool

        public init(unlinked: Bool) {
            self.unlinked = unlinked
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCallCalendarsResponseData: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var source: String
        public var status: String
        public var accountEmail: String?
        public var excludeFromBusy: Bool?
        public var linkId: String?
        public var linkedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var readOnly: Bool?
        public var writeTarget: Bool?

        public init(
            provider: String,
            source: String,
            status: String,
            accountEmail: String? = nil,
            excludeFromBusy: Bool? = nil,
            linkId: String? = nil,
            linkedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            readOnly: Bool? = nil,
            writeTarget: Bool? = nil
        ) {
            self.provider = provider
            self.source = source
            self.status = status
            self.accountEmail = accountEmail
            self.excludeFromBusy = excludeFromBusy
            self.linkId = linkId
            self.linkedAt = linkedAt
            self.readOnly = readOnly
            self.writeTarget = writeTarget
        }
    }
}

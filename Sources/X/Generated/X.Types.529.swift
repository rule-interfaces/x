public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostEditComplianceSchema: Hashable, Sendable, JSON.Coded {
        public var tweetEdit: X.PostEditComplianceObjectSchema

        public init(tweetEdit: X.PostEditComplianceObjectSchema) {
            self.tweetEdit = tweetEdit
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostNoticeSchema: Hashable, Sendable, JSON.Coded {
        public var publicTweetNotice: X.PostNotice

        public init(publicTweetNotice: X.PostNotice) {
            self.publicTweetNotice = publicTweetNotice
        }
    }
}

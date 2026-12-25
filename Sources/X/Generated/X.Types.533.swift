public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostsMediaCallToActionsVisitSite: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostsMediaCallToActionsWatchNow: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostsMediaCallToActions: Hashable, Sendable, JSON.Coded {
        public var appInstall: X.CreatePostsMediaCallToActionsAppInstall?
        public var visitSite: X.CreatePostsMediaCallToActionsVisitSite?
        public var watchNow: X.CreatePostsMediaCallToActionsWatchNow?

        public init(appInstall: X.CreatePostsMediaCallToActionsAppInstall? = nil, visitSite: X.CreatePostsMediaCallToActionsVisitSite? = nil, watchNow: X.CreatePostsMediaCallToActionsWatchNow? = nil)
        {
            self.appInstall = appInstall
            self.visitSite = visitSite
            self.watchNow = watchNow
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostsResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var text: String
        public var editHistoryPostIds: [String]?

        public init(id: String, text: String, editHistoryPostIds: [String]? = nil) {
            self.id = id
            self.text = text
            self.editHistoryPostIds = editHistoryPostIds
        }
    }
}

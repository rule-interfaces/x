public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostDraftMediaCallToActions: Hashable, Sendable, JSON.Coded {
        public var appInstall: X.CreatePostDraftMediaCallToActionsAppInstall?
        public var visitSite: X.CreatePostDraftMediaCallToActionsVisitSite?
        public var watchNow: X.CreatePostDraftMediaCallToActionsWatchNow?

        public init(
            appInstall: X.CreatePostDraftMediaCallToActionsAppInstall? = nil,
            visitSite: X.CreatePostDraftMediaCallToActionsVisitSite? = nil,
            watchNow: X.CreatePostDraftMediaCallToActionsWatchNow? = nil
        ) {
            self.appInstall = appInstall
            self.visitSite = visitSite
            self.watchNow = watchNow
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostDraftResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var text: String

        public init(id: String, text: String) {
            self.id = id
            self.text = text
        }
    }
}

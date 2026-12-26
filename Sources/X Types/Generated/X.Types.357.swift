public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostsMediaCallToActions: Hashable, Sendable, JSON.Coded {
        public var appInstall: X.CreatePostsMediaCallToActionsAppInstall?
        public var visitSite: X.CreatePostsMediaCallToActionsVisitSite?
        public var watchNow: X.CreatePostsMediaCallToActionsWatchNow?

        public init(
            appInstall: X.CreatePostsMediaCallToActionsAppInstall? = nil,
            visitSite: X.CreatePostsMediaCallToActionsVisitSite? = nil,
            watchNow: X.CreatePostsMediaCallToActionsWatchNow? = nil
        ) {
            self.appInstall = appInstall
            self.visitSite = visitSite
            self.watchNow = watchNow
        }
    }
}

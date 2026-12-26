public import JSON
public import JSON_Macros
public import X_Types_1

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

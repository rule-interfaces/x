public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePostDraftMediaCallToActionsAppInstall: Hashable, Sendable, JSON.Coded {
        public var appStoreId: String?
        public var ipadAppStoreId: String?
        public var playStoreId: String?

        public init(appStoreId: String? = nil, ipadAppStoreId: String? = nil, playStoreId: String? = nil) {
            self.appStoreId = appStoreId
            self.ipadAppStoreId = ipadAppStoreId
            self.playStoreId = playStoreId
        }
    }
}

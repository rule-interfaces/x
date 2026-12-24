import Product_Macro

extension X.Post {
    @Memberwise
    @frozen public struct Page: Hashable {
        public var user: X.User.ID
        public var start: String?
        public var count: Cardinal?
        public var cursor: X.Cursor?
        public var fields: String? = "attachments"
        public var exclude: String? = "replies,retweets"
    }
}

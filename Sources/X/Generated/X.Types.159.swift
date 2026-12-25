public import JSON
public import JSON_Macros

extension X {
    public enum CreateUsersBookmarkResponse: Hashable, Sendable, JSON.Coded {
        indirect case object(X.CreateUsersBookmarkResponse.Object)
        indirect case objectValue(X.CreateUsersBookmarkResponse.ObjectValue)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject {
                        do throws(JSON.Error) { return .object(try X.CreateUsersBookmarkResponse.Object.coder.parse(json: json)) } catch {}
                    }
                    if json.isObject { return .objectValue(try X.CreateUsersBookmarkResponse.ObjectValue.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try X.CreateUsersBookmarkResponse.Object.coder.json(value)
                    case .objectValue(let value): try X.CreateUsersBookmarkResponse.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension X.CreateUsersBookmarkResponse.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var bookmarked: Bool

        public init(bookmarked: Bool) {
            self.bookmarked = bookmarked
        }
    }
}

extension X.CreateUsersBookmarkResponse.ObjectValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var bookmarked: Bool
        public var tweetId: String

        public init(bookmarked: Bool, tweetId: String) {
            self.bookmarked = bookmarked
            self.tweetId = tweetId
        }
    }
}

extension X.CreateUsersBookmarkResponse.ObjectValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var detail: String?
        public var title: String?
        public var tweetId: String?

        public init(detail: String? = nil, title: String? = nil, tweetId: String? = nil) {
            self.detail = detail
            self.title = title
            self.tweetId = tweetId
        }
    }
}

extension X.CreateUsersBookmarkResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateUsersBookmarkResponse.Object.Data?

        public init(data: X.CreateUsersBookmarkResponse.Object.Data? = nil) {
            self.data = data
        }
    }
}

extension X.CreateUsersBookmarkResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var data: [X.CreateUsersBookmarkResponse.ObjectValue.Data]?
        public var errors: [X.CreateUsersBookmarkResponse.ObjectValue.Errors]?

        public init(data: [X.CreateUsersBookmarkResponse.ObjectValue.Data]? = nil, errors: [X.CreateUsersBookmarkResponse.ObjectValue.Errors]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

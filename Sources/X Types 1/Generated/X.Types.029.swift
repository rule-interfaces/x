public import JSON
public import JSON_Macros

extension X {
    public enum CreateUsersBookmarkResponse: Hashable, Sendable, JSON.Coded {
        indirect case object(X.CreateUsersBookmarkResponse.Object)
        indirect case errors(X.CreateUsersBookmarkResponse.Errors)
        case other(JSON)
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

extension X.CreateUsersBookmarkResponse.Errors {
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

extension X.CreateUsersBookmarkResponse.Errors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorsValue: Hashable, Sendable, JSON.Coded {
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
    public static var coder: X.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .object(try X.CreateUsersBookmarkResponse.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .errors(try X.CreateUsersBookmarkResponse.Errors.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try X.CreateUsersBookmarkResponse.Object.coder.json(value)
                case .errors(let value): try X.CreateUsersBookmarkResponse.Errors.coder.json(value)
                case .other(let value): value
                }
            }
        )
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
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var data: [X.CreateUsersBookmarkResponse.Errors.Data]?
        public var errors: [X.CreateUsersBookmarkResponse.Errors.ErrorsValue]?

        public init(data: [X.CreateUsersBookmarkResponse.Errors.Data]? = nil, errors: [X.CreateUsersBookmarkResponse.Errors.ErrorsValue]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

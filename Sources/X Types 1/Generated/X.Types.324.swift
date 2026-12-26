public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostWithheld: Hashable, Sendable, JSON.Coded {
        public var copyright: Bool
        public var countryCodes: [String]
        public var scope: X.PostWithheld.Scope?

        public init(copyright: Bool, countryCodes: [String], scope: X.PostWithheld.Scope? = nil) {
            self.copyright = copyright
            self.countryCodes = countryCodes
            self.scope = scope
        }
    }
}

extension X.PostWithheld.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "post": .post
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .post: "post"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension X.PostWithheld {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case user
        case other(String)
    }
}

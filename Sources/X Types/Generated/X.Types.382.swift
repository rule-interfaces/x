public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftContentStateEntitiesValue: Hashable, Sendable, JSON.Coded {
        public var data: X.ArticleCreateDraftContentStateEntitiesValueData
        public var mutability: X.ArticleCreateDraftContentStateEntitiesValue.Mutability
        public var type: X.ArticleCreateDraftContentStateEntitiesValue.TypeValue

        public init(
            data: X.ArticleCreateDraftContentStateEntitiesValueData,
            mutability: X.ArticleCreateDraftContentStateEntitiesValue.Mutability,
            type: X.ArticleCreateDraftContentStateEntitiesValue.TypeValue
        ) {
            self.data = data
            self.mutability = mutability
            self.type = type
        }
    }
}

extension X.ArticleCreateDraftContentStateEntitiesValue.Mutability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "immutable": .immutable
            case "mutable": .mutable
            case "segmented": .segmented
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .immutable: "immutable"
        case .mutable: "mutable"
        case .segmented: "segmented"
        case .other(let value): value
        }
    }
}

extension X.ArticleCreateDraftContentStateEntitiesValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "post": .post
            case "link": .link
            case "image": .image
            case "emoji": .emoji
            case "markdown": .markdown
            case "divider": .divider
            case "latex": .latex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .post: "post"
        case .link: "link"
        case .image: "image"
        case .emoji: "emoji"
        case .markdown: "markdown"
        case .divider: "divider"
        case .latex: "latex"
        case .other(let value): value
        }
    }
}

extension X.ArticleCreateDraftContentStateEntitiesValue {
    public enum Mutability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immutable
        case mutable
        case segmented
        case other(String)
    }
}

extension X.ArticleCreateDraftContentStateEntitiesValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case link
        case image
        case emoji
        case markdown
        case divider
        case latex
        case other(String)
    }
}

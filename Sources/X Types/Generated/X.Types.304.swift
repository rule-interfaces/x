public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftContentStateBlocks: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var type: X.ArticleCreateDraftContentStateBlocks.TypeValue
        public var data: X.ArticleCreateDraftContentStateBlocksData?
        public var entityRanges: [X.ArticleCreateDraftContentStateBlocksEntityRanges]?
        public var inlineStyleRanges: [X.ArticleCreateDraftContentStateBlocksInlineStyleRanges]?
        public var key: String?

        public init(
            text: String,
            type: X.ArticleCreateDraftContentStateBlocks.TypeValue,
            data: X.ArticleCreateDraftContentStateBlocksData? = nil,
            entityRanges: [X.ArticleCreateDraftContentStateBlocksEntityRanges]? = nil,
            inlineStyleRanges: [X.ArticleCreateDraftContentStateBlocksInlineStyleRanges]? = nil,
            key: String? = nil
        ) {
            self.text = text
            self.type = type
            self.data = data
            self.entityRanges = entityRanges
            self.inlineStyleRanges = inlineStyleRanges
            self.key = key
        }
    }
}

extension X.ArticleCreateDraftContentStateBlocks.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unstyled": .unstyled
            case "header-one": .headerOne
            case "header-two": .headerTwo
            case "unordered-list-item": .unorderedListItem
            case "ordered-list-item": .orderedListItem
            case "blockquote": .blockquote
            case "atomic": .atomic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unstyled: "unstyled"
        case .headerOne: "header-one"
        case .headerTwo: "header-two"
        case .unorderedListItem: "unordered-list-item"
        case .orderedListItem: "ordered-list-item"
        case .blockquote: "blockquote"
        case .atomic: "atomic"
        case .other(let value): value
        }
    }
}

extension X.ArticleCreateDraftContentStateBlocks {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unstyled
        case headerOne
        case headerTwo
        case unorderedListItem
        case orderedListItem
        case blockquote
        case atomic
        case other(String)
    }
}

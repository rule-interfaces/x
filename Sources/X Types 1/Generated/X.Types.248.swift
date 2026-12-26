public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArticleCreateDraftContentStateBlocksInlineStyleRanges: Hashable, Sendable, JSON.Coded {
        public var length: Int64
        public var offset: Int64
        public var style: X.ArticleCreateDraftContentStateBlocksInlineStyleRanges.Style

        public init(length: Int64, offset: Int64, style: X.ArticleCreateDraftContentStateBlocksInlineStyleRanges.Style) {
            self.length = length
            self.offset = offset
            self.style = style
        }
    }
}

extension X.ArticleCreateDraftContentStateBlocksInlineStyleRanges.Style {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bold": .bold
            case "italic": .italic
            case "strikethrough": .strikethrough
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bold: "bold"
        case .italic: "italic"
        case .strikethrough: "strikethrough"
        case .other(let value): value
        }
    }
}

extension X.ArticleCreateDraftContentStateBlocksInlineStyleRanges {
    public enum Style: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bold
        case italic
        case strikethrough
        case other(String)
    }
}

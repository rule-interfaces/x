public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCommunityNotesInfo: Hashable, Sendable, JSON.Coded {
        public var classification: X.CreateCommunityNotesInfo.Classification
        public var misleadingTags: [X.CreateCommunityNotesInfo.MisleadingTags]
        public var text: String
        public var trustworthySources: Bool
        public var isMediaNote: Bool?

        public init(
            classification: X.CreateCommunityNotesInfo.Classification,
            misleadingTags: [X.CreateCommunityNotesInfo.MisleadingTags],
            text: String,
            trustworthySources: Bool,
            isMediaNote: Bool? = nil
        ) {
            self.classification = classification
            self.misleadingTags = misleadingTags
            self.text = text
            self.trustworthySources = trustworthySources
            self.isMediaNote = isMediaNote
        }
    }
}

extension X.CreateCommunityNotesInfo.Classification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "misinformed_or_potentially_misleading": .misinformedOrPotentiallyMisleading
            case "not_misleading": .notMisleading
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .misinformedOrPotentiallyMisleading: "misinformed_or_potentially_misleading"
        case .notMisleading: "not_misleading"
        case .other(let value): value
        }
    }
}

extension X.CreateCommunityNotesInfo.MisleadingTags {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disputed_claim_as_fact": .disputedClaimAsFact
            case "factual_error": .factualError
            case "manipulated_media": .manipulatedMedia
            case "misinterpreted_satire": .misinterpretedSatire
            case "missing_important_context": .missingImportantContext
            case "other": .other
            case "outdated_information": .outdatedInformation
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disputedClaimAsFact: "disputed_claim_as_fact"
        case .factualError: "factual_error"
        case .manipulatedMedia: "manipulated_media"
        case .misinterpretedSatire: "misinterpreted_satire"
        case .missingImportantContext: "missing_important_context"
        case .other: "other"
        case .outdatedInformation: "outdated_information"
        case .otherValue(let value): value
        }
    }
}

extension X.CreateCommunityNotesInfo {
    public enum Classification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case misinformedOrPotentiallyMisleading
        case notMisleading
        case other(String)
    }
}

extension X.CreateCommunityNotesInfo {
    public enum MisleadingTags: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disputedClaimAsFact
        case factualError
        case manipulatedMedia
        case misinterpretedSatire
        case missingImportantContext
        case other
        case outdatedInformation
        case otherValue(String)
    }
}

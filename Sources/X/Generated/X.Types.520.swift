public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoteScoringStatus: Hashable, Sendable, JSON.Coded {
        public var hasAccess: Bool?
        public var ratingCountsPerModel: [X.NoteScoringStatus.RatingCountsPerModel]?

        public init(hasAccess: Bool? = nil, ratingCountsPerModel: [X.NoteScoringStatus.RatingCountsPerModel]? = nil) {
            self.hasAccess = hasAccess
            self.ratingCountsPerModel = ratingCountsPerModel
        }
    }
}

extension X.NoteScoringStatus.RatingCountsPerModel.Value.NegativeFactorBucketCounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HelpfulTagCounts: Hashable, Sendable, JSON.Coded {
        public var tagCount: Int64?
        public var tagName: String?

        public init(tagCount: Int64? = nil, tagName: String? = nil) {
            self.tagCount = tagCount
            self.tagName = tagName
        }
    }
}

extension X.NoteScoringStatus.RatingCountsPerModel.Value.NegativeFactorBucketCounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotHelpfulTagCounts: Hashable, Sendable, JSON.Coded {
        public var tagCount: Int64?
        public var tagName: String?

        public init(tagCount: Int64? = nil, tagName: String? = nil) {
            self.tagCount = tagCount
            self.tagName = tagName
        }
    }
}

extension X.NoteScoringStatus.RatingCountsPerModel.Value.NeutralFactorBucketCounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HelpfulTagCounts: Hashable, Sendable, JSON.Coded {
        public var tagCount: Int64?
        public var tagName: String?

        public init(tagCount: Int64? = nil, tagName: String? = nil) {
            self.tagCount = tagCount
            self.tagName = tagName
        }
    }
}

extension X.NoteScoringStatus.RatingCountsPerModel.Value.NeutralFactorBucketCounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotHelpfulTagCounts: Hashable, Sendable, JSON.Coded {
        public var tagCount: Int64?
        public var tagName: String?

        public init(tagCount: Int64? = nil, tagName: String? = nil) {
            self.tagCount = tagCount
            self.tagName = tagName
        }
    }
}

extension X.NoteScoringStatus.RatingCountsPerModel.Value.PositiveFactorBucketCounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HelpfulTagCounts: Hashable, Sendable, JSON.Coded {
        public var tagCount: Int64?
        public var tagName: String?

        public init(tagCount: Int64? = nil, tagName: String? = nil) {
            self.tagCount = tagCount
            self.tagName = tagName
        }
    }
}

extension X.NoteScoringStatus.RatingCountsPerModel.Value.PositiveFactorBucketCounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotHelpfulTagCounts: Hashable, Sendable, JSON.Coded {
        public var tagCount: Int64?
        public var tagName: String?

        public init(tagCount: Int64? = nil, tagName: String? = nil) {
            self.tagCount = tagCount
            self.tagName = tagName
        }
    }
}

extension X.NoteScoringStatus.RatingCountsPerModel.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NegativeFactorBucketCounts: Hashable, Sendable, JSON.Coded {
        public var helpfulCount: Int64?
        public var helpfulTagCounts: [X.NoteScoringStatus.RatingCountsPerModel.Value.NegativeFactorBucketCounts.HelpfulTagCounts]?
        public var notHelpfulCount: Int64?
        public var notHelpfulTagCounts: [X.NoteScoringStatus.RatingCountsPerModel.Value.NegativeFactorBucketCounts.NotHelpfulTagCounts]?
        public var somewhatHelpfulCount: Int64?

        public init(
            helpfulCount: Int64? = nil,
            helpfulTagCounts: [X.NoteScoringStatus.RatingCountsPerModel.Value.NegativeFactorBucketCounts.HelpfulTagCounts]? = nil,
            notHelpfulCount: Int64? = nil,
            notHelpfulTagCounts: [X.NoteScoringStatus.RatingCountsPerModel.Value.NegativeFactorBucketCounts.NotHelpfulTagCounts]? = nil,
            somewhatHelpfulCount: Int64? = nil
        ) {
            self.helpfulCount = helpfulCount
            self.helpfulTagCounts = helpfulTagCounts
            self.notHelpfulCount = notHelpfulCount
            self.notHelpfulTagCounts = notHelpfulTagCounts
            self.somewhatHelpfulCount = somewhatHelpfulCount
        }
    }
}

extension X.NoteScoringStatus.RatingCountsPerModel.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NeutralFactorBucketCounts: Hashable, Sendable, JSON.Coded {
        public var helpfulCount: Int64?
        public var helpfulTagCounts: [X.NoteScoringStatus.RatingCountsPerModel.Value.NeutralFactorBucketCounts.HelpfulTagCounts]?
        public var notHelpfulCount: Int64?
        public var notHelpfulTagCounts: [X.NoteScoringStatus.RatingCountsPerModel.Value.NeutralFactorBucketCounts.NotHelpfulTagCounts]?
        public var somewhatHelpfulCount: Int64?

        public init(
            helpfulCount: Int64? = nil,
            helpfulTagCounts: [X.NoteScoringStatus.RatingCountsPerModel.Value.NeutralFactorBucketCounts.HelpfulTagCounts]? = nil,
            notHelpfulCount: Int64? = nil,
            notHelpfulTagCounts: [X.NoteScoringStatus.RatingCountsPerModel.Value.NeutralFactorBucketCounts.NotHelpfulTagCounts]? = nil,
            somewhatHelpfulCount: Int64? = nil
        ) {
            self.helpfulCount = helpfulCount
            self.helpfulTagCounts = helpfulTagCounts
            self.notHelpfulCount = notHelpfulCount
            self.notHelpfulTagCounts = notHelpfulTagCounts
            self.somewhatHelpfulCount = somewhatHelpfulCount
        }
    }
}

extension X.NoteScoringStatus.RatingCountsPerModel.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PositiveFactorBucketCounts: Hashable, Sendable, JSON.Coded {
        public var helpfulCount: Int64?
        public var helpfulTagCounts: [X.NoteScoringStatus.RatingCountsPerModel.Value.PositiveFactorBucketCounts.HelpfulTagCounts]?
        public var notHelpfulCount: Int64?
        public var notHelpfulTagCounts: [X.NoteScoringStatus.RatingCountsPerModel.Value.PositiveFactorBucketCounts.NotHelpfulTagCounts]?
        public var somewhatHelpfulCount: Int64?

        public init(
            helpfulCount: Int64? = nil,
            helpfulTagCounts: [X.NoteScoringStatus.RatingCountsPerModel.Value.PositiveFactorBucketCounts.HelpfulTagCounts]? = nil,
            notHelpfulCount: Int64? = nil,
            notHelpfulTagCounts: [X.NoteScoringStatus.RatingCountsPerModel.Value.PositiveFactorBucketCounts.NotHelpfulTagCounts]? = nil,
            somewhatHelpfulCount: Int64? = nil
        ) {
            self.helpfulCount = helpfulCount
            self.helpfulTagCounts = helpfulTagCounts
            self.notHelpfulCount = notHelpfulCount
            self.notHelpfulTagCounts = notHelpfulTagCounts
            self.somewhatHelpfulCount = somewhatHelpfulCount
        }
    }
}

extension X.NoteScoringStatus.RatingCountsPerModel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var negativeFactorBucketCounts: X.NoteScoringStatus.RatingCountsPerModel.Value.NegativeFactorBucketCounts?
        public var neutralFactorBucketCounts: X.NoteScoringStatus.RatingCountsPerModel.Value.NeutralFactorBucketCounts?
        public var positiveFactorBucketCounts: X.NoteScoringStatus.RatingCountsPerModel.Value.PositiveFactorBucketCounts?

        public init(
            negativeFactorBucketCounts: X.NoteScoringStatus.RatingCountsPerModel.Value.NegativeFactorBucketCounts? = nil,
            neutralFactorBucketCounts: X.NoteScoringStatus.RatingCountsPerModel.Value.NeutralFactorBucketCounts? = nil,
            positiveFactorBucketCounts: X.NoteScoringStatus.RatingCountsPerModel.Value.PositiveFactorBucketCounts? = nil
        ) {
            self.negativeFactorBucketCounts = negativeFactorBucketCounts
            self.neutralFactorBucketCounts = neutralFactorBucketCounts
            self.positiveFactorBucketCounts = positiveFactorBucketCounts
        }
    }
}

extension X.NoteScoringStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RatingCountsPerModel: Hashable, Sendable, JSON.Coded {
        public var modelName: String?
        public var value: X.NoteScoringStatus.RatingCountsPerModel.Value?

        public init(modelName: String? = nil, value: X.NoteScoringStatus.RatingCountsPerModel.Value? = nil) {
            self.modelName = modelName
            self.value = value
        }
    }
}

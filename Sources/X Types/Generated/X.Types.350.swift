public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var altText: String?
        public var durationMs: Int64?
        public var height: Int64?
        public var mediaKey: String?
        public var nonPublicMetrics: X.MediaNonPublicMetrics?
        public var organicMetrics: X.MediaOrganicMetrics?
        public var previewImageUrl: String?
        public var promotedMetrics: X.MediaPromotedMetrics?
        public var publicMetrics: X.MediaPublicMetrics?
        public var revenue: X.MediaRevenue?
        public var type: String?
        public var url: String?
        public var variants: [X.Media.Variants]?
        public var width: Int64?

        public init(
            altText: String? = nil,
            durationMs: Int64? = nil,
            height: Int64? = nil,
            mediaKey: String? = nil,
            nonPublicMetrics: X.MediaNonPublicMetrics? = nil,
            organicMetrics: X.MediaOrganicMetrics? = nil,
            previewImageUrl: String? = nil,
            promotedMetrics: X.MediaPromotedMetrics? = nil,
            publicMetrics: X.MediaPublicMetrics? = nil,
            revenue: X.MediaRevenue? = nil,
            type: String? = nil,
            url: String? = nil,
            variants: [X.Media.Variants]? = nil,
            width: Int64? = nil
        ) {
            self.altText = altText
            self.durationMs = durationMs
            self.height = height
            self.mediaKey = mediaKey
            self.nonPublicMetrics = nonPublicMetrics
            self.organicMetrics = organicMetrics
            self.previewImageUrl = previewImageUrl
            self.promotedMetrics = promotedMetrics
            self.publicMetrics = publicMetrics
            self.revenue = revenue
            self.type = type
            self.url = url
            self.variants = variants
            self.width = width
        }
    }
}

extension X.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variants: Hashable, Sendable, JSON.Coded {
        public var bitRate: Int64?
        public var contentType: String?
        public var url: String?

        public init(bitRate: Int64? = nil, contentType: String? = nil, url: String? = nil) {
            self.bitRate = bitRate
            self.contentType = contentType
            self.url = url
        }
    }
}

public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMediaLibraryCategoriesResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GetMediaLibraryCategoriesResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GetMediaLibraryCategoriesResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddMediaToLibraryMonetization: Hashable, Sendable, JSON.Coded {
        public var allowedCountries: [String]?
        public var blockedAdvertiserCategoryIds: [Int64]?
        public var blockedAdvertiserIds: [String]?
        public var enabled: Bool?
        public var programId: String?
        public var videoCategoryIds: [Int64]?

        public init(
            allowedCountries: [String]? = nil,
            blockedAdvertiserCategoryIds: [Int64]? = nil,
            blockedAdvertiserIds: [String]? = nil,
            enabled: Bool? = nil,
            programId: String? = nil,
            videoCategoryIds: [Int64]? = nil
        ) {
            self.allowedCountries = allowedCountries
            self.blockedAdvertiserCategoryIds = blockedAdvertiserCategoryIds
            self.blockedAdvertiserIds = blockedAdvertiserIds
            self.enabled = enabled
            self.programId = programId
            self.videoCategoryIds = videoCategoryIds
        }
    }
}

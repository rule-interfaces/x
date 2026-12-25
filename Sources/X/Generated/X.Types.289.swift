public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMediaLibraryCategoriesResponseData: Hashable, Sendable, JSON.Coded {
        public var advertiserCategories: [X.GetMediaLibraryCategoriesResponseDataAdvertiserCategories]
        public var videoCategories: [X.GetMediaLibraryCategoriesResponseDataVideoCategories]

        public init(advertiserCategories: [X.GetMediaLibraryCategoriesResponseDataAdvertiserCategories], videoCategories: [X.GetMediaLibraryCategoriesResponseDataVideoCategories]) {
            self.advertiserCategories = advertiserCategories
            self.videoCategories = videoCategories
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddMediaToLibraryResponseData: Hashable, Sendable, JSON.Coded {
        public var mediaKey: String

        public init(mediaKey: String) {
            self.mediaKey = mediaKey
        }
    }
}

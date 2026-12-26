public import JSON
public import JSON_Macros
public import X_Types_1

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

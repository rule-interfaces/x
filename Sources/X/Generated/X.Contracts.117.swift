public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Media.Library {
    public struct Categories: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Media.Library {
    public var categories: X.Path.Media.Library.Categories { .init(contract: contract) }
}

extension X.Path.Media.Library.Categories {
    public func get(lang: String? = nil) async throws(X.Failure) -> X.GetMediaLibraryCategoriesResponse {
        try await self.contract.media.library.categories.get(XContracts2.Media.Library.Categories.Request.GetQuery(lang: lang)).body
    }

    public func getReply(lang: String? = nil) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Library.Categories.Reply.GetHeaders, X.GetMediaLibraryCategoriesResponse> {
        try await self.contract.media.library.categories.get(XContracts2.Media.Library.Categories.Request.GetQuery(lang: lang))
    }
}

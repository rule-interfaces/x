public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.News {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.News {
    public func callAsFunction(_ id: String) -> X.Path.News.Item { .init(contract: contract, id: id) }
}

extension X.Path.News.Item {
    public func get(newsFields: X.Joined<String>? = nil) async throws(X.Failure) -> X.GetNewsResponse {
        try await self.contract.news.get(id: self.id, XContracts2.News.Request.GetQuery(newsFields: newsFields)).body
    }

    public func getReply(newsFields: X.Joined<String>? = nil) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.News.Reply.GetHeaders, X.GetNewsResponse> {
        try await self.contract.news.get(id: self.id, XContracts2.News.Request.GetQuery(newsFields: newsFields))
    }
}

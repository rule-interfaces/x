public import Form
public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct News: Sendable {
        let contract: X.API
        public var search: X.Path.News.Search { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> X.Path.News.Item { .init(contract: contract, id: id) }

        public struct Search: Sendable {
            let contract: X.API
            public func get(query: String, maxResults: Int64? = nil, maxAgeHours: Int64? = nil, newsFields: X.Joined<String>? = nil) async throws(X.Failure) -> X.SearchNewsResponse {
                try await self.contract.news.search.get(X.API.News.Search.Request.GetQuery(query: query, maxResults: maxResults, maxAgeHours: maxAgeHours, newsFields: newsFields)).body
            }
            public func getReply(
                query: String,
                maxResults: Int64? = nil,
                maxAgeHours: Int64? = nil,
                newsFields: X.Joined<String>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.News.Search.Reply.GetHeaders, X.SearchNewsResponse> {
                try await self.contract.news.search.get(X.API.News.Search.Request.GetQuery(query: query, maxResults: maxResults, maxAgeHours: maxAgeHours, newsFields: newsFields))
            }
        }

        public struct Item: Sendable {
            let contract: X.API
            let id: String
            public func get(newsFields: X.Joined<String>? = nil) async throws(X.Failure) -> X.GetNewsResponse {
                try await self.contract.news.get(id: self.id, X.API.News.Request.GetQuery(newsFields: newsFields)).body
            }
            public func getReply(newsFields: X.Joined<String>? = nil) async throws(X.Failure) -> HTTP.Reply.Message<X.API.News.Reply.GetHeaders, X.GetNewsResponse> {
                try await self.contract.news.get(id: self.id, X.API.News.Request.GetQuery(newsFields: newsFields))
            }
        }
    }
}

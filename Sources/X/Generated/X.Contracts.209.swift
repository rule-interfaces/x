public import Form
public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Spaces: Sendable {
        let contract: X.API
        public var by: X.Path.Spaces.By { .init(contract: contract) }
        public var search: X.Path.Spaces.Search { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> X.Path.Spaces.Item { .init(contract: contract, id: id) }
        public func get(
            ids: X.Joined<String>,
            spaceFields: X.Joined<X.API.Spaces.Request.GetQueryQuery.SpaceFields>? = nil,
            expansions: X.Joined<X.API.Spaces.Request.GetQueryQuery.Expansions>? = nil,
            userFields: X.Joined<X.API.Spaces.Request.GetQueryQuery.UserFields>? = nil,
            topicFields: X.Joined<X.API.Spaces.Request.GetQueryQuery.TopicFields>? = nil
        ) async throws(X.Failure) -> X.GetSpacesByIdsResponse {
            try await self.contract.spaces.get(X.API.Spaces.Request.GetQueryQuery(ids: ids, spaceFields: spaceFields, expansions: expansions, userFields: userFields, topicFields: topicFields)).body
        }
        public func getReply(
            ids: X.Joined<String>,
            spaceFields: X.Joined<X.API.Spaces.Request.GetQueryQuery.SpaceFields>? = nil,
            expansions: X.Joined<X.API.Spaces.Request.GetQueryQuery.Expansions>? = nil,
            userFields: X.Joined<X.API.Spaces.Request.GetQueryQuery.UserFields>? = nil,
            topicFields: X.Joined<X.API.Spaces.Request.GetQueryQuery.TopicFields>? = nil
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Spaces.Reply.GetQueryHeaders, X.GetSpacesByIdsResponse> {
            try await self.contract.spaces.get(X.API.Spaces.Request.GetQueryQuery(ids: ids, spaceFields: spaceFields, expansions: expansions, userFields: userFields, topicFields: topicFields))
        }

        public struct By: Sendable {
            let contract: X.API
            public var creatorIds: X.Path.Spaces.By.CreatorIds { .init(contract: contract) }

            public struct CreatorIds: Sendable {
                let contract: X.API
                public func get(
                    userIds: X.Joined<String>,
                    spaceFields: X.Joined<X.API.Spaces.By.CreatorIds.Request.GetQuery.SpaceFields>? = nil,
                    expansions: X.Joined<X.API.Spaces.By.CreatorIds.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Spaces.By.CreatorIds.Request.GetQuery.UserFields>? = nil,
                    topicFields: X.Joined<X.API.Spaces.By.CreatorIds.Request.GetQuery.TopicFields>? = nil
                ) async throws(X.Failure) -> X.GetSpacesByCreatorIdsResponse {
                    try await self.contract.spaces.by.creatorIds.get(
                        X.API.Spaces.By.CreatorIds.Request.GetQuery(userIds: userIds, spaceFields: spaceFields, expansions: expansions, userFields: userFields, topicFields: topicFields)
                    ).body
                }
                public func getReply(
                    userIds: X.Joined<String>,
                    spaceFields: X.Joined<X.API.Spaces.By.CreatorIds.Request.GetQuery.SpaceFields>? = nil,
                    expansions: X.Joined<X.API.Spaces.By.CreatorIds.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Spaces.By.CreatorIds.Request.GetQuery.UserFields>? = nil,
                    topicFields: X.Joined<X.API.Spaces.By.CreatorIds.Request.GetQuery.TopicFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Spaces.By.CreatorIds.Reply.GetHeaders, X.GetSpacesByCreatorIdsResponse> {
                    try await self.contract.spaces.by.creatorIds.get(
                        X.API.Spaces.By.CreatorIds.Request.GetQuery(userIds: userIds, spaceFields: spaceFields, expansions: expansions, userFields: userFields, topicFields: topicFields)
                    )
                }
            }
        }

        public struct Search: Sendable {
            let contract: X.API
            public func get(
                query: String,
                state: X.API.Spaces.Search.Request.GetQuery.State? = nil,
                maxResults: Int64? = nil,
                spaceFields: X.Joined<X.API.Spaces.Search.Request.GetQuery.SpaceFields>? = nil,
                expansions: X.Joined<X.API.Spaces.Search.Request.GetQuery.Expansions>? = nil,
                userFields: X.Joined<X.API.Spaces.Search.Request.GetQuery.UserFields>? = nil,
                topicFields: X.Joined<X.API.Spaces.Search.Request.GetQuery.TopicFields>? = nil
            ) async throws(X.Failure) -> X.SearchSpacesResponse {
                try await self.contract.spaces.search.get(
                    X.API.Spaces.Search.Request.GetQuery(
                        query: query,
                        state: state,
                        maxResults: maxResults,
                        spaceFields: spaceFields,
                        expansions: expansions,
                        userFields: userFields,
                        topicFields: topicFields
                    )
                ).body
            }
            public func getReply(
                query: String,
                state: X.API.Spaces.Search.Request.GetQuery.State? = nil,
                maxResults: Int64? = nil,
                spaceFields: X.Joined<X.API.Spaces.Search.Request.GetQuery.SpaceFields>? = nil,
                expansions: X.Joined<X.API.Spaces.Search.Request.GetQuery.Expansions>? = nil,
                userFields: X.Joined<X.API.Spaces.Search.Request.GetQuery.UserFields>? = nil,
                topicFields: X.Joined<X.API.Spaces.Search.Request.GetQuery.TopicFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Spaces.Search.Reply.GetHeaders, X.SearchSpacesResponse> {
                try await self.contract.spaces.search.get(
                    X.API.Spaces.Search.Request.GetQuery(
                        query: query,
                        state: state,
                        maxResults: maxResults,
                        spaceFields: spaceFields,
                        expansions: expansions,
                        userFields: userFields,
                        topicFields: topicFields
                    )
                )
            }
        }

        public struct Item: Sendable {
            let contract: X.API
            let id: String
            public var buyers: X.Path.Spaces.Item.Buyers { .init(contract: contract, id: id) }
            public var tweets: X.Path.Spaces.Item.Tweets { .init(contract: contract, id: id) }
            public func get(
                spaceFields: X.Joined<X.API.Spaces.Request.GetIdQuery.SpaceFields>? = nil,
                expansions: X.Joined<X.API.Spaces.Request.GetIdQuery.Expansions>? = nil,
                userFields: X.Joined<X.API.Spaces.Request.GetIdQuery.UserFields>? = nil,
                topicFields: X.Joined<X.API.Spaces.Request.GetIdQuery.TopicFields>? = nil
            ) async throws(X.Failure) -> X.GetSpacesByIdResponse {
                try await self.contract.spaces.get(id: self.id, X.API.Spaces.Request.GetIdQuery(spaceFields: spaceFields, expansions: expansions, userFields: userFields, topicFields: topicFields))
                    .body
            }
            public func getReply(
                spaceFields: X.Joined<X.API.Spaces.Request.GetIdQuery.SpaceFields>? = nil,
                expansions: X.Joined<X.API.Spaces.Request.GetIdQuery.Expansions>? = nil,
                userFields: X.Joined<X.API.Spaces.Request.GetIdQuery.UserFields>? = nil,
                topicFields: X.Joined<X.API.Spaces.Request.GetIdQuery.TopicFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Spaces.Reply.GetIdHeaders, X.GetSpacesByIdResponse> {
                try await self.contract.spaces.get(id: self.id, X.API.Spaces.Request.GetIdQuery(spaceFields: spaceFields, expansions: expansions, userFields: userFields, topicFields: topicFields))
            }

            public struct Buyers: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Spaces.Buyers.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Spaces.Buyers.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Spaces.Buyers.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> X.GetSpacesBuyersResponse {
                    try await self.contract.spaces.buyers.get(
                        id: self.id,
                        X.API.Spaces.Buyers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Spaces.Buyers.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Spaces.Buyers.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Spaces.Buyers.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Spaces.Buyers.Reply.GetHeaders, X.GetSpacesBuyersResponse> {
                    try await self.contract.spaces.buyers.get(
                        id: self.id,
                        X.API.Spaces.Buyers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    )
                }
            }

            public struct Tweets: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    postFields: X.Joined<X.API.Spaces.Tweets.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Spaces.Tweets.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Spaces.Tweets.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Spaces.Tweets.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Spaces.Tweets.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Spaces.Tweets.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> X.GetSpacesPostsResponse {
                    try await self.contract.spaces.tweets.get(
                        id: self.id,
                        X.API.Spaces.Tweets.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            postFields: postFields,
                            expansions: expansions,
                            userFields: userFields,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            placeFields: placeFields
                        )
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    postFields: X.Joined<X.API.Spaces.Tweets.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Spaces.Tweets.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Spaces.Tweets.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Spaces.Tweets.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Spaces.Tweets.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Spaces.Tweets.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Spaces.Tweets.Reply.GetHeaders, X.GetSpacesPostsResponse> {
                    try await self.contract.spaces.tweets.get(
                        id: self.id,
                        X.API.Spaces.Tweets.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            postFields: postFields,
                            expansions: expansions,
                            userFields: userFields,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            placeFields: placeFields
                        )
                    )
                }
            }
        }
    }
}

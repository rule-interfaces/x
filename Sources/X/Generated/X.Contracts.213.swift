public import Coder
public import Form
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension X.Path {
    public struct Users: Sendable {
        let contract: X.API
        public var by: X.Path.Users.By { .init(contract: contract) }
        public var compliance: X.Path.Users.Compliance { .init(contract: contract) }
        public var me: X.Path.Users.Me { .init(contract: contract) }
        public var personalizedTrends: X.Path.Users.PersonalizedTrends { .init(contract: contract) }
        public var publicKeys: X.Path.Users.PublicKeys { .init(contract: contract) }
        public var repostsOfMe: X.Path.Users.RepostsOfMe { .init(contract: contract) }
        public var search: X.Path.Users.Search { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> X.Path.Users.Item { .init(contract: contract, id: id) }
        public func get(
            ids: X.Joined<String>,
            userFields: X.Joined<X.API.Users.Request.GetQueryQuery.UserFields>? = nil,
            expansions: X.Joined<X.API.Users.Request.GetQueryQuery.Expansions>? = nil,
            postFields: X.Joined<X.API.Users.Request.GetQueryQuery.PostFields>? = nil
        ) async throws(X.Failure) -> X.GetUsersByIdsResponse {
            try await self.contract.users.get(X.API.Users.Request.GetQueryQuery(ids: ids, userFields: userFields, expansions: expansions, postFields: postFields)).body
        }
        public func getReply(
            ids: X.Joined<String>,
            userFields: X.Joined<X.API.Users.Request.GetQueryQuery.UserFields>? = nil,
            expansions: X.Joined<X.API.Users.Request.GetQueryQuery.Expansions>? = nil,
            postFields: X.Joined<X.API.Users.Request.GetQueryQuery.PostFields>? = nil
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Reply.GetQueryHeaders, X.GetUsersByIdsResponse> {
            try await self.contract.users.get(X.API.Users.Request.GetQueryQuery(ids: ids, userFields: userFields, expansions: expansions, postFields: postFields))
        }

        public struct By: Sendable {
            let contract: X.API
            public var username: X.Path.Users.By.Username { .init(contract: contract) }
            public func get(
                usernames: X.Joined<String>,
                userFields: X.Joined<X.API.Users.By.Request.GetQuery.UserFields>? = nil,
                expansions: X.Joined<X.API.Users.By.Request.GetQuery.Expansions>? = nil,
                postFields: X.Joined<X.API.Users.By.Request.GetQuery.PostFields>? = nil
            ) async throws(X.Failure) -> X.GetUsersByUsernamesResponse {
                try await self.contract.users.by.get(X.API.Users.By.Request.GetQuery(usernames: usernames, userFields: userFields, expansions: expansions, postFields: postFields)).body
            }
            public func getReply(
                usernames: X.Joined<String>,
                userFields: X.Joined<X.API.Users.By.Request.GetQuery.UserFields>? = nil,
                expansions: X.Joined<X.API.Users.By.Request.GetQuery.Expansions>? = nil,
                postFields: X.Joined<X.API.Users.By.Request.GetQuery.PostFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.By.Reply.GetHeaders, X.GetUsersByUsernamesResponse> {
                try await self.contract.users.by.get(X.API.Users.By.Request.GetQuery(usernames: usernames, userFields: userFields, expansions: expansions, postFields: postFields))
            }

            public struct Username: Sendable {
                let contract: X.API
                public func callAsFunction(_ username: String) -> X.Path.Users.By.Username.Item { .init(contract: contract, username: username) }

                public struct Item: Sendable {
                    let contract: X.API
                    let username: String
                    public func get(
                        userFields: X.Joined<X.API.Users.By.Username.Request.GetQuery.UserFields>? = nil,
                        expansions: X.Joined<X.API.Users.By.Username.Request.GetQuery.Expansions>? = nil,
                        postFields: X.Joined<X.API.Users.By.Username.Request.GetQuery.PostFields>? = nil
                    ) async throws(X.Failure) -> X.GetUsersByUsernameResponse {
                        try await self.contract.users.by.username.get(
                            username: self.username,
                            X.API.Users.By.Username.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields)
                        ).body
                    }
                    public func getReply(
                        userFields: X.Joined<X.API.Users.By.Username.Request.GetQuery.UserFields>? = nil,
                        expansions: X.Joined<X.API.Users.By.Username.Request.GetQuery.Expansions>? = nil,
                        postFields: X.Joined<X.API.Users.By.Username.Request.GetQuery.PostFields>? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.By.Username.Reply.GetHeaders, X.GetUsersByUsernameResponse> {
                        try await self.contract.users.by.username.get(
                            username: self.username,
                            X.API.Users.By.Username.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields)
                        )
                    }
                }
            }
        }

        public struct Compliance: Sendable {
            let contract: X.API
            public var stream: X.Path.Users.Compliance.Stream { .init(contract: contract) }

            public struct Stream: Sendable {
                let contract: X.API
                public func get(
                    partition: Int64,
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                ) async throws(X.Failure) -> X.StreamUsersComplianceResponse {
                    try await self.contract.users.compliance.stream.get(
                        X.API.Users.Compliance.Stream.Request.GetQuery(partition: partition, backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime)
                    ).body
                }
                public func getReply(
                    partition: Int64,
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Compliance.Stream.Reply.GetHeaders, X.StreamUsersComplianceResponse> {
                    try await self.contract.users.compliance.stream.get(
                        X.API.Users.Compliance.Stream.Request.GetQuery(partition: partition, backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime)
                    )
                }
            }
        }

        public struct Me: Sendable {
            let contract: X.API
            public var followers: X.Path.Users.Me.Followers { .init(contract: contract) }
            public var following: X.Path.Users.Me.Following { .init(contract: contract) }
            public func get(
                userFields: X.Joined<X.API.Users.Me.Request.GetQuery.UserFields>? = nil,
                expansions: X.Joined<X.API.Users.Me.Request.GetQuery.Expansions>? = nil,
                postFields: X.Joined<X.API.Users.Me.Request.GetQuery.PostFields>? = nil
            ) async throws(X.Failure) -> X.GetUsersMeResponse {
                try await self.contract.users.me.get(X.API.Users.Me.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields)).body
            }
            public func getReply(
                userFields: X.Joined<X.API.Users.Me.Request.GetQuery.UserFields>? = nil,
                expansions: X.Joined<X.API.Users.Me.Request.GetQuery.Expansions>? = nil,
                postFields: X.Joined<X.API.Users.Me.Request.GetQuery.PostFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Me.Reply.GetHeaders, X.GetUsersMeResponse> {
                try await self.contract.users.me.get(X.API.Users.Me.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields))
            }

            public struct Followers: Sendable {
                let contract: X.API
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Me.Followers.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Me.Followers.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Me.Followers.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersMeFollowersResponse {
                    try await self.contract.users.me.followers.get(
                        X.API.Users.Me.Followers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Me.Followers.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Me.Followers.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Me.Followers.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Me.Followers.Reply.GetHeaders, X.GetUsersMeFollowersResponse> {
                    try await self.contract.users.me.followers.get(
                        X.API.Users.Me.Followers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    )
                }
            }

            public struct Following: Sendable {
                let contract: X.API
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Me.Following.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Me.Following.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Me.Following.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersMeFollowingResponse {
                    try await self.contract.users.me.following.get(
                        X.API.Users.Me.Following.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Me.Following.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Me.Following.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Me.Following.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Me.Following.Reply.GetHeaders, X.GetUsersMeFollowingResponse> {
                    try await self.contract.users.me.following.get(
                        X.API.Users.Me.Following.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    )
                }
            }
        }

        public struct PersonalizedTrends: Sendable {
            let contract: X.API
            public func get(
                personalizedTrendFields: X.Joined<X.API.Users.PersonalizedTrends.Request.GetQuery.PersonalizedTrendFields>? = nil
            ) async throws(X.Failure) -> X.GetTrendsPersonalizedTrendsResponse {
                try await self.contract.users.personalizedTrends.get(X.API.Users.PersonalizedTrends.Request.GetQuery(personalizedTrendFields: personalizedTrendFields)).body
            }
            public func getReply(
                personalizedTrendFields: X.Joined<X.API.Users.PersonalizedTrends.Request.GetQuery.PersonalizedTrendFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.PersonalizedTrends.Reply.GetHeaders, X.GetTrendsPersonalizedTrendsResponse> {
                try await self.contract.users.personalizedTrends.get(X.API.Users.PersonalizedTrends.Request.GetQuery(personalizedTrendFields: personalizedTrendFields))
            }
        }

        public struct PublicKeys: Sendable {
            let contract: X.API
            public func get(
                ids: X.Joined<String>,
                publicKeyFields: X.Joined<X.API.Users.PublicKeys.Request.GetQueryQuery.PublicKeyFields>? = nil
            ) async throws(X.Failure) -> X.GetUsersPublicKeysResponse {
                try await self.contract.users.publicKeys.get(X.API.Users.PublicKeys.Request.GetQueryQuery(ids: ids, publicKeyFields: publicKeyFields)).body
            }
            public func getReply(
                ids: X.Joined<String>,
                publicKeyFields: X.Joined<X.API.Users.PublicKeys.Request.GetQueryQuery.PublicKeyFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.PublicKeys.Reply.GetQueryHeaders, X.GetUsersPublicKeysResponse> {
                try await self.contract.users.publicKeys.get(X.API.Users.PublicKeys.Request.GetQueryQuery(ids: ids, publicKeyFields: publicKeyFields))
            }
        }

        public struct RepostsOfMe: Sendable {
            let contract: X.API
            public func get(
                maxResults: Int64? = nil,
                paginationToken: String? = nil,
                postFields: X.Joined<X.API.Users.RepostsOfMe.Request.GetQuery.PostFields>? = nil,
                expansions: X.Joined<X.API.Users.RepostsOfMe.Request.GetQuery.Expansions>? = nil,
                userFields: X.Joined<X.API.Users.RepostsOfMe.Request.GetQuery.UserFields>? = nil,
                mediaFields: X.Joined<X.API.Users.RepostsOfMe.Request.GetQuery.MediaFields>? = nil,
                pollFields: X.Joined<X.API.Users.RepostsOfMe.Request.GetQuery.PollFields>? = nil,
                placeFields: X.Joined<X.API.Users.RepostsOfMe.Request.GetQuery.PlaceFields>? = nil
            ) async throws(X.Failure) -> X.GetUsersRepostsOfMeResponse {
                try await self.contract.users.repostsOfMe.get(
                    X.API.Users.RepostsOfMe.Request.GetQuery(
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
                postFields: X.Joined<X.API.Users.RepostsOfMe.Request.GetQuery.PostFields>? = nil,
                expansions: X.Joined<X.API.Users.RepostsOfMe.Request.GetQuery.Expansions>? = nil,
                userFields: X.Joined<X.API.Users.RepostsOfMe.Request.GetQuery.UserFields>? = nil,
                mediaFields: X.Joined<X.API.Users.RepostsOfMe.Request.GetQuery.MediaFields>? = nil,
                pollFields: X.Joined<X.API.Users.RepostsOfMe.Request.GetQuery.PollFields>? = nil,
                placeFields: X.Joined<X.API.Users.RepostsOfMe.Request.GetQuery.PlaceFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.RepostsOfMe.Reply.GetHeaders, X.GetUsersRepostsOfMeResponse> {
                try await self.contract.users.repostsOfMe.get(
                    X.API.Users.RepostsOfMe.Request.GetQuery(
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

        public struct Search: Sendable {
            let contract: X.API
            public func get(
                query: String,
                maxResults: Int64? = nil,
                nextToken: String? = nil,
                userFields: X.Joined<X.API.Users.Search.Request.GetQuery.UserFields>? = nil,
                expansions: X.Joined<X.API.Users.Search.Request.GetQuery.Expansions>? = nil,
                postFields: X.Joined<X.API.Users.Search.Request.GetQuery.PostFields>? = nil
            ) async throws(X.Failure) -> X.SearchUsersResponse {
                try await self.contract.users.search.get(
                    X.API.Users.Search.Request.GetQuery(query: query, maxResults: maxResults, nextToken: nextToken, userFields: userFields, expansions: expansions, postFields: postFields)
                ).body
            }
            public func getReply(
                query: String,
                maxResults: Int64? = nil,
                nextToken: String? = nil,
                userFields: X.Joined<X.API.Users.Search.Request.GetQuery.UserFields>? = nil,
                expansions: X.Joined<X.API.Users.Search.Request.GetQuery.Expansions>? = nil,
                postFields: X.Joined<X.API.Users.Search.Request.GetQuery.PostFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Search.Reply.GetHeaders, X.SearchUsersResponse> {
                try await self.contract.users.search.get(
                    X.API.Users.Search.Request.GetQuery(query: query, maxResults: maxResults, nextToken: nextToken, userFields: userFields, expansions: expansions, postFields: postFields)
                )
            }
        }

        public struct Item: Sendable {
            let contract: X.API
            let id: String
            public var publicKeys: X.Path.Users.Item.PublicKeys { .init(contract: contract, id: id) }
            public var affiliates: X.Path.Users.Item.Affiliates { .init(contract: contract, id: id) }
            public var blocking: X.Path.Users.Item.Blocking { .init(contract: contract, id: id) }
            public var bookmarks: X.Path.Users.Item.Bookmarks { .init(contract: contract, id: id) }
            public var broadcasts: X.Path.Users.Item.Broadcasts { .init(contract: contract, id: id) }
            public var dm: X.Path.Users.Item.Dm { .init(contract: contract, id: id) }
            public var followedLists: X.Path.Users.Item.FollowedLists { .init(contract: contract, id: id) }
            public var followers: X.Path.Users.Item.Followers { .init(contract: contract, id: id) }
            public var following: X.Path.Users.Item.Following { .init(contract: contract, id: id) }
            public var likedTweets: X.Path.Users.Item.LikedTweets { .init(contract: contract, id: id) }
            public var likes: X.Path.Users.Item.Likes { .init(contract: contract, id: id) }
            public var listMemberships: X.Path.Users.Item.ListMemberships { .init(contract: contract, id: id) }
            public var mentions: X.Path.Users.Item.Mentions { .init(contract: contract, id: id) }
            public var muting: X.Path.Users.Item.Muting { .init(contract: contract, id: id) }
            public var ownedLists: X.Path.Users.Item.OwnedLists { .init(contract: contract, id: id) }
            public var pinnedLists: X.Path.Users.Item.PinnedLists { .init(contract: contract, id: id) }
            public var retweets: X.Path.Users.Item.Retweets { .init(contract: contract, id: id) }
            public var sources: X.Path.Users.Item.Sources { .init(contract: contract, id: id) }
            public var timelines: X.Path.Users.Item.Timelines { .init(contract: contract, id: id) }
            public var tweets: X.Path.Users.Item.Tweets { .init(contract: contract, id: id) }
            public func broadcast(_ broadcastId: String) -> X.Path.Users.Item.Broadcast { .init(contract: contract, id: id, broadcastId: broadcastId) }
            public func sourceTweet(_ sourceTweetId: String) -> X.Path.Users.Item.SourceTweet { .init(contract: contract, id: id, sourceTweetId: sourceTweetId) }
            public func source(_ sourceId: String) -> X.Path.Users.Item.Source { .init(contract: contract, id: id, sourceId: sourceId) }
            public func get(
                userFields: X.Joined<X.API.Users.Request.GetIdQuery.UserFields>? = nil,
                expansions: X.Joined<X.API.Users.Request.GetIdQuery.Expansions>? = nil,
                postFields: X.Joined<X.API.Users.Request.GetIdQuery.PostFields>? = nil
            ) async throws(X.Failure) -> X.GetUsersByIdResponse {
                try await self.contract.users.get(id: self.id, X.API.Users.Request.GetIdQuery(userFields: userFields, expansions: expansions, postFields: postFields)).body
            }
            public func getReply(
                userFields: X.Joined<X.API.Users.Request.GetIdQuery.UserFields>? = nil,
                expansions: X.Joined<X.API.Users.Request.GetIdQuery.Expansions>? = nil,
                postFields: X.Joined<X.API.Users.Request.GetIdQuery.PostFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Reply.GetIdHeaders, X.GetUsersByIdResponse> {
                try await self.contract.users.get(id: self.id, X.API.Users.Request.GetIdQuery(userFields: userFields, expansions: expansions, postFields: postFields))
            }

            public struct PublicKeys: Sendable {
                let contract: X.API
                let id: String
                public func get(publicKeyFields: X.Joined<X.API.Users.PublicKeys.Request.GetIdQuery.PublicKeyFields>? = nil) async throws(X.Failure) -> X.GetUsersPublicKeyResponse {
                    try await self.contract.users.publicKeys.get(id: self.id, X.API.Users.PublicKeys.Request.GetIdQuery(publicKeyFields: publicKeyFields)).body
                }
                public func create(publicKey: X.AddUserPublicKeyPublicKey) async throws(X.Failure) -> X.AddUserPublicKeyResponse {
                    try await self.contract.users.publicKeys.create(id: self.id, X.API.Users.PublicKeys.Request.Create(publicKey: publicKey)).body
                }
                public func getReply(
                    publicKeyFields: X.Joined<X.API.Users.PublicKeys.Request.GetIdQuery.PublicKeyFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.PublicKeys.Reply.GetIdHeaders, X.GetUsersPublicKeyResponse> {
                    try await self.contract.users.publicKeys.get(id: self.id, X.API.Users.PublicKeys.Request.GetIdQuery(publicKeyFields: publicKeyFields))
                }
                public func createReply(publicKey: X.AddUserPublicKeyPublicKey) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.PublicKeys.Reply.CreateHeaders, X.AddUserPublicKeyResponse> {
                    try await self.contract.users.publicKeys.create(id: self.id, X.API.Users.PublicKeys.Request.Create(publicKey: publicKey))
                }
            }

            public struct Affiliates: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Affiliates.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Affiliates.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Affiliates.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersAffiliatesResponse {
                    try await self.contract.users.affiliates.get(
                        id: self.id,
                        X.API.Users.Affiliates.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Affiliates.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Affiliates.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Affiliates.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Affiliates.Reply.GetHeaders, X.GetUsersAffiliatesResponse> {
                    try await self.contract.users.affiliates.get(
                        id: self.id,
                        X.API.Users.Affiliates.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    )
                }
            }

            public struct Blocking: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Blocking.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Blocking.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Blocking.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersBlockingResponse {
                    try await self.contract.users.blocking.get(
                        id: self.id,
                        X.API.Users.Blocking.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    ).body
                }
                public func create(targetUserId: String) async throws(X.Failure) -> X.UsersIdBlockResponse {
                    try await self.contract.users.blocking.create(id: self.id, X.API.Users.Blocking.Request.Create(targetUserId: targetUserId)).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Blocking.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Blocking.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Blocking.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Blocking.Reply.GetHeaders, X.GetUsersBlockingResponse> {
                    try await self.contract.users.blocking.get(
                        id: self.id,
                        X.API.Users.Blocking.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    )
                }
                public func createReply(targetUserId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Blocking.Reply.CreateHeaders, X.UsersIdBlockResponse> {
                    try await self.contract.users.blocking.create(id: self.id, X.API.Users.Blocking.Request.Create(targetUserId: targetUserId))
                }
            }

            public struct Bookmarks: Sendable {
                let contract: X.API
                let id: String
                public var folders: X.Path.Users.Item.Bookmarks.Folders { .init(contract: contract, id: id) }
                public func folder(_ folderId: String) -> X.Path.Users.Item.Bookmarks.Folder { .init(contract: contract, id: id, folderId: folderId) }
                public func callAsFunction(_ tweetId: String) -> X.Path.Users.Item.Bookmarks.Item { .init(contract: contract, id: id, tweetId: tweetId) }
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    postFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersBookmarksResponse {
                    try await self.contract.users.bookmarks.get(
                        id: self.id,
                        X.API.Users.Bookmarks.Request.GetQuery(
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
                public func create(folderId: String? = nil, tweetId: String? = nil, tweetIds: [String]? = nil) async throws(X.Failure) -> X.CreateUsersBookmarkResponse {
                    try await self.contract.users.bookmarks.create(id: self.id, X.API.Users.Bookmarks.Request.Create(folderId: folderId, tweetId: tweetId, tweetIds: tweetIds)).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    postFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Users.Bookmarks.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Bookmarks.Reply.GetHeaders, X.GetUsersBookmarksResponse> {
                    try await self.contract.users.bookmarks.get(
                        id: self.id,
                        X.API.Users.Bookmarks.Request.GetQuery(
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
                public func createReply(
                    folderId: String? = nil,
                    tweetId: String? = nil,
                    tweetIds: [String]? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Bookmarks.Reply.CreateHeaders, X.CreateUsersBookmarkResponse> {
                    try await self.contract.users.bookmarks.create(id: self.id, X.API.Users.Bookmarks.Request.Create(folderId: folderId, tweetId: tweetId, tweetIds: tweetIds))
                }

                public struct Folders: Sendable {
                    let contract: X.API
                    let id: String
                    public func get(maxResults: Int64? = nil, paginationToken: String? = nil) async throws(X.Failure) -> X.GetUsersBookmarkFoldersResponse {
                        try await self.contract.users.bookmarks.folders.get(
                            id: self.id,
                            X.API.Users.Bookmarks.Folders.Request.GetIdQueryQuery(maxResults: maxResults, paginationToken: paginationToken)
                        ).body
                    }
                    public func create(name: String) async throws(X.Failure) -> X.CreateUsersBookmarkFolderResponse {
                        try await self.contract.users.bookmarks.folders.create(id: self.id, X.API.Users.Bookmarks.Folders.Request.Create(name: name)).body
                    }
                    public func getReply(
                        maxResults: Int64? = nil,
                        paginationToken: String? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Bookmarks.Folders.Reply.GetIdQueryHeaders, X.GetUsersBookmarkFoldersResponse> {
                        try await self.contract.users.bookmarks.folders.get(
                            id: self.id,
                            X.API.Users.Bookmarks.Folders.Request.GetIdQueryQuery(maxResults: maxResults, paginationToken: paginationToken)
                        )
                    }
                    public func createReply(name: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Bookmarks.Folders.Reply.CreateHeaders, X.CreateUsersBookmarkFolderResponse> {
                        try await self.contract.users.bookmarks.folders.create(id: self.id, X.API.Users.Bookmarks.Folders.Request.Create(name: name))
                    }
                }

                public struct Folder: Sendable {
                    let contract: X.API
                    let id: String
                    let folderId: String
                    public func get(maxResults: Int64? = nil, paginationToken: String? = nil) async throws(X.Failure) -> X.GetUsersBookmarksByFolderIdResponse {
                        try await self.contract.users.bookmarks.folders.get(
                            id: self.id,
                            folderId: self.folderId,
                            X.API.Users.Bookmarks.Folders.Request.GetIdFolderIdQuery(maxResults: maxResults, paginationToken: paginationToken)
                        ).body
                    }
                    public func getReply(
                        maxResults: Int64? = nil,
                        paginationToken: String? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Bookmarks.Folders.Reply.GetIdFolderIdHeaders, X.GetUsersBookmarksByFolderIdResponse> {
                        try await self.contract.users.bookmarks.folders.get(
                            id: self.id,
                            folderId: self.folderId,
                            X.API.Users.Bookmarks.Folders.Request.GetIdFolderIdQuery(maxResults: maxResults, paginationToken: paginationToken)
                        )
                    }
                }

                public struct Item: Sendable {
                    let contract: X.API
                    let id: String
                    let tweetId: String
                    public func delete() async throws(X.Failure) -> X.DeleteUsersBookmarkResponse { try await self.contract.users.bookmarks.delete(id: self.id, tweetId: self.tweetId).body }
                    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Bookmarks.Reply.DeleteHeaders, X.DeleteUsersBookmarkResponse> {
                        try await self.contract.users.bookmarks.delete(id: self.id, tweetId: self.tweetId)
                    }
                }
            }

            public struct Broadcasts: Sendable {
                let contract: X.API
                let id: String
                public func get(paginationToken: String? = nil) async throws(X.Failure) -> X.ListUserBroadcastsResponse {
                    try await self.contract.users.broadcasts.get(id: self.id, X.API.Users.Broadcasts.Request.GetIdQueryQuery(paginationToken: paginationToken)).body
                }
                public func create(
                    sourceId: String,
                    isLowLatency: X.API.Users.Broadcasts.Request.Create.IsLowLatency? = nil,
                    region: String? = nil
                ) async throws(X.Failure) -> X.CreateUserBroadcastResponse {
                    try await self.contract.users.broadcasts.create(id: self.id, X.API.Users.Broadcasts.Request.Create(sourceId: sourceId, isLowLatency: isLowLatency, region: region)).body
                }
                public func getReply(paginationToken: String? = nil) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Broadcasts.Reply.GetIdQueryHeaders, X.ListUserBroadcastsResponse> {
                    try await self.contract.users.broadcasts.get(id: self.id, X.API.Users.Broadcasts.Request.GetIdQueryQuery(paginationToken: paginationToken))
                }
                public func createReply(
                    sourceId: String,
                    isLowLatency: X.API.Users.Broadcasts.Request.Create.IsLowLatency? = nil,
                    region: String? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Broadcasts.Reply.CreateHeaders, X.CreateUserBroadcastResponse> {
                    try await self.contract.users.broadcasts.create(id: self.id, X.API.Users.Broadcasts.Request.Create(sourceId: sourceId, isLowLatency: isLowLatency, region: region))
                }
            }

            public struct Dm: Sendable {
                let contract: X.API
                let id: String
                public var block: X.Path.Users.Item.Dm.Block { .init(contract: contract, id: id) }
                public var unblock: X.Path.Users.Item.Dm.Unblock { .init(contract: contract, id: id) }

                public struct Block: Sendable {
                    let contract: X.API
                    let id: String
                    public func create() async throws(X.Failure) -> X.BlockUsersDmsResponse { try await self.contract.users.dm.block.create(id: self.id).body }
                    public func createReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Dm.Block.Reply.CreateHeaders, X.BlockUsersDmsResponse> {
                        try await self.contract.users.dm.block.create(id: self.id)
                    }
                }

                public struct Unblock: Sendable {
                    let contract: X.API
                    let id: String
                    public func create() async throws(X.Failure) -> X.UnblockUsersDmsResponse { try await self.contract.users.dm.unblock.create(id: self.id).body }
                    public func createReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Dm.Unblock.Reply.CreateHeaders, X.UnblockUsersDmsResponse> {
                        try await self.contract.users.dm.unblock.create(id: self.id)
                    }
                }
            }

            public struct FollowedLists: Sendable {
                let contract: X.API
                let id: String
                public func callAsFunction(_ listId: String) -> X.Path.Users.Item.FollowedLists.Item { .init(contract: contract, id: id, listId: listId) }
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    listFields: X.Joined<X.API.Users.FollowedLists.Request.GetQuery.ListFields>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.Users.FollowedLists.Request.GetQuery.UserFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersFollowedListsResponse {
                    try await self.contract.users.followedLists.get(
                        id: self.id,
                        X.API.Users.FollowedLists.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, listFields: listFields, expansions: expansions, userFields: userFields)
                    ).body
                }
                public func create(listId: String) async throws(X.Failure) -> X.FollowListResponse {
                    try await self.contract.users.followedLists.create(id: self.id, X.API.Users.FollowedLists.Request.Create(listId: listId)).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    listFields: X.Joined<X.API.Users.FollowedLists.Request.GetQuery.ListFields>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.Users.FollowedLists.Request.GetQuery.UserFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.FollowedLists.Reply.GetHeaders, X.GetUsersFollowedListsResponse> {
                    try await self.contract.users.followedLists.get(
                        id: self.id,
                        X.API.Users.FollowedLists.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, listFields: listFields, expansions: expansions, userFields: userFields)
                    )
                }
                public func createReply(listId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.FollowedLists.Reply.CreateHeaders, X.FollowListResponse> {
                    try await self.contract.users.followedLists.create(id: self.id, X.API.Users.FollowedLists.Request.Create(listId: listId))
                }

                public struct Item: Sendable {
                    let contract: X.API
                    let id: String
                    let listId: String
                    public func delete() async throws(X.Failure) -> X.UnfollowListResponse { try await self.contract.users.followedLists.delete(id: self.id, listId: self.listId).body }
                    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.FollowedLists.Reply.DeleteHeaders, X.UnfollowListResponse> {
                        try await self.contract.users.followedLists.delete(id: self.id, listId: self.listId)
                    }
                }
            }

            public struct Followers: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Followers.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Followers.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Followers.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersFollowersResponse {
                    try await self.contract.users.followers.get(
                        id: self.id,
                        X.API.Users.Followers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Followers.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Followers.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Followers.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Followers.Reply.GetHeaders, X.GetUsersFollowersResponse> {
                    try await self.contract.users.followers.get(
                        id: self.id,
                        X.API.Users.Followers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    )
                }
            }

            public struct Following: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Following.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Following.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Following.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersFollowingResponse {
                    try await self.contract.users.following.get(
                        id: self.id,
                        X.API.Users.Following.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    ).body
                }
                public func create(targetUserId: String) async throws(X.Failure) -> X.FollowUserResponse {
                    try await self.contract.users.following.create(id: self.id, X.API.Users.Following.Request.Create(targetUserId: targetUserId)).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Following.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Following.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Following.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Following.Reply.GetHeaders, X.GetUsersFollowingResponse> {
                    try await self.contract.users.following.get(
                        id: self.id,
                        X.API.Users.Following.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    )
                }
                public func createReply(targetUserId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Following.Reply.CreateHeaders, X.FollowUserResponse> {
                    try await self.contract.users.following.create(id: self.id, X.API.Users.Following.Request.Create(targetUserId: targetUserId))
                }
            }

            public struct LikedTweets: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    postFields: X.Joined<X.API.Users.LikedTweets.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Users.LikedTweets.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Users.LikedTweets.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Users.LikedTweets.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Users.LikedTweets.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Users.LikedTweets.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersLikedPostsResponse {
                    try await self.contract.users.likedTweets.get(
                        id: self.id,
                        X.API.Users.LikedTweets.Request.GetQuery(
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
                    postFields: X.Joined<X.API.Users.LikedTweets.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Users.LikedTweets.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Users.LikedTweets.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Users.LikedTweets.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Users.LikedTweets.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Users.LikedTweets.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.LikedTweets.Reply.GetHeaders, X.GetUsersLikedPostsResponse> {
                    try await self.contract.users.likedTweets.get(
                        id: self.id,
                        X.API.Users.LikedTweets.Request.GetQuery(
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

            public struct Likes: Sendable {
                let contract: X.API
                let id: String
                public func callAsFunction(_ tweetId: String) -> X.Path.Users.Item.Likes.Item { .init(contract: contract, id: id, tweetId: tweetId) }
                public func create(tweetId: String) async throws(X.Failure) -> X.LikePostResponse {
                    try await self.contract.users.likes.create(id: self.id, X.API.Users.Likes.Request.Create(tweetId: tweetId)).body
                }
                public func createReply(tweetId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Likes.Reply.CreateHeaders, X.LikePostResponse> {
                    try await self.contract.users.likes.create(id: self.id, X.API.Users.Likes.Request.Create(tweetId: tweetId))
                }

                public struct Item: Sendable {
                    let contract: X.API
                    let id: String
                    let tweetId: String
                    public func delete() async throws(X.Failure) -> X.UnlikePostResponse { try await self.contract.users.likes.delete(id: self.id, tweetId: self.tweetId).body }
                    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Likes.Reply.DeleteHeaders, X.UnlikePostResponse> {
                        try await self.contract.users.likes.delete(id: self.id, tweetId: self.tweetId)
                    }
                }
            }

            public struct ListMemberships: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    listFields: X.Joined<X.API.Users.ListMemberships.Request.GetQuery.ListFields>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.Users.ListMemberships.Request.GetQuery.UserFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersListMembershipsResponse {
                    try await self.contract.users.listMemberships.get(
                        id: self.id,
                        X.API.Users.ListMemberships.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, listFields: listFields, expansions: expansions, userFields: userFields)
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    listFields: X.Joined<X.API.Users.ListMemberships.Request.GetQuery.ListFields>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.Users.ListMemberships.Request.GetQuery.UserFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.ListMemberships.Reply.GetHeaders, X.GetUsersListMembershipsResponse> {
                    try await self.contract.users.listMemberships.get(
                        id: self.id,
                        X.API.Users.ListMemberships.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, listFields: listFields, expansions: expansions, userFields: userFields)
                    )
                }
            }

            public struct Mentions: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    sinceId: String? = nil,
                    untilId: String? = nil,
                    postFields: X.Joined<X.API.Users.Mentions.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Users.Mentions.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Users.Mentions.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Users.Mentions.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Users.Mentions.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Users.Mentions.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersMentionsResponse {
                    try await self.contract.users.mentions.get(
                        id: self.id,
                        X.API.Users.Mentions.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            startTime: startTime,
                            endTime: endTime,
                            sinceId: sinceId,
                            untilId: untilId,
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
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    sinceId: String? = nil,
                    untilId: String? = nil,
                    postFields: X.Joined<X.API.Users.Mentions.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Users.Mentions.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Users.Mentions.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Users.Mentions.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Users.Mentions.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Users.Mentions.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Mentions.Reply.GetHeaders, X.GetUsersMentionsResponse> {
                    try await self.contract.users.mentions.get(
                        id: self.id,
                        X.API.Users.Mentions.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            startTime: startTime,
                            endTime: endTime,
                            sinceId: sinceId,
                            untilId: untilId,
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

            public struct Muting: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Muting.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Muting.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Muting.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersMutingResponse {
                    try await self.contract.users.muting.get(
                        id: self.id,
                        X.API.Users.Muting.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    ).body
                }
                public func create(targetUserId: String) async throws(X.Failure) -> X.MuteUserResponse {
                    try await self.contract.users.muting.create(id: self.id, X.API.Users.Muting.Request.Create(targetUserId: targetUserId)).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Users.Muting.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Users.Muting.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Users.Muting.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Muting.Reply.GetHeaders, X.GetUsersMutingResponse> {
                    try await self.contract.users.muting.get(
                        id: self.id,
                        X.API.Users.Muting.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    )
                }
                public func createReply(targetUserId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Muting.Reply.CreateHeaders, X.MuteUserResponse> {
                    try await self.contract.users.muting.create(id: self.id, X.API.Users.Muting.Request.Create(targetUserId: targetUserId))
                }
            }

            public struct OwnedLists: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    listFields: X.Joined<X.API.Users.OwnedLists.Request.GetQuery.ListFields>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.Users.OwnedLists.Request.GetQuery.UserFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersOwnedListsResponse {
                    try await self.contract.users.ownedLists.get(
                        id: self.id,
                        X.API.Users.OwnedLists.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, listFields: listFields, expansions: expansions, userFields: userFields)
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    listFields: X.Joined<X.API.Users.OwnedLists.Request.GetQuery.ListFields>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.Users.OwnedLists.Request.GetQuery.UserFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.OwnedLists.Reply.GetHeaders, X.GetUsersOwnedListsResponse> {
                    try await self.contract.users.ownedLists.get(
                        id: self.id,
                        X.API.Users.OwnedLists.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, listFields: listFields, expansions: expansions, userFields: userFields)
                    )
                }
            }

            public struct PinnedLists: Sendable {
                let contract: X.API
                let id: String
                public func callAsFunction(_ listId: String) -> X.Path.Users.Item.PinnedLists.Item { .init(contract: contract, id: id, listId: listId) }
                public func get(
                    listFields: X.Joined<X.API.Users.PinnedLists.Request.GetQuery.ListFields>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.Users.PinnedLists.Request.GetQuery.UserFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersPinnedListsResponse {
                    try await self.contract.users.pinnedLists.get(id: self.id, X.API.Users.PinnedLists.Request.GetQuery(listFields: listFields, expansions: expansions, userFields: userFields)).body
                }
                public func create(listId: String) async throws(X.Failure) -> X.PinListResponse {
                    try await self.contract.users.pinnedLists.create(id: self.id, X.API.Users.PinnedLists.Request.Create(listId: listId)).body
                }
                public func getReply(
                    listFields: X.Joined<X.API.Users.PinnedLists.Request.GetQuery.ListFields>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.Users.PinnedLists.Request.GetQuery.UserFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.PinnedLists.Reply.GetHeaders, X.GetUsersPinnedListsResponse> {
                    try await self.contract.users.pinnedLists.get(id: self.id, X.API.Users.PinnedLists.Request.GetQuery(listFields: listFields, expansions: expansions, userFields: userFields))
                }
                public func createReply(listId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.PinnedLists.Reply.CreateHeaders, X.PinListResponse> {
                    try await self.contract.users.pinnedLists.create(id: self.id, X.API.Users.PinnedLists.Request.Create(listId: listId))
                }

                public struct Item: Sendable {
                    let contract: X.API
                    let id: String
                    let listId: String
                    public func delete() async throws(X.Failure) -> X.UnpinListResponse { try await self.contract.users.pinnedLists.delete(id: self.id, listId: self.listId).body }
                    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.PinnedLists.Reply.DeleteHeaders, X.UnpinListResponse> {
                        try await self.contract.users.pinnedLists.delete(id: self.id, listId: self.listId)
                    }
                }
            }

            public struct Retweets: Sendable {
                let contract: X.API
                let id: String
                public func create(tweetId: String) async throws(X.Failure) -> X.RepostPostResponse {
                    try await self.contract.users.retweets.create(id: self.id, X.API.Users.Retweets.Request.Create(tweetId: tweetId)).body
                }
                public func createReply(tweetId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Retweets.Reply.CreateHeaders, X.RepostPostResponse> {
                    try await self.contract.users.retweets.create(id: self.id, X.API.Users.Retweets.Request.Create(tweetId: tweetId))
                }
            }

            public struct Sources: Sendable {
                let contract: X.API
                let id: String
                public func get() async throws(X.Failure) -> X.ListUserSourcesResponse { try await self.contract.users.sources.get(id: self.id).body }
                public func create(name: String, region: String? = nil) async throws(X.Failure) -> X.CreateUserSourceResponse {
                    try await self.contract.users.sources.create(id: self.id, X.API.Users.Sources.Request.Create(name: name, region: region)).body
                }
                public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Sources.Reply.GetIdHeaders, X.ListUserSourcesResponse> {
                    try await self.contract.users.sources.get(id: self.id)
                }
                public func createReply(name: String, region: String? = nil) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Sources.Reply.CreateHeaders, X.CreateUserSourceResponse> {
                    try await self.contract.users.sources.create(id: self.id, X.API.Users.Sources.Request.Create(name: name, region: region))
                }
            }

            public struct Timelines: Sendable {
                let contract: X.API
                let id: String
                public var reverseChronological: X.Path.Users.Item.Timelines.ReverseChronological { .init(contract: contract, id: id) }

                public struct ReverseChronological: Sendable {
                    let contract: X.API
                    let id: String
                    public func get(
                        maxResults: Int64? = nil,
                        paginationToken: String? = nil,
                        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                        sinceId: String? = nil,
                        untilId: String? = nil,
                        exclude: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.Exclude>? = nil,
                        postFields: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.PostFields>? = nil,
                        expansions: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.Expansions>? = nil,
                        userFields: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.UserFields>? = nil,
                        mediaFields: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.MediaFields>? = nil,
                        pollFields: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.PollFields>? = nil,
                        placeFields: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.PlaceFields>? = nil
                    ) async throws(X.Failure) -> X.GetUsersTimelineResponse {
                        try await self.contract.users.timelines.reverseChronological.get(
                            id: self.id,
                            X.API.Users.Timelines.ReverseChronological.Request.GetQuery(
                                maxResults: maxResults,
                                paginationToken: paginationToken,
                                startTime: startTime,
                                endTime: endTime,
                                sinceId: sinceId,
                                untilId: untilId,
                                exclude: exclude,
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
                        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                        sinceId: String? = nil,
                        untilId: String? = nil,
                        exclude: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.Exclude>? = nil,
                        postFields: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.PostFields>? = nil,
                        expansions: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.Expansions>? = nil,
                        userFields: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.UserFields>? = nil,
                        mediaFields: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.MediaFields>? = nil,
                        pollFields: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.PollFields>? = nil,
                        placeFields: X.Joined<X.API.Users.Timelines.ReverseChronological.Request.GetQuery.PlaceFields>? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Timelines.ReverseChronological.Reply.GetHeaders, X.GetUsersTimelineResponse> {
                        try await self.contract.users.timelines.reverseChronological.get(
                            id: self.id,
                            X.API.Users.Timelines.ReverseChronological.Request.GetQuery(
                                maxResults: maxResults,
                                paginationToken: paginationToken,
                                startTime: startTime,
                                endTime: endTime,
                                sinceId: sinceId,
                                untilId: untilId,
                                exclude: exclude,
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

            public struct Tweets: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    sinceId: String? = nil,
                    untilId: String? = nil,
                    exclude: X.Joined<X.API.Users.Tweets.Request.GetQuery.Exclude>? = nil,
                    postFields: X.Joined<X.API.Users.Tweets.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Users.Tweets.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Users.Tweets.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Users.Tweets.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Users.Tweets.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Users.Tweets.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> X.GetUsersPostsResponse {
                    try await self.contract.users.tweets.get(
                        id: self.id,
                        X.API.Users.Tweets.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            startTime: startTime,
                            endTime: endTime,
                            sinceId: sinceId,
                            untilId: untilId,
                            exclude: exclude,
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
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    sinceId: String? = nil,
                    untilId: String? = nil,
                    exclude: X.Joined<X.API.Users.Tweets.Request.GetQuery.Exclude>? = nil,
                    postFields: X.Joined<X.API.Users.Tweets.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Users.Tweets.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Users.Tweets.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Users.Tweets.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Users.Tweets.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Users.Tweets.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Tweets.Reply.GetHeaders, X.GetUsersPostsResponse> {
                    try await self.contract.users.tweets.get(
                        id: self.id,
                        X.API.Users.Tweets.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            startTime: startTime,
                            endTime: endTime,
                            sinceId: sinceId,
                            untilId: untilId,
                            exclude: exclude,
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

            public struct Broadcast: Sendable {
                let contract: X.API
                let id: String
                let broadcastId: String
                public var state: X.Path.Users.Item.Broadcast.State { .init(contract: contract, id: id, broadcastId: broadcastId) }
                public func get() async throws(X.Failure) -> X.GetUserBroadcastResponse { try await self.contract.users.broadcasts.get(id: self.id, broadcastId: self.broadcastId).body }
                public func delete() async throws(X.Failure) -> X.DeleteUserBroadcastResponse { try await self.contract.users.broadcasts.delete(id: self.id, broadcastId: self.broadcastId).body }
                public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Broadcasts.Reply.GetIdBroadcastIdHeaders, X.GetUserBroadcastResponse> {
                    try await self.contract.users.broadcasts.get(id: self.id, broadcastId: self.broadcastId)
                }
                public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Broadcasts.Reply.DeleteHeaders, X.DeleteUserBroadcastResponse> {
                    try await self.contract.users.broadcasts.delete(id: self.id, broadcastId: self.broadcastId)
                }

                public struct State: Sendable {
                    let contract: X.API
                    let id: String
                    let broadcastId: String
                    public func replace(
                        state: String,
                        chatOption: X.API.Users.Broadcasts.State.Request.Replace.ChatOption? = nil,
                        locale: String? = nil,
                        shouldNotTweet: X.API.Users.Broadcasts.State.Request.Replace.ShouldNotTweet? = nil,
                        title: String? = nil
                    ) async throws(X.Failure) -> X.UpdateUserBroadcastStateResponse {
                        try await self.contract.users.broadcasts.state.replace(
                            id: self.id,
                            broadcastId: self.broadcastId,
                            X.API.Users.Broadcasts.State.Request.Replace(state: state, chatOption: chatOption, locale: locale, shouldNotTweet: shouldNotTweet, title: title)
                        ).body
                    }
                    public func replaceReply(
                        state: String,
                        chatOption: X.API.Users.Broadcasts.State.Request.Replace.ChatOption? = nil,
                        locale: String? = nil,
                        shouldNotTweet: X.API.Users.Broadcasts.State.Request.Replace.ShouldNotTweet? = nil,
                        title: String? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Broadcasts.State.Reply.ReplaceHeaders, X.UpdateUserBroadcastStateResponse> {
                        try await self.contract.users.broadcasts.state.replace(
                            id: self.id,
                            broadcastId: self.broadcastId,
                            X.API.Users.Broadcasts.State.Request.Replace(state: state, chatOption: chatOption, locale: locale, shouldNotTweet: shouldNotTweet, title: title)
                        )
                    }
                }
            }

            public struct SourceTweet: Sendable {
                let contract: X.API
                let id: String
                let sourceTweetId: String
                public func delete() async throws(X.Failure) -> X.UnrepostPostResponse { try await self.contract.users.retweets.delete(id: self.id, sourceTweetId: self.sourceTweetId).body }
                public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Retweets.Reply.DeleteHeaders, X.UnrepostPostResponse> {
                    try await self.contract.users.retweets.delete(id: self.id, sourceTweetId: self.sourceTweetId)
                }
            }

            public struct Source: Sendable {
                let contract: X.API
                let id: String
                let sourceId: String
                public func get() async throws(X.Failure) -> X.GetUserSourceResponse { try await self.contract.users.sources.get(id: self.id, sourceId: self.sourceId).body }
                public func replace(name: String) async throws(X.Failure) -> X.UpdateUserSourceResponse {
                    try await self.contract.users.sources.replace(id: self.id, sourceId: self.sourceId, X.API.Users.Sources.Request.Replace(name: name)).body
                }
                public func delete() async throws(X.Failure) -> X.DeleteUserSourceResponse { try await self.contract.users.sources.delete(id: self.id, sourceId: self.sourceId).body }
                public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Sources.Reply.GetIdSourceIdHeaders, X.GetUserSourceResponse> {
                    try await self.contract.users.sources.get(id: self.id, sourceId: self.sourceId)
                }
                public func replaceReply(name: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Sources.Reply.ReplaceHeaders, X.UpdateUserSourceResponse> {
                    try await self.contract.users.sources.replace(id: self.id, sourceId: self.sourceId, X.API.Users.Sources.Request.Replace(name: name))
                }
                public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Sources.Reply.DeleteHeaders, X.DeleteUserSourceResponse> {
                    try await self.contract.users.sources.delete(id: self.id, sourceId: self.sourceId)
                }
            }
        }
    }
}

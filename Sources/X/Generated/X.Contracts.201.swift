public import Form
public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Lists: Sendable {
        let contract: X.API
        public func callAsFunction(_ id: String) -> X.Path.Lists.Item { .init(contract: contract, id: id) }
        public func create(name: String, description: String? = nil, private: Bool? = nil) async throws(X.Failure) -> X.CreateListsResponse {
            try await self.contract.lists.create(X.API.Lists.Request.Create(name: name, description: description, private: `private`)).body
        }
        public func createReply(name: String, description: String? = nil, private: Bool? = nil) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Lists.Reply.CreateHeaders, X.CreateListsResponse> {
            try await self.contract.lists.create(X.API.Lists.Request.Create(name: name, description: description, private: `private`))
        }

        public struct Item: Sendable {
            let contract: X.API
            let id: String
            public var followers: X.Path.Lists.Item.Followers { .init(contract: contract, id: id) }
            public var members: X.Path.Lists.Item.Members { .init(contract: contract, id: id) }
            public var tweets: X.Path.Lists.Item.Tweets { .init(contract: contract, id: id) }
            public func user(_ userId: String) -> X.Path.Lists.Item.User { .init(contract: contract, id: id, userId: userId) }
            public func get(
                listFields: X.Joined<X.API.Lists.Request.GetQuery.ListFields>? = nil,
                expansions: X.Joined<String>? = nil,
                userFields: X.Joined<X.API.Lists.Request.GetQuery.UserFields>? = nil
            ) async throws(X.Failure) -> X.GetListsByIdResponse {
                try await self.contract.lists.get(id: self.id, X.API.Lists.Request.GetQuery(listFields: listFields, expansions: expansions, userFields: userFields)).body
            }
            public func replace(description: String? = nil, name: String? = nil, private: Bool? = nil) async throws(X.Failure) -> X.UpdateListsResponse {
                try await self.contract.lists.replace(id: self.id, X.API.Lists.Request.Replace(description: description, name: name, private: `private`)).body
            }
            public func delete() async throws(X.Failure) -> X.DeleteListsResponse { try await self.contract.lists.delete(id: self.id).body }
            public func getReply(
                listFields: X.Joined<X.API.Lists.Request.GetQuery.ListFields>? = nil,
                expansions: X.Joined<String>? = nil,
                userFields: X.Joined<X.API.Lists.Request.GetQuery.UserFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Lists.Reply.GetHeaders, X.GetListsByIdResponse> {
                try await self.contract.lists.get(id: self.id, X.API.Lists.Request.GetQuery(listFields: listFields, expansions: expansions, userFields: userFields))
            }
            public func replaceReply(
                description: String? = nil,
                name: String? = nil,
                private: Bool? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Lists.Reply.ReplaceHeaders, X.UpdateListsResponse> {
                try await self.contract.lists.replace(id: self.id, X.API.Lists.Request.Replace(description: description, name: name, private: `private`))
            }
            public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Lists.Reply.DeleteHeaders, X.DeleteListsResponse> { try await self.contract.lists.delete(id: self.id) }

            public struct Followers: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Lists.Followers.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Lists.Followers.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Lists.Followers.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> X.GetListsFollowersResponse {
                    try await self.contract.lists.followers.get(
                        id: self.id,
                        X.API.Lists.Followers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Lists.Followers.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Lists.Followers.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Lists.Followers.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Lists.Followers.Reply.GetHeaders, X.GetListsFollowersResponse> {
                    try await self.contract.lists.followers.get(
                        id: self.id,
                        X.API.Lists.Followers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    )
                }
            }

            public struct Members: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Lists.Members.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Lists.Members.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Lists.Members.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> X.GetListsMembersResponse {
                    try await self.contract.lists.members.get(
                        id: self.id,
                        X.API.Lists.Members.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    ).body
                }
                public func create(userId: String) async throws(X.Failure) -> X.AddListsMemberResponse {
                    try await self.contract.lists.members.create(id: self.id, X.API.Lists.Members.Request.Create(userId: userId)).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Lists.Members.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Lists.Members.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Lists.Members.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Lists.Members.Reply.GetHeaders, X.GetListsMembersResponse> {
                    try await self.contract.lists.members.get(
                        id: self.id,
                        X.API.Lists.Members.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    )
                }
                public func createReply(userId: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Lists.Members.Reply.CreateHeaders, X.AddListsMemberResponse> {
                    try await self.contract.lists.members.create(id: self.id, X.API.Lists.Members.Request.Create(userId: userId))
                }
            }

            public struct Tweets: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    postFields: X.Joined<X.API.Lists.Tweets.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Lists.Tweets.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Lists.Tweets.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Lists.Tweets.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Lists.Tweets.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Lists.Tweets.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> X.GetListsPostsResponse {
                    try await self.contract.lists.tweets.get(
                        id: self.id,
                        X.API.Lists.Tweets.Request.GetQuery(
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
                    postFields: X.Joined<X.API.Lists.Tweets.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Lists.Tweets.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Lists.Tweets.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Lists.Tweets.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Lists.Tweets.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Lists.Tweets.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Lists.Tweets.Reply.GetHeaders, X.GetListsPostsResponse> {
                    try await self.contract.lists.tweets.get(
                        id: self.id,
                        X.API.Lists.Tweets.Request.GetQuery(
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

            public struct User: Sendable {
                let contract: X.API
                let id: String
                let userId: String
                public func delete() async throws(X.Failure) -> X.RemoveListsMemberByUserIdResponse { try await self.contract.lists.members.delete(id: self.id, userId: self.userId).body }
                public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Lists.Members.Reply.DeleteHeaders, X.RemoveListsMemberByUserIdResponse> {
                    try await self.contract.lists.members.delete(id: self.id, userId: self.userId)
                }
            }
        }
    }
}

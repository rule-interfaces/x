public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Bots: Sendable {
        let contract: X.API
        public func callAsFunction(_ id: String) -> X.Path.Bots.Item { .init(contract: contract, id: id) }
        public func get(
            userFields: X.Joined<X.API.Bots.Request.GetQuery.UserFields>? = nil,
            expansions: X.Joined<X.API.Bots.Request.GetQuery.Expansions>? = nil,
            postFields: X.Joined<X.API.Bots.Request.GetQuery.PostFields>? = nil
        ) async throws(X.Failure) -> X.GetBotsResponse { try await self.contract.bots.get(X.API.Bots.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields)).body }
        public func create(handle: String, displayName: String? = nil, orgOnly: Bool? = nil, scopes: [String]? = nil) async throws(X.Failure) -> X.CreateBotResponse {
            try await self.contract.bots.create(X.API.Bots.Request.Create(handle: handle, displayName: displayName, orgOnly: orgOnly, scopes: scopes)).body
        }
        public func getReply(
            userFields: X.Joined<X.API.Bots.Request.GetQuery.UserFields>? = nil,
            expansions: X.Joined<X.API.Bots.Request.GetQuery.Expansions>? = nil,
            postFields: X.Joined<X.API.Bots.Request.GetQuery.PostFields>? = nil
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Bots.Reply.GetHeaders, X.GetBotsResponse> {
            try await self.contract.bots.get(X.API.Bots.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields))
        }
        public func createReply(
            handle: String,
            displayName: String? = nil,
            orgOnly: Bool? = nil,
            scopes: [String]? = nil
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Bots.Reply.CreateHeaders, X.CreateBotResponse> {
            try await self.contract.bots.create(X.API.Bots.Request.Create(handle: handle, displayName: displayName, orgOnly: orgOnly, scopes: scopes))
        }

        public struct Item: Sendable {
            let contract: X.API
            let id: String
            public var token: X.Path.Bots.Item.Token { .init(contract: contract, id: id) }
            public func replace(displayName: String? = nil, dmPermission: X.API.Bots.Request.Replace.DmPermission? = nil, handle: String? = nil) async throws(X.Failure) -> X.UpdateBotResponse {
                try await self.contract.bots.replace(id: self.id, X.API.Bots.Request.Replace(displayName: displayName, dmPermission: dmPermission, handle: handle)).body
            }
            public func delete() async throws(X.Failure) -> X.DeleteBotResponse { try await self.contract.bots.delete(id: self.id).body }
            public func replaceReply(
                displayName: String? = nil,
                dmPermission: X.API.Bots.Request.Replace.DmPermission? = nil,
                handle: String? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Bots.Reply.ReplaceHeaders, X.UpdateBotResponse> {
                try await self.contract.bots.replace(id: self.id, X.API.Bots.Request.Replace(displayName: displayName, dmPermission: dmPermission, handle: handle))
            }
            public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Bots.Reply.DeleteHeaders, X.DeleteBotResponse> { try await self.contract.bots.delete(id: self.id) }

            public struct Token: Sendable {
                let contract: X.API
                let id: String
                public func create(scopes: [String]? = nil) async throws(X.Failure) -> X.RotateBotTokenResponse {
                    try await self.contract.bots.token.create(id: self.id, X.API.Bots.Token.Request.Create(scopes: scopes)).body
                }
                public func delete() async throws(X.Failure) -> X.RevokeBotTokenResponse { try await self.contract.bots.token.delete(id: self.id).body }
                public func createReply(scopes: [String]? = nil) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Bots.Token.Reply.CreateHeaders, X.RotateBotTokenResponse> {
                    try await self.contract.bots.token.create(id: self.id, X.API.Bots.Token.Request.Create(scopes: scopes))
                }
                public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Bots.Token.Reply.DeleteHeaders, X.RevokeBotTokenResponse> {
                    try await self.contract.bots.token.delete(id: self.id)
                }
            }
        }
    }
}

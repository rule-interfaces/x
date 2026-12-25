public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct SourceUser: Sendable {
        let contract: X.API
        let sourceUserId: String
        public var blocking: X.Path.SourceUser.Blocking { .init(contract: contract, sourceUserId: sourceUserId) }
        public var following: X.Path.SourceUser.Following { .init(contract: contract, sourceUserId: sourceUserId) }
        public var muting: X.Path.SourceUser.Muting { .init(contract: contract, sourceUserId: sourceUserId) }

        public struct Blocking: Sendable {
            let contract: X.API
            let sourceUserId: String
            public func callAsFunction(_ targetUserId: String) -> X.Path.SourceUser.Blocking.Item { .init(contract: contract, sourceUserId: sourceUserId, targetUserId: targetUserId) }

            public struct Item: Sendable {
                let contract: X.API
                let sourceUserId: String
                let targetUserId: String
                public func delete() async throws(X.Failure) -> X.UsersIdUnblockResponse {
                    try await self.contract.users.blocking.delete(sourceUserId: self.sourceUserId, targetUserId: self.targetUserId).body
                }
                public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Blocking.Reply.DeleteHeaders, X.UsersIdUnblockResponse> {
                    try await self.contract.users.blocking.delete(sourceUserId: self.sourceUserId, targetUserId: self.targetUserId)
                }
            }
        }

        public struct Following: Sendable {
            let contract: X.API
            let sourceUserId: String
            public func callAsFunction(_ targetUserId: String) -> X.Path.SourceUser.Following.Item { .init(contract: contract, sourceUserId: sourceUserId, targetUserId: targetUserId) }

            public struct Item: Sendable {
                let contract: X.API
                let sourceUserId: String
                let targetUserId: String
                public func delete() async throws(X.Failure) -> X.UnfollowUserResponse {
                    try await self.contract.users.following.delete(sourceUserId: self.sourceUserId, targetUserId: self.targetUserId).body
                }
                public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Following.Reply.DeleteHeaders, X.UnfollowUserResponse> {
                    try await self.contract.users.following.delete(sourceUserId: self.sourceUserId, targetUserId: self.targetUserId)
                }
            }
        }

        public struct Muting: Sendable {
            let contract: X.API
            let sourceUserId: String
            public func callAsFunction(_ targetUserId: String) -> X.Path.SourceUser.Muting.Item { .init(contract: contract, sourceUserId: sourceUserId, targetUserId: targetUserId) }

            public struct Item: Sendable {
                let contract: X.API
                let sourceUserId: String
                let targetUserId: String
                public func delete() async throws(X.Failure) -> X.UnmuteUserResponse {
                    try await self.contract.users.muting.delete(sourceUserId: self.sourceUserId, targetUserId: self.targetUserId).body
                }
                public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Users.Muting.Reply.DeleteHeaders, X.UnmuteUserResponse> {
                    try await self.contract.users.muting.delete(sourceUserId: self.sourceUserId, targetUserId: self.targetUserId)
                }
            }
        }
    }
}

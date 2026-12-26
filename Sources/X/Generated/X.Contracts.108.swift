public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Lists.Item {
    public struct User: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let userId: String
    }
}

extension X.Path.Lists.Item {
    public func user(_ userId: String) -> X.Path.Lists.Item.User { .init(contract: contract, id: id, userId: userId) }
}

extension X.Path.Lists.Item.User {
    public func delete() async throws(X.Failure) -> X.RemoveListsMemberByUserIdResponse { try await self.contract.lists.members.delete(id: self.id, userId: self.userId).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Lists.Members.Reply.DeleteHeaders, X.RemoveListsMemberByUserIdResponse> {
        try await self.contract.lists.members.delete(id: self.id, userId: self.userId)
    }
}

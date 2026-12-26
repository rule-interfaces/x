public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Lists {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Lists {
    public func callAsFunction(_ id: String) -> X.Path.Lists.Item { .init(contract: contract, id: id) }
}

extension X.Path.Lists.Item {
    public func get(
        listFields: X.Joined<XContracts2.Lists.Request.GetQuery.ListFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts2.Lists.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> X.GetListsByIdResponse {
        try await self.contract.lists.get(id: self.id, XContracts2.Lists.Request.GetQuery(listFields: listFields, expansions: expansions, userFields: userFields)).body
    }

    public func replace(description: String? = nil, name: String? = nil, private: Bool? = nil) async throws(X.Failure) -> X.UpdateListsResponse {
        try await self.contract.lists.replace(id: self.id, XContracts2.Lists.Request.Replace(description: description, name: name, private: `private`)).body
    }

    public func delete() async throws(X.Failure) -> X.DeleteListsResponse { try await self.contract.lists.delete(id: self.id).body }

    public func getReply(
        listFields: X.Joined<XContracts2.Lists.Request.GetQuery.ListFields>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts2.Lists.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Lists.Reply.GetHeaders, X.GetListsByIdResponse> {
        try await self.contract.lists.get(id: self.id, XContracts2.Lists.Request.GetQuery(listFields: listFields, expansions: expansions, userFields: userFields))
    }

    public func replaceReply(
        description: String? = nil,
        name: String? = nil,
        private: Bool? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Lists.Reply.ReplaceHeaders, X.UpdateListsResponse> {
        try await self.contract.lists.replace(id: self.id, XContracts2.Lists.Request.Replace(description: description, name: name, private: `private`))
    }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Lists.Reply.DeleteHeaders, X.DeleteListsResponse> { try await self.contract.lists.delete(id: self.id) }
}

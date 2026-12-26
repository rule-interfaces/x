public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Media.Amplify.Program {
    public struct Posts: Sendable {
        package let contract: XContracts.API
        package let programId: String
    }
}

extension X.Path.Media.Amplify.Program {
    public var posts: X.Path.Media.Amplify.Program.Posts { .init(contract: contract, programId: programId) }
}

extension X.Path.Media.Amplify.Program.Posts {
    public func get() async throws(X.Failure) -> X.GetAmplifyProgramPostsResponse { try await self.contract.media.amplify.programs.posts.get(programId: self.programId).body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Amplify.Programs.Posts.Reply.GetHeaders, X.GetAmplifyProgramPostsResponse> {
        try await self.contract.media.amplify.programs.posts.get(programId: self.programId)
    }
}

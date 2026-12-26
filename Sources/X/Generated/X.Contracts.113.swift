public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Media.Amplify {
    public struct Program: Sendable {
        package let contract: XContracts.API
        package let programId: String
    }
}

extension X.Path.Media.Amplify {
    public func program(_ programId: String) -> X.Path.Media.Amplify.Program { .init(contract: contract, programId: programId) }
}

extension X.Path.Media.Amplify.Program {
    public func get() async throws(X.Failure) -> X.GetAmplifyProgramResponse { try await self.contract.media.amplify.programs.get(programId: self.programId).body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Amplify.Programs.Reply.GetProgramIdHeaders, X.GetAmplifyProgramResponse> {
        try await self.contract.media.amplify.programs.get(programId: self.programId)
    }
}

public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_2
public import X_Types
public import X_Types_1

extension X.Path.Media.Amplify {
    public struct Programs: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Media.Amplify {
    public var programs: X.Path.Media.Amplify.Programs { .init(contract: contract) }
}

extension X.Path.Media.Amplify.Programs {
    public func get() async throws(X.Failure) -> X.GetAmplifyProgramsResponse { try await self.contract.media.amplify.programs.get().body }

    public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.Media.Amplify.Programs.Reply.GetHeaders, X.GetAmplifyProgramsResponse> {
        try await self.contract.media.amplify.programs.get()
    }
}

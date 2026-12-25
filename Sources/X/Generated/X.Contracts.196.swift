public import Byte
public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct Compliance: Sendable {
        let contract: X.API
        public var jobs: X.Path.Compliance.Jobs { .init(contract: contract) }

        public struct Jobs: Sendable {
            let contract: X.API
            public func callAsFunction(_ id: String) -> X.Path.Compliance.Jobs.Item { .init(contract: contract, id: id) }
            public func get(
                type: X.API.Compliance.Jobs.Request.GetQueryQuery.TypeValue,
                status: X.API.Compliance.Jobs.Request.GetQueryQuery.Status? = nil,
                complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.GetQueryQuery.ComplianceJobFields>? = nil
            ) async throws(X.Failure) -> X.GetComplianceJobsResponse {
                try await self.contract.compliance.jobs.get(X.API.Compliance.Jobs.Request.GetQueryQuery(type: type, status: status, complianceJobFields: complianceJobFields)).body
            }
            public func create(_ query: X.API.Compliance.Jobs.Request.CreateQuery, _ request: X.API.Compliance.Jobs.Request.Create) async throws(X.Failure) -> X.CreateComplianceJobsResponse {
                try await self.contract.compliance.jobs.create(query, request).body
            }
            public func getReply(
                type: X.API.Compliance.Jobs.Request.GetQueryQuery.TypeValue,
                status: X.API.Compliance.Jobs.Request.GetQueryQuery.Status? = nil,
                complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.GetQueryQuery.ComplianceJobFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Compliance.Jobs.Reply.GetQueryHeaders, X.GetComplianceJobsResponse> {
                try await self.contract.compliance.jobs.get(X.API.Compliance.Jobs.Request.GetQueryQuery(type: type, status: status, complianceJobFields: complianceJobFields))
            }
            public func createReply(
                _ query: X.API.Compliance.Jobs.Request.CreateQuery,
                _ request: X.API.Compliance.Jobs.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Compliance.Jobs.Reply.CreateHeaders, X.CreateComplianceJobsResponse> {
                try await self.contract.compliance.jobs.create(query, request)
            }

            public struct Item: Sendable {
                let contract: X.API
                let id: String
                public var download: X.Path.Compliance.Jobs.Item.Download { .init(contract: contract, id: id) }
                public var upload: X.Path.Compliance.Jobs.Item.Upload { .init(contract: contract, id: id) }
                public func get(complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.GetIdQuery.ComplianceJobFields>? = nil) async throws(X.Failure) -> X.GetComplianceJobsByIdResponse {
                    try await self.contract.compliance.jobs.get(id: self.id, X.API.Compliance.Jobs.Request.GetIdQuery(complianceJobFields: complianceJobFields)).body
                }
                public func delete(complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.DeleteQuery.ComplianceJobFields>? = nil) async throws(X.Failure) -> X.DeleteComplianceJobsByIdResponse {
                    try await self.contract.compliance.jobs.delete(id: self.id, X.API.Compliance.Jobs.Request.DeleteQuery(complianceJobFields: complianceJobFields)).body
                }
                public func getReply(
                    complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.GetIdQuery.ComplianceJobFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Compliance.Jobs.Reply.GetIdHeaders, X.GetComplianceJobsByIdResponse> {
                    try await self.contract.compliance.jobs.get(id: self.id, X.API.Compliance.Jobs.Request.GetIdQuery(complianceJobFields: complianceJobFields))
                }
                public func deleteReply(
                    complianceJobFields: X.Joined<X.API.Compliance.Jobs.Request.DeleteQuery.ComplianceJobFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Compliance.Jobs.Reply.DeleteHeaders, X.DeleteComplianceJobsByIdResponse> {
                    try await self.contract.compliance.jobs.delete(id: self.id, X.API.Compliance.Jobs.Request.DeleteQuery(complianceJobFields: complianceJobFields))
                }

                public struct Download: Sendable {
                    let contract: X.API
                    let id: String
                    public func get(token: String, complianceJobFields: X.Joined<X.API.Compliance.Jobs.Download.Request.GetQuery.ComplianceJobFields>? = nil) async throws(X.Failure) -> [Byte] {
                        try await self.contract.compliance.jobs.download.get(id: self.id, X.API.Compliance.Jobs.Download.Request.GetQuery(token: token, complianceJobFields: complianceJobFields)).body
                    }
                    public func getReply(
                        token: String,
                        complianceJobFields: X.Joined<X.API.Compliance.Jobs.Download.Request.GetQuery.ComplianceJobFields>? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Compliance.Jobs.Download.Reply.GetHeaders, [Byte]> {
                        try await self.contract.compliance.jobs.download.get(id: self.id, X.API.Compliance.Jobs.Download.Request.GetQuery(token: token, complianceJobFields: complianceJobFields))
                    }
                }

                public struct Upload: Sendable {
                    let contract: X.API
                    let id: String
                    public func replace(_ query: X.API.Compliance.Jobs.Upload.Request.ReplaceQuery, _ request: [Byte]) async throws(X.Failure) -> X.UploadComplianceJobSubmissionResponse {
                        try await self.contract.compliance.jobs.upload.replace(id: self.id, query, request).body
                    }
                    public func replaceReply(
                        _ query: X.API.Compliance.Jobs.Upload.Request.ReplaceQuery,
                        _ request: [Byte]
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Compliance.Jobs.Upload.Reply.ReplaceHeaders, X.UploadComplianceJobSubmissionResponse> {
                        try await self.contract.compliance.jobs.upload.replace(id: self.id, query, request)
                    }
                }
            }
        }
    }
}

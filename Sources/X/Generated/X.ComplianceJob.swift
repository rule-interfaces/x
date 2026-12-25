public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComplianceJob: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var downloadExpiresAt: String?
        public var downloadUrl: String?
        public var id: String?
        public var name: String?
        public var resumable: Bool?
        public var status: String?
        public var type: String?
        public var uploadExpiresAt: String?
        public var uploadUrl: String?

        public init(
            createdAt: String? = nil,
            downloadExpiresAt: String? = nil,
            downloadUrl: String? = nil,
            id: String? = nil,
            name: String? = nil,
            resumable: Bool? = nil,
            status: String? = nil,
            type: String? = nil,
            uploadExpiresAt: String? = nil,
            uploadUrl: String? = nil
        ) {
            self.createdAt = createdAt
            self.downloadExpiresAt = downloadExpiresAt
            self.downloadUrl = downloadUrl
            self.id = id
            self.name = name
            self.resumable = resumable
            self.status = status
            self.type = type
            self.uploadExpiresAt = uploadExpiresAt
            self.uploadUrl = uploadUrl
        }
    }
}

public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectMessagesByParticipantIdAttachments: Hashable, Sendable, JSON.Coded {
        public var mediaId: String

        public init(mediaId: String) {
            self.mediaId = mediaId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectMessagesByParticipantIdResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateDirectMessagesByParticipantIdResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateDirectMessagesByParticipantIdResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

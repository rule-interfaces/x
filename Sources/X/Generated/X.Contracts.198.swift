public import Byte
public import Form
public import HTTP
public import HTTP_Router_Reply

extension X.Path {
    public struct DmConversations: Sendable {
        let contract: X.API
        public var media: X.Path.DmConversations.Media { .init(contract: contract) }
        public var with: X.Path.DmConversations.With { .init(contract: contract) }
        public func resource(_ dmId: String, _ mediaId: String, _ resourceId: String) -> X.Path.DmConversations.Resource {
            .init(contract: contract, dmId: dmId, mediaId: mediaId, resourceId: resourceId)
        }
        public func participant(_ participantId: String) -> X.Path.DmConversations.Participant { .init(contract: contract, participantId: participantId) }
        public func callAsFunction(_ id: String) -> X.Path.DmConversations.Item { .init(contract: contract, id: id) }
        public func create(message: X.CreateDirectMessagesConversationMessage, participantIds: [String]) async throws(X.Failure) -> X.CreateDirectMessagesConversationResponse {
            try await self.contract.dmConversations.create(X.API.DmConversations.Request.Create(message: message, participantIds: participantIds)).body
        }
        public func createReply(
            message: X.CreateDirectMessagesConversationMessage,
            participantIds: [String]
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmConversations.Reply.CreateHeaders, X.CreateDirectMessagesConversationResponse> {
            try await self.contract.dmConversations.create(X.API.DmConversations.Request.Create(message: message, participantIds: participantIds))
        }

        public struct Media: Sendable {
            let contract: X.API
        }

        public struct With: Sendable {
            let contract: X.API
        }

        public struct Resource: Sendable {
            let contract: X.API
            let dmId: String
            let mediaId: String
            let resourceId: String
            public func get() async throws(X.Failure) -> [Byte] { try await self.contract.dmConversations.media.get(dmId: self.dmId, mediaId: self.mediaId, resourceId: self.resourceId).body }
            public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmConversations.Media.Reply.GetHeaders, [Byte]> {
                try await self.contract.dmConversations.media.get(dmId: self.dmId, mediaId: self.mediaId, resourceId: self.resourceId)
            }
        }

        public struct Participant: Sendable {
            let contract: X.API
            let participantId: String
            public var dmEvents: X.Path.DmConversations.Participant.DmEvents { .init(contract: contract, participantId: participantId) }
            public func messages(attachments: [X.CreateDirectMessagesByParticipantIdAttachments]? = nil, text: String? = nil) async throws(X.Failure) -> X.CreateDirectMessagesByParticipantIdResponse {
                try await self.contract.dmConversations.with.messages(participantId: self.participantId, X.API.DmConversations.With.Request.Messages(attachments: attachments, text: text)).body
            }
            public func messagesReply(
                attachments: [X.CreateDirectMessagesByParticipantIdAttachments]? = nil,
                text: String? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmConversations.With.Reply.MessagesHeaders, X.CreateDirectMessagesByParticipantIdResponse> {
                try await self.contract.dmConversations.with.messages(participantId: self.participantId, X.API.DmConversations.With.Request.Messages(attachments: attachments, text: text))
            }

            public struct DmEvents: Sendable {
                let contract: X.API
                let participantId: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    eventTypes: X.Joined<X.API.DmConversations.With.DmEvents.Request.GetQuery.EventTypes>? = nil,
                    dmEventFields: X.Joined<X.API.DmConversations.With.DmEvents.Request.GetQuery.DmEventFields>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.DmConversations.With.DmEvents.Request.GetQuery.UserFields>? = nil,
                    postFields: X.Joined<X.API.DmConversations.With.DmEvents.Request.GetQuery.PostFields>? = nil,
                    mediaFields: X.Joined<X.API.DmConversations.With.DmEvents.Request.GetQuery.MediaFields>? = nil
                ) async throws(X.Failure) -> X.GetDirectMessagesEventsByParticipantIdResponse {
                    try await self.contract.dmConversations.with.dmEvents.get(
                        participantId: self.participantId,
                        X.API.DmConversations.With.DmEvents.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            eventTypes: eventTypes,
                            dmEventFields: dmEventFields,
                            expansions: expansions,
                            userFields: userFields,
                            postFields: postFields,
                            mediaFields: mediaFields
                        )
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    eventTypes: X.Joined<X.API.DmConversations.With.DmEvents.Request.GetQuery.EventTypes>? = nil,
                    dmEventFields: X.Joined<X.API.DmConversations.With.DmEvents.Request.GetQuery.DmEventFields>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.DmConversations.With.DmEvents.Request.GetQuery.UserFields>? = nil,
                    postFields: X.Joined<X.API.DmConversations.With.DmEvents.Request.GetQuery.PostFields>? = nil,
                    mediaFields: X.Joined<X.API.DmConversations.With.DmEvents.Request.GetQuery.MediaFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmConversations.With.DmEvents.Reply.GetHeaders, X.GetDirectMessagesEventsByParticipantIdResponse> {
                    try await self.contract.dmConversations.with.dmEvents.get(
                        participantId: self.participantId,
                        X.API.DmConversations.With.DmEvents.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            eventTypes: eventTypes,
                            dmEventFields: dmEventFields,
                            expansions: expansions,
                            userFields: userFields,
                            postFields: postFields,
                            mediaFields: mediaFields
                        )
                    )
                }
            }
        }

        public struct Item: Sendable {
            let contract: X.API
            let id: String
            public var dmEvents: X.Path.DmConversations.Item.DmEvents { .init(contract: contract, id: id) }

            public struct DmEvents: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    eventTypes: X.Joined<X.API.DmConversations.DmEvents.Request.GetQuery.EventTypes>? = nil,
                    dmEventFields: X.Joined<X.API.DmConversations.DmEvents.Request.GetQuery.DmEventFields>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.DmConversations.DmEvents.Request.GetQuery.UserFields>? = nil,
                    postFields: X.Joined<X.API.DmConversations.DmEvents.Request.GetQuery.PostFields>? = nil,
                    mediaFields: X.Joined<X.API.DmConversations.DmEvents.Request.GetQuery.MediaFields>? = nil
                ) async throws(X.Failure) -> X.GetDirectMessagesEventsByConversationIdResponse {
                    try await self.contract.dmConversations.dmEvents.get(
                        id: self.id,
                        X.API.DmConversations.DmEvents.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            eventTypes: eventTypes,
                            dmEventFields: dmEventFields,
                            expansions: expansions,
                            userFields: userFields,
                            postFields: postFields,
                            mediaFields: mediaFields
                        )
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    eventTypes: X.Joined<X.API.DmConversations.DmEvents.Request.GetQuery.EventTypes>? = nil,
                    dmEventFields: X.Joined<X.API.DmConversations.DmEvents.Request.GetQuery.DmEventFields>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.DmConversations.DmEvents.Request.GetQuery.UserFields>? = nil,
                    postFields: X.Joined<X.API.DmConversations.DmEvents.Request.GetQuery.PostFields>? = nil,
                    mediaFields: X.Joined<X.API.DmConversations.DmEvents.Request.GetQuery.MediaFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmConversations.DmEvents.Reply.GetHeaders, X.GetDirectMessagesEventsByConversationIdResponse> {
                    try await self.contract.dmConversations.dmEvents.get(
                        id: self.id,
                        X.API.DmConversations.DmEvents.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            eventTypes: eventTypes,
                            dmEventFields: dmEventFields,
                            expansions: expansions,
                            userFields: userFields,
                            postFields: postFields,
                            mediaFields: mediaFields
                        )
                    )
                }
            }
        }
    }
}

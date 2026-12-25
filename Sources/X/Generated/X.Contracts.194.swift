public import Byte
public import Coder
public import Form
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension X.Path {
    public struct Chat: Sendable {
        let contract: X.API
        public var conversations: X.Path.Chat.Conversations { .init(contract: contract) }
        public var media: X.Path.Chat.Media { .init(contract: contract) }
        public var messageRequests: X.Path.Chat.MessageRequests { .init(contract: contract) }
        public var settings: X.Path.Chat.Settings { .init(contract: contract) }
        public func mediaHashKey(_ id: String, _ mediaHashKey: String) -> X.Path.Chat.MediaHashKey { .init(contract: contract, id: id, mediaHashKey: mediaHashKey) }

        public struct Conversations: Sendable {
            let contract: X.API
            public var group: X.Path.Chat.Conversations.Group { .init(contract: contract) }
            public func callAsFunction(_ id: String) -> X.Path.Chat.Conversations.Item { .init(contract: contract, id: id) }
            public func get(
                maxResults: Int64? = nil,
                paginationToken: String? = nil,
                unreadOnly: Bool? = nil,
                type: X.API.Chat.Conversations.Request.GetQueryQuery.TypeValue? = nil,
                isArchived: Bool? = nil,
                isMuted: Bool? = nil,
                participantIds: X.Joined<String>? = nil,
                participantQuery: String? = nil,
                startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                chatConversationFields: X.Joined<X.API.Chat.Conversations.Request.GetQueryQuery.ChatConversationFields>? = nil,
                expansions: X.Joined<X.API.Chat.Conversations.Request.GetQueryQuery.Expansions>? = nil,
                userFields: X.Joined<X.API.Chat.Conversations.Request.GetQueryQuery.UserFields>? = nil
            ) async throws(X.Failure) -> X.GetChatConversationsResponse {
                try await self.contract.chat.conversations.get(
                    X.API.Chat.Conversations.Request.GetQueryQuery(
                        maxResults: maxResults,
                        paginationToken: paginationToken,
                        unreadOnly: unreadOnly,
                        type: type,
                        isArchived: isArchived,
                        isMuted: isMuted,
                        participantIds: participantIds,
                        participantQuery: participantQuery,
                        startTime: startTime,
                        endTime: endTime,
                        chatConversationFields: chatConversationFields,
                        expansions: expansions,
                        userFields: userFields
                    )
                ).body
            }
            public func getReply(
                maxResults: Int64? = nil,
                paginationToken: String? = nil,
                unreadOnly: Bool? = nil,
                type: X.API.Chat.Conversations.Request.GetQueryQuery.TypeValue? = nil,
                isArchived: Bool? = nil,
                isMuted: Bool? = nil,
                participantIds: X.Joined<String>? = nil,
                participantQuery: String? = nil,
                startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                chatConversationFields: X.Joined<X.API.Chat.Conversations.Request.GetQueryQuery.ChatConversationFields>? = nil,
                expansions: X.Joined<X.API.Chat.Conversations.Request.GetQueryQuery.Expansions>? = nil,
                userFields: X.Joined<X.API.Chat.Conversations.Request.GetQueryQuery.UserFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Reply.GetQueryHeaders, X.GetChatConversationsResponse> {
                try await self.contract.chat.conversations.get(
                    X.API.Chat.Conversations.Request.GetQueryQuery(
                        maxResults: maxResults,
                        paginationToken: paginationToken,
                        unreadOnly: unreadOnly,
                        type: type,
                        isArchived: isArchived,
                        isMuted: isMuted,
                        participantIds: participantIds,
                        participantQuery: participantQuery,
                        startTime: startTime,
                        endTime: endTime,
                        chatConversationFields: chatConversationFields,
                        expansions: expansions,
                        userFields: userFields
                    )
                )
            }

            public struct Group: Sendable {
                let contract: X.API
                public var initialize: X.Path.Chat.Conversations.Group.Initialize { .init(contract: contract) }
                public func create(
                    conversationId: String,
                    conversationKeyVersion: String,
                    conversationParticipantKeys: [X.CreateChatConversationConversationParticipantKeys],
                    groupMembers: [String],
                    actionSignatures: [X.CreateChatConversationActionSignatures]? = nil,
                    base64EncodedKeyRotation: String? = nil,
                    groupAdmins: [String]? = nil,
                    groupAvatarUrl: String? = nil,
                    groupDescription: String? = nil,
                    groupName: String? = nil,
                    ttlMsec: String? = nil
                ) async throws(X.Failure) -> X.CreateChatConversationResponse {
                    try await self.contract.chat.conversations.group.create(
                        X.API.Chat.Conversations.Group.Request.Create(
                            conversationId: conversationId,
                            conversationKeyVersion: conversationKeyVersion,
                            conversationParticipantKeys: conversationParticipantKeys,
                            groupMembers: groupMembers,
                            actionSignatures: actionSignatures,
                            base64EncodedKeyRotation: base64EncodedKeyRotation,
                            groupAdmins: groupAdmins,
                            groupAvatarUrl: groupAvatarUrl,
                            groupDescription: groupDescription,
                            groupName: groupName,
                            ttlMsec: ttlMsec
                        )
                    ).body
                }
                public func createReply(
                    conversationId: String,
                    conversationKeyVersion: String,
                    conversationParticipantKeys: [X.CreateChatConversationConversationParticipantKeys],
                    groupMembers: [String],
                    actionSignatures: [X.CreateChatConversationActionSignatures]? = nil,
                    base64EncodedKeyRotation: String? = nil,
                    groupAdmins: [String]? = nil,
                    groupAvatarUrl: String? = nil,
                    groupDescription: String? = nil,
                    groupName: String? = nil,
                    ttlMsec: String? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Group.Reply.CreateHeaders, X.CreateChatConversationResponse> {
                    try await self.contract.chat.conversations.group.create(
                        X.API.Chat.Conversations.Group.Request.Create(
                            conversationId: conversationId,
                            conversationKeyVersion: conversationKeyVersion,
                            conversationParticipantKeys: conversationParticipantKeys,
                            groupMembers: groupMembers,
                            actionSignatures: actionSignatures,
                            base64EncodedKeyRotation: base64EncodedKeyRotation,
                            groupAdmins: groupAdmins,
                            groupAvatarUrl: groupAvatarUrl,
                            groupDescription: groupDescription,
                            groupName: groupName,
                            ttlMsec: ttlMsec
                        )
                    )
                }

                public struct Initialize: Sendable {
                    let contract: X.API
                    public func create() async throws(X.Failure) -> X.InitializeChatGroupResponse { try await self.contract.chat.conversations.group.initialize.create().body }
                    public func createReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Group.Initialize.Reply.CreateHeaders, X.InitializeChatGroupResponse> {
                        try await self.contract.chat.conversations.group.initialize.create()
                    }
                }
            }

            public struct Item: Sendable {
                let contract: X.API
                let id: String
                public var adminRequests: X.Path.Chat.Conversations.Item.AdminRequests { .init(contract: contract, id: id) }
                public var adminSettings: X.Path.Chat.Conversations.Item.AdminSettings { .init(contract: contract, id: id) }
                public var admins: X.Path.Chat.Conversations.Item.Admins { .init(contract: contract, id: id) }
                public var archive: X.Path.Chat.Conversations.Item.Archive { .init(contract: contract, id: id) }
                public var events: X.Path.Chat.Conversations.Item.Events { .init(contract: contract, id: id) }
                public var invite: X.Path.Chat.Conversations.Item.Invite { .init(contract: contract, id: id) }
                public var invites: X.Path.Chat.Conversations.Item.Invites { .init(contract: contract, id: id) }
                public var joinRequests: X.Path.Chat.Conversations.Item.JoinRequests { .init(contract: contract, id: id) }
                public var keys: X.Path.Chat.Conversations.Item.Keys { .init(contract: contract, id: id) }
                public var members: X.Path.Chat.Conversations.Item.Members { .init(contract: contract, id: id) }
                public var messageTtl: X.Path.Chat.Conversations.Item.MessageTtl { .init(contract: contract, id: id) }
                public var messages: X.Path.Chat.Conversations.Item.Messages { .init(contract: contract, id: id) }
                public var pinnedMessages: X.Path.Chat.Conversations.Item.PinnedMessages { .init(contract: contract, id: id) }
                public var screenCapture: X.Path.Chat.Conversations.Item.ScreenCapture { .init(contract: contract, id: id) }
                public func user(_ userId: String) -> X.Path.Chat.Conversations.Item.User { .init(contract: contract, id: id, userId: userId) }
                public func token(_ token: String) -> X.Path.Chat.Conversations.Item.Token { .init(contract: contract, id: id, token: token) }
                public func get(
                    chatConversationFields: X.Joined<X.API.Chat.Conversations.Request.GetIdQuery.ChatConversationFields>? = nil,
                    expansions: X.Joined<X.API.Chat.Conversations.Request.GetIdQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Chat.Conversations.Request.GetIdQuery.UserFields>? = nil
                ) async throws(X.Failure) -> X.GetChatConversationResponse {
                    try await self.contract.chat.conversations.get(
                        id: self.id,
                        X.API.Chat.Conversations.Request.GetIdQuery(chatConversationFields: chatConversationFields, expansions: expansions, userFields: userFields)
                    ).body
                }
                public func replace(
                    conversationKeyVersion: String,
                    modifiedFields: [X.API.Chat.Conversations.Request.Replace.ModifiedFields],
                    actionSignatures: [X.UpdateChatGroupActionSignatures]? = nil,
                    base64EncodedKeyRotation: String? = nil,
                    conversationParticipantKeys: [X.UpdateChatGroupConversationParticipantKeys]? = nil,
                    groupAvatarUrl: String? = nil,
                    groupDescription: String? = nil,
                    groupName: String? = nil,
                    rotatedPmkBundle: [X.UpdateChatGroupRotatedPmkBundle]? = nil
                ) async throws(X.Failure) -> X.UpdateChatGroupResponse {
                    try await self.contract.chat.conversations.replace(
                        id: self.id,
                        X.API.Chat.Conversations.Request.Replace(
                            conversationKeyVersion: conversationKeyVersion,
                            modifiedFields: modifiedFields,
                            actionSignatures: actionSignatures,
                            base64EncodedKeyRotation: base64EncodedKeyRotation,
                            conversationParticipantKeys: conversationParticipantKeys,
                            groupAvatarUrl: groupAvatarUrl,
                            groupDescription: groupDescription,
                            groupName: groupName,
                            rotatedPmkBundle: rotatedPmkBundle
                        )
                    ).body
                }
                public func delete(actionSignatures: [X.DeleteChatConversationLegacyActionSignatures]? = nil) async throws(X.Failure) -> X.DeleteChatConversationLegacyResponse {
                    try await self.contract.chat.conversations.delete(id: self.id, X.API.Chat.Conversations.Request.Delete(actionSignatures: actionSignatures)).body
                }
                public func deleteId(actionSignatures: [X.DeleteChatConversationActionSignatures]? = nil) async throws(X.Failure) -> X.DeleteChatConversationResponse {
                    try await self.contract.chat.conversations.deleteId(id: self.id, X.API.Chat.Conversations.Request.DeleteId(actionSignatures: actionSignatures)).body
                }
                public func mute(actionSignatures: [X.MuteChatConversationActionSignatures]? = nil) async throws(X.Failure) -> X.MuteChatConversationResponse {
                    try await self.contract.chat.conversations.mute(id: self.id, X.API.Chat.Conversations.Request.Mute(actionSignatures: actionSignatures)).body
                }
                public func read(actionSignatures: [X.MarkChatConversationReadActionSignatures]? = nil) async throws(X.Failure) -> X.MarkChatConversationReadResponse {
                    try await self.contract.chat.conversations.read(id: self.id, X.API.Chat.Conversations.Request.Read(actionSignatures: actionSignatures)).body
                }
                public func typing() async throws(X.Failure) -> X.SendChatTypingIndicatorResponse { try await self.contract.chat.conversations.typing(id: self.id).body }
                public func unarchive(actionSignatures: [X.UnarchiveChatConversationActionSignatures]? = nil) async throws(X.Failure) -> X.UnarchiveChatConversationResponse {
                    try await self.contract.chat.conversations.unarchive(id: self.id, X.API.Chat.Conversations.Request.Unarchive(actionSignatures: actionSignatures)).body
                }
                public func unmute(actionSignatures: [X.UnmuteChatConversationActionSignatures]? = nil) async throws(X.Failure) -> X.UnmuteChatConversationResponse {
                    try await self.contract.chat.conversations.unmute(id: self.id, X.API.Chat.Conversations.Request.Unmute(actionSignatures: actionSignatures)).body
                }
                public func unread() async throws(X.Failure) -> X.MarkChatConversationUnreadResponse { try await self.contract.chat.conversations.unread(id: self.id).body }
                public func getReply(
                    chatConversationFields: X.Joined<X.API.Chat.Conversations.Request.GetIdQuery.ChatConversationFields>? = nil,
                    expansions: X.Joined<X.API.Chat.Conversations.Request.GetIdQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Chat.Conversations.Request.GetIdQuery.UserFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Reply.GetIdHeaders, X.GetChatConversationResponse> {
                    try await self.contract.chat.conversations.get(
                        id: self.id,
                        X.API.Chat.Conversations.Request.GetIdQuery(chatConversationFields: chatConversationFields, expansions: expansions, userFields: userFields)
                    )
                }
                public func replaceReply(
                    conversationKeyVersion: String,
                    modifiedFields: [X.API.Chat.Conversations.Request.Replace.ModifiedFields],
                    actionSignatures: [X.UpdateChatGroupActionSignatures]? = nil,
                    base64EncodedKeyRotation: String? = nil,
                    conversationParticipantKeys: [X.UpdateChatGroupConversationParticipantKeys]? = nil,
                    groupAvatarUrl: String? = nil,
                    groupDescription: String? = nil,
                    groupName: String? = nil,
                    rotatedPmkBundle: [X.UpdateChatGroupRotatedPmkBundle]? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Reply.ReplaceHeaders, X.UpdateChatGroupResponse> {
                    try await self.contract.chat.conversations.replace(
                        id: self.id,
                        X.API.Chat.Conversations.Request.Replace(
                            conversationKeyVersion: conversationKeyVersion,
                            modifiedFields: modifiedFields,
                            actionSignatures: actionSignatures,
                            base64EncodedKeyRotation: base64EncodedKeyRotation,
                            conversationParticipantKeys: conversationParticipantKeys,
                            groupAvatarUrl: groupAvatarUrl,
                            groupDescription: groupDescription,
                            groupName: groupName,
                            rotatedPmkBundle: rotatedPmkBundle
                        )
                    )
                }
                public func deleteReply(
                    actionSignatures: [X.DeleteChatConversationLegacyActionSignatures]? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Reply.DeleteHeaders, X.DeleteChatConversationLegacyResponse> {
                    try await self.contract.chat.conversations.delete(id: self.id, X.API.Chat.Conversations.Request.Delete(actionSignatures: actionSignatures))
                }
                public func deleteIdReply(
                    actionSignatures: [X.DeleteChatConversationActionSignatures]? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Reply.DeleteIdHeaders, X.DeleteChatConversationResponse> {
                    try await self.contract.chat.conversations.deleteId(id: self.id, X.API.Chat.Conversations.Request.DeleteId(actionSignatures: actionSignatures))
                }
                public func muteReply(
                    actionSignatures: [X.MuteChatConversationActionSignatures]? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Reply.MuteHeaders, X.MuteChatConversationResponse> {
                    try await self.contract.chat.conversations.mute(id: self.id, X.API.Chat.Conversations.Request.Mute(actionSignatures: actionSignatures))
                }
                public func readReply(
                    actionSignatures: [X.MarkChatConversationReadActionSignatures]? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Reply.ReadHeaders, X.MarkChatConversationReadResponse> {
                    try await self.contract.chat.conversations.read(id: self.id, X.API.Chat.Conversations.Request.Read(actionSignatures: actionSignatures))
                }
                public func typingReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Reply.TypingHeaders, X.SendChatTypingIndicatorResponse> {
                    try await self.contract.chat.conversations.typing(id: self.id)
                }
                public func unarchiveReply(
                    actionSignatures: [X.UnarchiveChatConversationActionSignatures]? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Reply.UnarchiveHeaders, X.UnarchiveChatConversationResponse> {
                    try await self.contract.chat.conversations.unarchive(id: self.id, X.API.Chat.Conversations.Request.Unarchive(actionSignatures: actionSignatures))
                }
                public func unmuteReply(
                    actionSignatures: [X.UnmuteChatConversationActionSignatures]? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Reply.UnmuteHeaders, X.UnmuteChatConversationResponse> {
                    try await self.contract.chat.conversations.unmute(id: self.id, X.API.Chat.Conversations.Request.Unmute(actionSignatures: actionSignatures))
                }
                public func unreadReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Reply.UnreadHeaders, X.MarkChatConversationUnreadResponse> {
                    try await self.contract.chat.conversations.unread(id: self.id)
                }

                public struct AdminRequests: Sendable {
                    let contract: X.API
                    let id: String
                    public func get(
                        paginationToken: String? = nil,
                        userFields: X.Joined<X.API.Chat.Conversations.AdminRequests.Request.GetQuery.UserFields>? = nil,
                        expansions: X.Joined<X.API.Chat.Conversations.AdminRequests.Request.GetQuery.Expansions>? = nil,
                        postFields: X.Joined<X.API.Chat.Conversations.AdminRequests.Request.GetQuery.PostFields>? = nil
                    ) async throws(X.Failure) -> X.GetChatGroupAdminRequestsResponse {
                        try await self.contract.chat.conversations.adminRequests.get(
                            id: self.id,
                            X.API.Chat.Conversations.AdminRequests.Request.GetQuery(paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                        ).body
                    }
                    public func create(actionSignatures: [X.CreateChatGroupAdminRequestActionSignatures]? = nil) async throws(X.Failure) -> X.CreateChatGroupAdminRequestResponse {
                        try await self.contract.chat.conversations.adminRequests.create(id: self.id, X.API.Chat.Conversations.AdminRequests.Request.Create(actionSignatures: actionSignatures)).body
                    }
                    public func getReply(
                        paginationToken: String? = nil,
                        userFields: X.Joined<X.API.Chat.Conversations.AdminRequests.Request.GetQuery.UserFields>? = nil,
                        expansions: X.Joined<X.API.Chat.Conversations.AdminRequests.Request.GetQuery.Expansions>? = nil,
                        postFields: X.Joined<X.API.Chat.Conversations.AdminRequests.Request.GetQuery.PostFields>? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.AdminRequests.Reply.GetHeaders, X.GetChatGroupAdminRequestsResponse> {
                        try await self.contract.chat.conversations.adminRequests.get(
                            id: self.id,
                            X.API.Chat.Conversations.AdminRequests.Request.GetQuery(paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                        )
                    }
                    public func createReply(
                        actionSignatures: [X.CreateChatGroupAdminRequestActionSignatures]? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.AdminRequests.Reply.CreateHeaders, X.CreateChatGroupAdminRequestResponse> {
                        try await self.contract.chat.conversations.adminRequests.create(id: self.id, X.API.Chat.Conversations.AdminRequests.Request.Create(actionSignatures: actionSignatures))
                    }
                }

                public struct AdminSettings: Sendable {
                    let contract: X.API
                    let id: String
                    public func replace(
                        actionSignatures: [X.UpdateChatGroupAdminSettingsActionSignatures]? = nil,
                        addMember: Bool? = nil,
                        blockScreenCapture: Bool? = nil,
                        editGroupInfo: Bool? = nil,
                        editMessageTtl: Bool? = nil,
                        sendMessage: Bool? = nil,
                        startCall: Bool? = nil
                    ) async throws(X.Failure) -> X.UpdateChatGroupAdminSettingsResponse {
                        try await self.contract.chat.conversations.adminSettings.replace(
                            id: self.id,
                            X.API.Chat.Conversations.AdminSettings.Request.Replace(
                                actionSignatures: actionSignatures,
                                addMember: addMember,
                                blockScreenCapture: blockScreenCapture,
                                editGroupInfo: editGroupInfo,
                                editMessageTtl: editMessageTtl,
                                sendMessage: sendMessage,
                                startCall: startCall
                            )
                        ).body
                    }
                    public func replaceReply(
                        actionSignatures: [X.UpdateChatGroupAdminSettingsActionSignatures]? = nil,
                        addMember: Bool? = nil,
                        blockScreenCapture: Bool? = nil,
                        editGroupInfo: Bool? = nil,
                        editMessageTtl: Bool? = nil,
                        sendMessage: Bool? = nil,
                        startCall: Bool? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.AdminSettings.Reply.ReplaceHeaders, X.UpdateChatGroupAdminSettingsResponse> {
                        try await self.contract.chat.conversations.adminSettings.replace(
                            id: self.id,
                            X.API.Chat.Conversations.AdminSettings.Request.Replace(
                                actionSignatures: actionSignatures,
                                addMember: addMember,
                                blockScreenCapture: blockScreenCapture,
                                editGroupInfo: editGroupInfo,
                                editMessageTtl: editMessageTtl,
                                sendMessage: sendMessage,
                                startCall: startCall
                            )
                        )
                    }
                }

                public struct Admins: Sendable {
                    let contract: X.API
                    let id: String
                    public var remove: X.Path.Chat.Conversations.Item.Admins.Remove { .init(contract: contract, id: id) }
                    public func add(userIds: [String], actionSignatures: [X.AddChatGroupAdminsActionSignatures]? = nil) async throws(X.Failure) -> X.AddChatGroupAdminsResponse {
                        try await self.contract.chat.conversations.admins.add(id: self.id, X.API.Chat.Conversations.Admins.Request.Add(userIds: userIds, actionSignatures: actionSignatures)).body
                    }
                    public func addReply(
                        userIds: [String],
                        actionSignatures: [X.AddChatGroupAdminsActionSignatures]? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Admins.Reply.AddHeaders, X.AddChatGroupAdminsResponse> {
                        try await self.contract.chat.conversations.admins.add(id: self.id, X.API.Chat.Conversations.Admins.Request.Add(userIds: userIds, actionSignatures: actionSignatures))
                    }

                    public struct Remove: Sendable {
                        let contract: X.API
                        let id: String
                        public func create(userIds: [String], actionSignatures: [X.RemoveChatGroupAdminsActionSignatures]? = nil) async throws(X.Failure) -> X.RemoveChatGroupAdminsResponse {
                            try await self.contract.chat.conversations.admins.remove.create(
                                id: self.id,
                                X.API.Chat.Conversations.Admins.Remove.Request.Create(userIds: userIds, actionSignatures: actionSignatures)
                            ).body
                        }
                        public func createReply(
                            userIds: [String],
                            actionSignatures: [X.RemoveChatGroupAdminsActionSignatures]? = nil
                        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Admins.Remove.Reply.CreateHeaders, X.RemoveChatGroupAdminsResponse> {
                            try await self.contract.chat.conversations.admins.remove.create(
                                id: self.id,
                                X.API.Chat.Conversations.Admins.Remove.Request.Create(userIds: userIds, actionSignatures: actionSignatures)
                            )
                        }
                    }
                }

                public struct Archive: Sendable {
                    let contract: X.API
                    let id: String
                    public func create(actionSignatures: [X.ArchiveChatConversationActionSignatures]? = nil) async throws(X.Failure) -> X.ArchiveChatConversationResponse {
                        try await self.contract.chat.conversations.archive.create(id: self.id, X.API.Chat.Conversations.Archive.Request.Create(actionSignatures: actionSignatures)).body
                    }
                    public func delete(actionSignatures: [X.UnarchiveChatConversationLegacyActionSignatures]? = nil) async throws(X.Failure) -> X.UnarchiveChatConversationLegacyResponse {
                        try await self.contract.chat.conversations.archive.delete(id: self.id, X.API.Chat.Conversations.Archive.Request.Delete(actionSignatures: actionSignatures)).body
                    }
                    public func createReply(
                        actionSignatures: [X.ArchiveChatConversationActionSignatures]? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Archive.Reply.CreateHeaders, X.ArchiveChatConversationResponse> {
                        try await self.contract.chat.conversations.archive.create(id: self.id, X.API.Chat.Conversations.Archive.Request.Create(actionSignatures: actionSignatures))
                    }
                    public func deleteReply(
                        actionSignatures: [X.UnarchiveChatConversationLegacyActionSignatures]? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Archive.Reply.DeleteHeaders, X.UnarchiveChatConversationLegacyResponse> {
                        try await self.contract.chat.conversations.archive.delete(id: self.id, X.API.Chat.Conversations.Archive.Request.Delete(actionSignatures: actionSignatures))
                    }
                }

                public struct Events: Sendable {
                    let contract: X.API
                    let id: String
                    public func get(
                        maxResults: Int64? = nil,
                        paginationToken: String? = nil,
                        chatMessageEventFields: X.Joined<X.API.Chat.Conversations.Events.Request.GetQuery.ChatMessageEventFields>? = nil
                    ) async throws(X.Failure) -> X.GetChatConversationEventsResponse {
                        try await self.contract.chat.conversations.events.get(
                            id: self.id,
                            X.API.Chat.Conversations.Events.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, chatMessageEventFields: chatMessageEventFields)
                        ).body
                    }
                    public func getReply(
                        maxResults: Int64? = nil,
                        paginationToken: String? = nil,
                        chatMessageEventFields: X.Joined<X.API.Chat.Conversations.Events.Request.GetQuery.ChatMessageEventFields>? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Events.Reply.GetHeaders, X.GetChatConversationEventsResponse> {
                        try await self.contract.chat.conversations.events.get(
                            id: self.id,
                            X.API.Chat.Conversations.Events.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, chatMessageEventFields: chatMessageEventFields)
                        )
                    }
                }

                public struct Invite: Sendable {
                    let contract: X.API
                    let id: String
                    public var disable: X.Path.Chat.Conversations.Item.Invite.Disable { .init(contract: contract, id: id) }
                    public func create(
                        actionSignatures: [X.EnableChatGroupInviteActionSignatures]? = nil,
                        affiliateUserId: String? = nil,
                        decryptedAvatarUrl: String? = nil,
                        decryptedTitle: String? = nil,
                        inviteUrl: String? = nil,
                        validityDurationMsec: String? = nil,
                        validityExpiryTimestampMsec: String? = nil,
                        welcomeMessage: String? = nil
                    ) async throws(X.Failure) -> X.EnableChatGroupInviteResponse {
                        try await self.contract.chat.conversations.invite.create(
                            id: self.id,
                            X.API.Chat.Conversations.Invite.Request.Create(
                                actionSignatures: actionSignatures,
                                affiliateUserId: affiliateUserId,
                                decryptedAvatarUrl: decryptedAvatarUrl,
                                decryptedTitle: decryptedTitle,
                                inviteUrl: inviteUrl,
                                validityDurationMsec: validityDurationMsec,
                                validityExpiryTimestampMsec: validityExpiryTimestampMsec,
                                welcomeMessage: welcomeMessage
                            )
                        ).body
                    }
                    public func createReply(
                        actionSignatures: [X.EnableChatGroupInviteActionSignatures]? = nil,
                        affiliateUserId: String? = nil,
                        decryptedAvatarUrl: String? = nil,
                        decryptedTitle: String? = nil,
                        inviteUrl: String? = nil,
                        validityDurationMsec: String? = nil,
                        validityExpiryTimestampMsec: String? = nil,
                        welcomeMessage: String? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Invite.Reply.CreateHeaders, X.EnableChatGroupInviteResponse> {
                        try await self.contract.chat.conversations.invite.create(
                            id: self.id,
                            X.API.Chat.Conversations.Invite.Request.Create(
                                actionSignatures: actionSignatures,
                                affiliateUserId: affiliateUserId,
                                decryptedAvatarUrl: decryptedAvatarUrl,
                                decryptedTitle: decryptedTitle,
                                inviteUrl: inviteUrl,
                                validityDurationMsec: validityDurationMsec,
                                validityExpiryTimestampMsec: validityExpiryTimestampMsec,
                                welcomeMessage: welcomeMessage
                            )
                        )
                    }

                    public struct Disable: Sendable {
                        let contract: X.API
                        let id: String
                        public func create(actionSignatures: [X.DisableChatGroupInviteActionSignatures]? = nil) async throws(X.Failure) -> X.DisableChatGroupInviteResponse {
                            try await self.contract.chat.conversations.invite.disable.create(id: self.id, X.API.Chat.Conversations.Invite.Disable.Request.Create(actionSignatures: actionSignatures))
                                .body
                        }
                        public func createReply(
                            actionSignatures: [X.DisableChatGroupInviteActionSignatures]? = nil
                        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Invite.Disable.Reply.CreateHeaders, X.DisableChatGroupInviteResponse> {
                            try await self.contract.chat.conversations.invite.disable.create(id: self.id, X.API.Chat.Conversations.Invite.Disable.Request.Create(actionSignatures: actionSignatures))
                        }
                    }
                }

                public struct Invites: Sendable {
                    let contract: X.API
                    let id: String
                }

                public struct JoinRequests: Sendable {
                    let contract: X.API
                    let id: String
                    public var reject: X.Path.Chat.Conversations.Item.JoinRequests.Reject { .init(contract: contract, id: id) }
                    public func accept(token: String, actionSignatures: [X.CreateChatGroupJoinRequestActionSignatures]? = nil) async throws(X.Failure) -> X.CreateChatGroupJoinRequestResponse {
                        try await self.contract.chat.conversations.joinRequests.accept(
                            id: self.id,
                            X.API.Chat.Conversations.JoinRequests.Request.Accept(token: token, actionSignatures: actionSignatures)
                        ).body
                    }
                    public func acceptReply(
                        token: String,
                        actionSignatures: [X.CreateChatGroupJoinRequestActionSignatures]? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.JoinRequests.Reply.AcceptHeaders, X.CreateChatGroupJoinRequestResponse> {
                        try await self.contract.chat.conversations.joinRequests.accept(
                            id: self.id,
                            X.API.Chat.Conversations.JoinRequests.Request.Accept(token: token, actionSignatures: actionSignatures)
                        )
                    }

                    public struct Reject: Sendable {
                        let contract: X.API
                        let id: String
                        public func create(userIds: [String], actionSignatures: [X.RejectChatGroupJoinRequestsActionSignatures]? = nil) async throws(X.Failure) -> X.RejectChatGroupJoinRequestsResponse
                        {
                            try await self.contract.chat.conversations.joinRequests.reject.create(
                                id: self.id,
                                X.API.Chat.Conversations.JoinRequests.Reject.Request.Create(userIds: userIds, actionSignatures: actionSignatures)
                            ).body
                        }
                        public func createReply(
                            userIds: [String],
                            actionSignatures: [X.RejectChatGroupJoinRequestsActionSignatures]? = nil
                        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.JoinRequests.Reject.Reply.CreateHeaders, X.RejectChatGroupJoinRequestsResponse> {
                            try await self.contract.chat.conversations.joinRequests.reject.create(
                                id: self.id,
                                X.API.Chat.Conversations.JoinRequests.Reject.Request.Create(userIds: userIds, actionSignatures: actionSignatures)
                            )
                        }
                    }
                }

                public struct Keys: Sendable {
                    let contract: X.API
                    let id: String
                    public func get(
                        keyVersions: X.Joined<String>? = nil,
                        chatConversationKeyFields: X.Joined<X.API.Chat.Conversations.Keys.Request.GetQuery.ChatConversationKeyFields>? = nil
                    ) async throws(X.Failure) -> X.GetChatConversationKeysResponse {
                        try await self.contract.chat.conversations.keys.get(
                            id: self.id,
                            X.API.Chat.Conversations.Keys.Request.GetQuery(keyVersions: keyVersions, chatConversationKeyFields: chatConversationKeyFields)
                        ).body
                    }
                    public func create(
                        conversationKeyVersion: String,
                        conversationParticipantKeys: [X.AddConversationKeysConversationParticipantKeys],
                        actionSignatures: [X.AddConversationKeysActionSignatures]? = nil,
                        base64EncodedKeyRotation: String? = nil,
                        connectedAppConversationKeys: [X.AddConversationKeysConnectedAppConversationKeys]? = nil
                    ) async throws(X.Failure) -> X.AddConversationKeysResponse {
                        try await self.contract.chat.conversations.keys.create(
                            id: self.id,
                            X.API.Chat.Conversations.Keys.Request.Create(
                                conversationKeyVersion: conversationKeyVersion,
                                conversationParticipantKeys: conversationParticipantKeys,
                                actionSignatures: actionSignatures,
                                base64EncodedKeyRotation: base64EncodedKeyRotation,
                                connectedAppConversationKeys: connectedAppConversationKeys
                            )
                        ).body
                    }
                    public func getReply(
                        keyVersions: X.Joined<String>? = nil,
                        chatConversationKeyFields: X.Joined<X.API.Chat.Conversations.Keys.Request.GetQuery.ChatConversationKeyFields>? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Keys.Reply.GetHeaders, X.GetChatConversationKeysResponse> {
                        try await self.contract.chat.conversations.keys.get(
                            id: self.id,
                            X.API.Chat.Conversations.Keys.Request.GetQuery(keyVersions: keyVersions, chatConversationKeyFields: chatConversationKeyFields)
                        )
                    }
                    public func createReply(
                        conversationKeyVersion: String,
                        conversationParticipantKeys: [X.AddConversationKeysConversationParticipantKeys],
                        actionSignatures: [X.AddConversationKeysActionSignatures]? = nil,
                        base64EncodedKeyRotation: String? = nil,
                        connectedAppConversationKeys: [X.AddConversationKeysConnectedAppConversationKeys]? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Keys.Reply.CreateHeaders, X.AddConversationKeysResponse> {
                        try await self.contract.chat.conversations.keys.create(
                            id: self.id,
                            X.API.Chat.Conversations.Keys.Request.Create(
                                conversationKeyVersion: conversationKeyVersion,
                                conversationParticipantKeys: conversationParticipantKeys,
                                actionSignatures: actionSignatures,
                                base64EncodedKeyRotation: base64EncodedKeyRotation,
                                connectedAppConversationKeys: connectedAppConversationKeys
                            )
                        )
                    }
                }

                public struct Members: Sendable {
                    let contract: X.API
                    let id: String
                    public var remove: X.Path.Chat.Conversations.Item.Members.Remove { .init(contract: contract, id: id) }
                    public func add(
                        userIds: [String],
                        actionSignatures: [X.AddChatGroupMembersActionSignatures]? = nil,
                        conversationKeyVersion: String? = nil,
                        conversationParticipantKeys: [X.AddChatGroupMembersConversationParticipantKeys]? = nil,
                        encryptedAvatarUrl: String? = nil,
                        encryptedDescription: String? = nil,
                        encryptedTitle: String? = nil
                    ) async throws(X.Failure) -> X.AddChatGroupMembersResponse {
                        try await self.contract.chat.conversations.members.add(
                            id: self.id,
                            X.API.Chat.Conversations.Members.Request.Add(
                                userIds: userIds,
                                actionSignatures: actionSignatures,
                                conversationKeyVersion: conversationKeyVersion,
                                conversationParticipantKeys: conversationParticipantKeys,
                                encryptedAvatarUrl: encryptedAvatarUrl,
                                encryptedDescription: encryptedDescription,
                                encryptedTitle: encryptedTitle
                            )
                        ).body
                    }
                    public func addReply(
                        userIds: [String],
                        actionSignatures: [X.AddChatGroupMembersActionSignatures]? = nil,
                        conversationKeyVersion: String? = nil,
                        conversationParticipantKeys: [X.AddChatGroupMembersConversationParticipantKeys]? = nil,
                        encryptedAvatarUrl: String? = nil,
                        encryptedDescription: String? = nil,
                        encryptedTitle: String? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Members.Reply.AddHeaders, X.AddChatGroupMembersResponse> {
                        try await self.contract.chat.conversations.members.add(
                            id: self.id,
                            X.API.Chat.Conversations.Members.Request.Add(
                                userIds: userIds,
                                actionSignatures: actionSignatures,
                                conversationKeyVersion: conversationKeyVersion,
                                conversationParticipantKeys: conversationParticipantKeys,
                                encryptedAvatarUrl: encryptedAvatarUrl,
                                encryptedDescription: encryptedDescription,
                                encryptedTitle: encryptedTitle
                            )
                        )
                    }

                    public struct Remove: Sendable {
                        let contract: X.API
                        let id: String
                        public func create(
                            userIds: [String],
                            actionSignatures: [X.RemoveChatGroupMembersActionSignatures]? = nil,
                            groupKeyRotationData: X.RemoveChatGroupMembersGroupKeyRotationData? = nil
                        ) async throws(X.Failure) -> X.RemoveChatGroupMembersResponse {
                            try await self.contract.chat.conversations.members.remove.create(
                                id: self.id,
                                X.API.Chat.Conversations.Members.Remove.Request.Create(userIds: userIds, actionSignatures: actionSignatures, groupKeyRotationData: groupKeyRotationData)
                            ).body
                        }
                        public func createReply(
                            userIds: [String],
                            actionSignatures: [X.RemoveChatGroupMembersActionSignatures]? = nil,
                            groupKeyRotationData: X.RemoveChatGroupMembersGroupKeyRotationData? = nil
                        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Members.Remove.Reply.CreateHeaders, X.RemoveChatGroupMembersResponse> {
                            try await self.contract.chat.conversations.members.remove.create(
                                id: self.id,
                                X.API.Chat.Conversations.Members.Remove.Request.Create(userIds: userIds, actionSignatures: actionSignatures, groupKeyRotationData: groupKeyRotationData)
                            )
                        }
                    }
                }

                public struct MessageTtl: Sendable {
                    let contract: X.API
                    let id: String
                    public var remove: X.Path.Chat.Conversations.Item.MessageTtl.Remove { .init(contract: contract, id: id) }
                    public func replace(
                        messageTtlMs: String,
                        actionSignatures: [X.UpdateChatConversationMessageTtlActionSignatures]? = nil
                    ) async throws(X.Failure) -> X.UpdateChatConversationMessageTtlResponse {
                        try await self.contract.chat.conversations.messageTtl.replace(
                            id: self.id,
                            X.API.Chat.Conversations.MessageTtl.Request.Replace(messageTtlMs: messageTtlMs, actionSignatures: actionSignatures)
                        ).body
                    }
                    public func replaceReply(
                        messageTtlMs: String,
                        actionSignatures: [X.UpdateChatConversationMessageTtlActionSignatures]? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.MessageTtl.Reply.ReplaceHeaders, X.UpdateChatConversationMessageTtlResponse> {
                        try await self.contract.chat.conversations.messageTtl.replace(
                            id: self.id,
                            X.API.Chat.Conversations.MessageTtl.Request.Replace(messageTtlMs: messageTtlMs, actionSignatures: actionSignatures)
                        )
                    }

                    public struct Remove: Sendable {
                        let contract: X.API
                        let id: String
                        public func create(actionSignatures: [X.DeleteChatConversationMessageTtlActionSignatures]? = nil) async throws(X.Failure) -> X.DeleteChatConversationMessageTtlResponse {
                            try await self.contract.chat.conversations.messageTtl.remove.create(
                                id: self.id,
                                X.API.Chat.Conversations.MessageTtl.Remove.Request.Create(actionSignatures: actionSignatures)
                            ).body
                        }
                        public func createReply(
                            actionSignatures: [X.DeleteChatConversationMessageTtlActionSignatures]? = nil
                        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.MessageTtl.Remove.Reply.CreateHeaders, X.DeleteChatConversationMessageTtlResponse> {
                            try await self.contract.chat.conversations.messageTtl.remove.create(
                                id: self.id,
                                X.API.Chat.Conversations.MessageTtl.Remove.Request.Create(actionSignatures: actionSignatures)
                            )
                        }
                    }
                }

                public struct Messages: Sendable {
                    let contract: X.API
                    let id: String
                    public var delete: X.Path.Chat.Conversations.Item.Messages.Delete { .init(contract: contract, id: id) }
                    public func send(
                        messageId: String,
                        content: X.SendChatMessageContent? = nil,
                        conversationToken: String? = nil,
                        encodedMessageCreateEvent: String? = nil,
                        encodedMessageEventSignature: String? = nil,
                        xdkVersion: String? = nil
                    ) async throws(X.Failure) -> X.SendChatMessageResponse {
                        try await self.contract.chat.conversations.messages.send(
                            id: self.id,
                            X.API.Chat.Conversations.Messages.Request.Send(
                                messageId: messageId,
                                content: content,
                                conversationToken: conversationToken,
                                encodedMessageCreateEvent: encodedMessageCreateEvent,
                                encodedMessageEventSignature: encodedMessageEventSignature,
                                xdkVersion: xdkVersion
                            )
                        ).body
                    }
                    public func sendReply(
                        messageId: String,
                        content: X.SendChatMessageContent? = nil,
                        conversationToken: String? = nil,
                        encodedMessageCreateEvent: String? = nil,
                        encodedMessageEventSignature: String? = nil,
                        xdkVersion: String? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Messages.Reply.SendHeaders, X.SendChatMessageResponse> {
                        try await self.contract.chat.conversations.messages.send(
                            id: self.id,
                            X.API.Chat.Conversations.Messages.Request.Send(
                                messageId: messageId,
                                content: content,
                                conversationToken: conversationToken,
                                encodedMessageCreateEvent: encodedMessageCreateEvent,
                                encodedMessageEventSignature: encodedMessageEventSignature,
                                xdkVersion: xdkVersion
                            )
                        )
                    }

                    public struct Delete: Sendable {
                        let contract: X.API
                        let id: String
                        public func create(
                            actionSignatures: [X.DeleteChatMessagesActionSignatures],
                            deleteMessageAction: X.API.Chat.Conversations.Messages.Delete.Request.Create.DeleteMessageAction,
                            sequenceIds: [String],
                            mediaHashKeys: [String]? = nil
                        ) async throws(X.Failure) -> X.DeleteChatMessagesResponse {
                            try await self.contract.chat.conversations.messages.delete.create(
                                id: self.id,
                                X.API.Chat.Conversations.Messages.Delete.Request.Create(
                                    actionSignatures: actionSignatures,
                                    deleteMessageAction: deleteMessageAction,
                                    sequenceIds: sequenceIds,
                                    mediaHashKeys: mediaHashKeys
                                )
                            ).body
                        }
                        public func createReply(
                            actionSignatures: [X.DeleteChatMessagesActionSignatures],
                            deleteMessageAction: X.API.Chat.Conversations.Messages.Delete.Request.Create.DeleteMessageAction,
                            sequenceIds: [String],
                            mediaHashKeys: [String]? = nil
                        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Messages.Delete.Reply.CreateHeaders, X.DeleteChatMessagesResponse> {
                            try await self.contract.chat.conversations.messages.delete.create(
                                id: self.id,
                                X.API.Chat.Conversations.Messages.Delete.Request.Create(
                                    actionSignatures: actionSignatures,
                                    deleteMessageAction: deleteMessageAction,
                                    sequenceIds: sequenceIds,
                                    mediaHashKeys: mediaHashKeys
                                )
                            )
                        }
                    }
                }

                public struct PinnedMessages: Sendable {
                    let contract: X.API
                    let id: String
                    public func get(paginationToken: String? = nil, chatPinnedMessageFields: X.Joined<String>? = nil) async throws(X.Failure) -> X.GetChatConversationPinnedMessagesResponse {
                        try await self.contract.chat.conversations.pinnedMessages.get(
                            id: self.id,
                            X.API.Chat.Conversations.PinnedMessages.Request.GetQuery(paginationToken: paginationToken, chatPinnedMessageFields: chatPinnedMessageFields)
                        ).body
                    }
                    public func getReply(
                        paginationToken: String? = nil,
                        chatPinnedMessageFields: X.Joined<String>? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.PinnedMessages.Reply.GetHeaders, X.GetChatConversationPinnedMessagesResponse> {
                        try await self.contract.chat.conversations.pinnedMessages.get(
                            id: self.id,
                            X.API.Chat.Conversations.PinnedMessages.Request.GetQuery(paginationToken: paginationToken, chatPinnedMessageFields: chatPinnedMessageFields)
                        )
                    }
                }

                public struct ScreenCapture: Sendable {
                    let contract: X.API
                    let id: String
                    public func replace(
                        blocking: Bool? = nil,
                        blockingActionSignatures: [X.UpdateChatConversationScreenCaptureBlockingActionSignatures]? = nil,
                        detection: Bool? = nil,
                        detectionActionSignatures: [X.UpdateChatConversationScreenCaptureDetectionActionSignatures]? = nil
                    ) async throws(X.Failure) -> X.UpdateChatConversationScreenCaptureResponse {
                        try await self.contract.chat.conversations.screenCapture.replace(
                            id: self.id,
                            X.API.Chat.Conversations.ScreenCapture.Request.Replace(
                                blocking: blocking,
                                blockingActionSignatures: blockingActionSignatures,
                                detection: detection,
                                detectionActionSignatures: detectionActionSignatures
                            )
                        ).body
                    }
                    public func replaceReply(
                        blocking: Bool? = nil,
                        blockingActionSignatures: [X.UpdateChatConversationScreenCaptureBlockingActionSignatures]? = nil,
                        detection: Bool? = nil,
                        detectionActionSignatures: [X.UpdateChatConversationScreenCaptureDetectionActionSignatures]? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.ScreenCapture.Reply.ReplaceHeaders, X.UpdateChatConversationScreenCaptureResponse> {
                        try await self.contract.chat.conversations.screenCapture.replace(
                            id: self.id,
                            X.API.Chat.Conversations.ScreenCapture.Request.Replace(
                                blocking: blocking,
                                blockingActionSignatures: blockingActionSignatures,
                                detection: detection,
                                detectionActionSignatures: detectionActionSignatures
                            )
                        )
                    }
                }

                public struct User: Sendable {
                    let contract: X.API
                    let id: String
                    let userId: String
                    public func approve(actionSignatures: [X.ApproveChatGroupAdminRequestActionSignatures]? = nil) async throws(X.Failure) -> X.ApproveChatGroupAdminRequestResponse {
                        try await self.contract.chat.conversations.adminRequests.approve(
                            id: self.id,
                            userId: self.userId,
                            X.API.Chat.Conversations.AdminRequests.Request.Approve(actionSignatures: actionSignatures)
                        ).body
                    }
                    public func reject(actionSignatures: [X.RejectChatGroupAdminRequestActionSignatures]? = nil) async throws(X.Failure) -> X.RejectChatGroupAdminRequestResponse {
                        try await self.contract.chat.conversations.adminRequests.reject(
                            id: self.id,
                            userId: self.userId,
                            X.API.Chat.Conversations.AdminRequests.Request.Reject(actionSignatures: actionSignatures)
                        ).body
                    }
                    public func approveReply(
                        actionSignatures: [X.ApproveChatGroupAdminRequestActionSignatures]? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.AdminRequests.Reply.ApproveHeaders, X.ApproveChatGroupAdminRequestResponse> {
                        try await self.contract.chat.conversations.adminRequests.approve(
                            id: self.id,
                            userId: self.userId,
                            X.API.Chat.Conversations.AdminRequests.Request.Approve(actionSignatures: actionSignatures)
                        )
                    }
                    public func rejectReply(
                        actionSignatures: [X.RejectChatGroupAdminRequestActionSignatures]? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.AdminRequests.Reply.RejectHeaders, X.RejectChatGroupAdminRequestResponse> {
                        try await self.contract.chat.conversations.adminRequests.reject(
                            id: self.id,
                            userId: self.userId,
                            X.API.Chat.Conversations.AdminRequests.Request.Reject(actionSignatures: actionSignatures)
                        )
                    }
                }

                public struct Token: Sendable {
                    let contract: X.API
                    let id: String
                    let token: String
                    public func get(
                        chatGroupInviteFields: X.Joined<X.API.Chat.Conversations.Invites.Request.GetQuery.ChatGroupInviteFields>? = nil
                    ) async throws(X.Failure) -> X.GetChatGroupInviteResponse {
                        try await self.contract.chat.conversations.invites.get(
                            id: self.id,
                            token: self.token,
                            X.API.Chat.Conversations.Invites.Request.GetQuery(chatGroupInviteFields: chatGroupInviteFields)
                        ).body
                    }
                    public func getReply(
                        chatGroupInviteFields: X.Joined<X.API.Chat.Conversations.Invites.Request.GetQuery.ChatGroupInviteFields>? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Invites.Reply.GetHeaders, X.GetChatGroupInviteResponse> {
                        try await self.contract.chat.conversations.invites.get(
                            id: self.id,
                            token: self.token,
                            X.API.Chat.Conversations.Invites.Request.GetQuery(chatGroupInviteFields: chatGroupInviteFields)
                        )
                    }
                }
            }
        }

        public struct Media: Sendable {
            let contract: X.API
            public var upload: X.Path.Chat.Media.Upload { .init(contract: contract) }

            public struct Upload: Sendable {
                let contract: X.API
                public var initialize: X.Path.Chat.Media.Upload.Initialize { .init(contract: contract) }
                public func callAsFunction(_ id: String) -> X.Path.Chat.Media.Upload.Item { .init(contract: contract, id: id) }

                public struct Initialize: Sendable {
                    let contract: X.API
                    public func create(conversationId: String, totalBytes: Int64) async throws(X.Failure) -> X.ChatMediaUploadInitializeResponse {
                        try await self.contract.chat.media.upload.initialize.create(X.API.Chat.Media.Upload.Initialize.Request.Create(conversationId: conversationId, totalBytes: totalBytes)).body
                    }
                    public func createReply(
                        conversationId: String,
                        totalBytes: Int64
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Media.Upload.Initialize.Reply.CreateHeaders, X.ChatMediaUploadInitializeResponse> {
                        try await self.contract.chat.media.upload.initialize.create(X.API.Chat.Media.Upload.Initialize.Request.Create(conversationId: conversationId, totalBytes: totalBytes))
                    }
                }

                public struct Item: Sendable {
                    let contract: X.API
                    let id: String
                    public func append(
                        conversationId: String,
                        media: X.API.Chat.Media.Upload.Request.Append.Media,
                        mediaHashKey: String,
                        segmentIndex: Int64
                    ) async throws(X.Failure) -> X.ChatMediaUploadAppendResponse {
                        try await self.contract.chat.media.upload.append(
                            id: self.id,
                            X.API.Chat.Media.Upload.Request.Append(conversationId: conversationId, media: media, mediaHashKey: mediaHashKey, segmentIndex: segmentIndex)
                        ).body
                    }
                    public func finalize(
                        conversationId: String,
                        mediaHashKey: String,
                        numParts: String,
                        messageId: String? = nil,
                        ttlMsec: String? = nil
                    ) async throws(X.Failure) -> X.ChatMediaUploadFinalizeResponse {
                        try await self.contract.chat.media.upload.finalize(
                            id: self.id,
                            X.API.Chat.Media.Upload.Request.Finalize(conversationId: conversationId, mediaHashKey: mediaHashKey, numParts: numParts, messageId: messageId, ttlMsec: ttlMsec)
                        ).body
                    }
                    public func appendReply(
                        conversationId: String,
                        media: X.API.Chat.Media.Upload.Request.Append.Media,
                        mediaHashKey: String,
                        segmentIndex: Int64
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Media.Upload.Reply.AppendHeaders, X.ChatMediaUploadAppendResponse> {
                        try await self.contract.chat.media.upload.append(
                            id: self.id,
                            X.API.Chat.Media.Upload.Request.Append(conversationId: conversationId, media: media, mediaHashKey: mediaHashKey, segmentIndex: segmentIndex)
                        )
                    }
                    public func finalizeReply(
                        conversationId: String,
                        mediaHashKey: String,
                        numParts: String,
                        messageId: String? = nil,
                        ttlMsec: String? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Media.Upload.Reply.FinalizeHeaders, X.ChatMediaUploadFinalizeResponse> {
                        try await self.contract.chat.media.upload.finalize(
                            id: self.id,
                            X.API.Chat.Media.Upload.Request.Finalize(conversationId: conversationId, mediaHashKey: mediaHashKey, numParts: numParts, messageId: messageId, ttlMsec: ttlMsec)
                        )
                    }
                }
            }
        }

        public struct MessageRequests: Sendable {
            let contract: X.API
            public func callAsFunction(_ id: String) -> X.Path.Chat.MessageRequests.Item { .init(contract: contract, id: id) }
            public func get(
                inboxType: X.API.Chat.MessageRequests.Request.GetQueryQuery.InboxType? = nil,
                maxResults: Int64? = nil,
                paginationToken: String? = nil,
                chatMessageRequestFields: X.Joined<X.API.Chat.MessageRequests.Request.GetQueryQuery.ChatMessageRequestFields>? = nil
            ) async throws(X.Failure) -> X.GetChatMessageRequestsResponse {
                try await self.contract.chat.messageRequests.get(
                    X.API.Chat.MessageRequests.Request.GetQueryQuery(inboxType: inboxType, maxResults: maxResults, paginationToken: paginationToken, chatMessageRequestFields: chatMessageRequestFields)
                ).body
            }
            public func getReply(
                inboxType: X.API.Chat.MessageRequests.Request.GetQueryQuery.InboxType? = nil,
                maxResults: Int64? = nil,
                paginationToken: String? = nil,
                chatMessageRequestFields: X.Joined<X.API.Chat.MessageRequests.Request.GetQueryQuery.ChatMessageRequestFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.MessageRequests.Reply.GetQueryHeaders, X.GetChatMessageRequestsResponse> {
                try await self.contract.chat.messageRequests.get(
                    X.API.Chat.MessageRequests.Request.GetQueryQuery(inboxType: inboxType, maxResults: maxResults, paginationToken: paginationToken, chatMessageRequestFields: chatMessageRequestFields)
                )
            }

            public struct Item: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    chatMessageRequestDetailFields: X.Joined<X.API.Chat.MessageRequests.Request.GetIdQuery.ChatMessageRequestDetailFields>? = nil
                ) async throws(X.Failure) -> X.GetChatMessageRequestResponse {
                    try await self.contract.chat.messageRequests.get(id: self.id, X.API.Chat.MessageRequests.Request.GetIdQuery(chatMessageRequestDetailFields: chatMessageRequestDetailFields)).body
                }
                public func accept() async throws(X.Failure) -> X.AcceptChatMessageRequestResponse { try await self.contract.chat.messageRequests.accept(id: self.id).body }
                public func getReply(
                    chatMessageRequestDetailFields: X.Joined<X.API.Chat.MessageRequests.Request.GetIdQuery.ChatMessageRequestDetailFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.MessageRequests.Reply.GetIdHeaders, X.GetChatMessageRequestResponse> {
                    try await self.contract.chat.messageRequests.get(id: self.id, X.API.Chat.MessageRequests.Request.GetIdQuery(chatMessageRequestDetailFields: chatMessageRequestDetailFields))
                }
                public func acceptReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.MessageRequests.Reply.AcceptHeaders, X.AcceptChatMessageRequestResponse> {
                    try await self.contract.chat.messageRequests.accept(id: self.id)
                }
            }
        }

        public struct Settings: Sendable {
            let contract: X.API
            public func get(chatSettingsFields: X.Joined<X.API.Chat.Settings.Request.GetQuery.ChatSettingsFields>? = nil) async throws(X.Failure) -> X.GetChatSettingsResponse {
                try await self.contract.chat.settings.get(X.API.Chat.Settings.Request.GetQuery(chatSettingsFields: chatSettingsFields)).body
            }
            public func replace(
                allowDmsFrom: X.API.Chat.Settings.Request.Replace.AllowDmsFrom? = nil,
                alwaysAllowDmsFromSubscribers: Bool? = nil,
                avSettings: X.UpdateChatSettingsAvSettings? = nil,
                dmQualityFilter: X.API.Chat.Settings.Request.Replace.DmQualityFilter? = nil,
                dmReceiptSettings: X.API.Chat.Settings.Request.Replace.DmReceiptSettings? = nil
            ) async throws(X.Failure) -> X.UpdateChatSettingsResponse {
                try await self.contract.chat.settings.replace(
                    X.API.Chat.Settings.Request.Replace(
                        allowDmsFrom: allowDmsFrom,
                        alwaysAllowDmsFromSubscribers: alwaysAllowDmsFromSubscribers,
                        avSettings: avSettings,
                        dmQualityFilter: dmQualityFilter,
                        dmReceiptSettings: dmReceiptSettings
                    )
                ).body
            }
            public func getReply(
                chatSettingsFields: X.Joined<X.API.Chat.Settings.Request.GetQuery.ChatSettingsFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Settings.Reply.GetHeaders, X.GetChatSettingsResponse> {
                try await self.contract.chat.settings.get(X.API.Chat.Settings.Request.GetQuery(chatSettingsFields: chatSettingsFields))
            }
            public func replaceReply(
                allowDmsFrom: X.API.Chat.Settings.Request.Replace.AllowDmsFrom? = nil,
                alwaysAllowDmsFromSubscribers: Bool? = nil,
                avSettings: X.UpdateChatSettingsAvSettings? = nil,
                dmQualityFilter: X.API.Chat.Settings.Request.Replace.DmQualityFilter? = nil,
                dmReceiptSettings: X.API.Chat.Settings.Request.Replace.DmReceiptSettings? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Settings.Reply.ReplaceHeaders, X.UpdateChatSettingsResponse> {
                try await self.contract.chat.settings.replace(
                    X.API.Chat.Settings.Request.Replace(
                        allowDmsFrom: allowDmsFrom,
                        alwaysAllowDmsFromSubscribers: alwaysAllowDmsFromSubscribers,
                        avSettings: avSettings,
                        dmQualityFilter: dmQualityFilter,
                        dmReceiptSettings: dmReceiptSettings
                    )
                )
            }
        }

        public struct MediaHashKey: Sendable {
            let contract: X.API
            let id: String
            let mediaHashKey: String
            public func get() async throws(X.Failure) -> [Byte] { try await self.contract.chat.media.get(id: self.id, mediaHashKey: self.mediaHashKey).body }
            public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Media.Reply.GetHeaders, [Byte]> {
                try await self.contract.chat.media.get(id: self.id, mediaHashKey: self.mediaHashKey)
            }
        }
    }
}

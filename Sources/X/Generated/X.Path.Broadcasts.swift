public import Form

extension X.Path {
    public struct Broadcasts: Sendable {
        let contract: X.API
        public var categories: X.Path.Broadcasts.Categories { .init(contract: contract) }
        public var chat: X.Path.Broadcasts.Chat { .init(contract: contract) }
        public var scheduled: X.Path.Broadcasts.Scheduled { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> X.Path.Broadcasts.Item { .init(contract: contract, id: id) }
        public func get(
            ids: X.Joined<String>? = nil,
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            broadcastFields: X.Joined<X.API.Broadcasts.Request.GetQueryQuery.BroadcastFields>? = nil
        ) async throws(X.Failure) -> X.ListBroadcastsResponse {
            try await self.contract.broadcasts.get(X.API.Broadcasts.Request.GetQueryQuery(ids: ids, maxResults: maxResults, paginationToken: paginationToken, broadcastFields: broadcastFields))
        }
        public func create(
            sourceId: String,
            additionalSourceIds: [String]? = nil,
            chatOption: Int64? = nil,
            liveCategoryId: String? = nil,
            locale: String? = nil,
            shouldNotTweet: Bool? = nil,
            title: String? = nil
        ) async throws(X.Failure) -> X.CreateBroadcastResponse {
            try await self.contract.broadcasts.create(
                X.API.Broadcasts.Request.Create(
                    sourceId: sourceId,
                    additionalSourceIds: additionalSourceIds,
                    chatOption: chatOption,
                    liveCategoryId: liveCategoryId,
                    locale: locale,
                    shouldNotTweet: shouldNotTweet,
                    title: title
                )
            )
        }

        public struct Categories: Sendable {
            let contract: X.API
            public func get() async throws(X.Failure) -> X.ListLiveCategoriesResponse { try await self.contract.broadcasts.categories.get() }
        }

        public struct Chat: Sendable {
            let contract: X.API
            public var moderators: X.Path.Broadcasts.Chat.Moderators { .init(contract: contract) }
            public var mutes: X.Path.Broadcasts.Chat.Mutes { .init(contract: contract) }

            public struct Moderators: Sendable {
                let contract: X.API
                public func callAsFunction(_ userId: String) -> X.Path.Broadcasts.Chat.Moderators.Item { .init(contract: contract, userId: userId) }
                public func get(
                    userFields: X.Joined<X.API.Broadcasts.Chat.Moderators.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Broadcasts.Chat.Moderators.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Broadcasts.Chat.Moderators.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> X.GetChatModeratorsResponse {
                    try await self.contract.broadcasts.chat.moderators.get(X.API.Broadcasts.Chat.Moderators.Request.GetQuery(userFields: userFields, expansions: expansions, postFields: postFields))
                }
                public func create(userId: String) async throws(X.Failure) -> X.AddChatModeratorResponse {
                    try await self.contract.broadcasts.chat.moderators.create(X.API.Broadcasts.Chat.Moderators.Request.Create(userId: userId))
                }

                public struct Item: Sendable {
                    let contract: X.API
                    let userId: String
                    public func delete() async throws(X.Failure) -> X.RemoveChatModeratorResponse { try await self.contract.broadcasts.chat.moderators.delete(userId: self.userId) }
                }
            }

            public struct Mutes: Sendable {
                let contract: X.API
                public func callAsFunction(_ userId: String) -> X.Path.Broadcasts.Chat.Mutes.Item { .init(contract: contract, userId: userId) }
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    broadcastChatMuteFields: X.Joined<String>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.Broadcasts.Chat.Mutes.Request.GetQuery.UserFields>? = nil
                ) async throws(X.Failure) -> X.GetChatMutedUsersResponse {
                    try await self.contract.broadcasts.chat.mutes.get(
                        X.API.Broadcasts.Chat.Mutes.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            broadcastChatMuteFields: broadcastChatMuteFields,
                            expansions: expansions,
                            userFields: userFields
                        )
                    )
                }
                public func create(
                    userId: String,
                    broadcastId: String? = nil,
                    endAtMs: String? = nil,
                    hostId: String? = nil,
                    messageId: String? = nil
                ) async throws(X.Failure) -> X.MuteChatUserResponse {
                    try await self.contract.broadcasts.chat.mutes.create(
                        X.API.Broadcasts.Chat.Mutes.Request.CreateRequest(userId: userId, broadcastId: broadcastId, endAtMs: endAtMs, hostId: hostId, messageId: messageId)
                    )
                }

                public struct Item: Sendable {
                    let contract: X.API
                    let userId: String
                    public func delete(broadcastId: String? = nil, hostId: String? = nil) async throws(X.Failure) -> X.UnmuteChatUserResponse {
                        try await self.contract.broadcasts.chat.mutes.delete(userId: self.userId, X.API.Broadcasts.Chat.Mutes.Request.DeleteUserIdQuery(broadcastId: broadcastId, hostId: hostId))
                    }
                }
            }
        }

        public struct Scheduled: Sendable {
            let contract: X.API
            public func callAsFunction(_ id: String) -> X.Path.Broadcasts.Scheduled.Item { .init(contract: contract, id: id) }
            public func get(
                maxResults: Int64? = nil,
                oldestStartTime: String? = nil,
                newestStartTime: String? = nil,
                paginationToken: String? = nil
            ) async throws(X.Failure) -> X.ListScheduledBroadcastsResponse {
                try await self.contract.broadcasts.scheduled.get(
                    X.API.Broadcasts.Scheduled.Request.GetQueryQuery(maxResults: maxResults, oldestStartTime: oldestStartTime, newestStartTime: newestStartTime, paginationToken: paginationToken)
                )
            }
            public func create(
                scheduledStartMs: String,
                sourceId: String,
                availableForReplay: Bool? = nil,
                chatOption: String? = nil,
                description: String? = nil,
                isLocked: Bool? = nil,
                liveCategoryId: String? = nil,
                locale: String? = nil,
                manualPublish: Bool? = nil,
                recurrence: X.CreateScheduledBroadcastRecurrence? = nil,
                scheduledEndMs: String? = nil,
                telecastId: String? = nil,
                thumbnailMediaId: String? = nil,
                title: String? = nil
            ) async throws(X.Failure) -> X.CreateScheduledBroadcastResponse {
                try await self.contract.broadcasts.scheduled.create(
                    X.API.Broadcasts.Scheduled.Request.Create(
                        scheduledStartMs: scheduledStartMs,
                        sourceId: sourceId,
                        availableForReplay: availableForReplay,
                        chatOption: chatOption,
                        description: description,
                        isLocked: isLocked,
                        liveCategoryId: liveCategoryId,
                        locale: locale,
                        manualPublish: manualPublish,
                        recurrence: recurrence,
                        scheduledEndMs: scheduledEndMs,
                        telecastId: telecastId,
                        thumbnailMediaId: thumbnailMediaId,
                        title: title
                    )
                )
            }

            public struct Item: Sendable {
                let contract: X.API
                let id: String
                public func get() async throws(X.Failure) -> X.GetScheduledBroadcastResponse { try await self.contract.broadcasts.scheduled.get(id: self.id) }
                public func replace(
                    scheduledBroadcastId: String,
                    scheduledEndMs: String,
                    scheduledStartMs: String,
                    availableForReplay: Bool? = nil,
                    chatOption: String? = nil,
                    description: String? = nil,
                    isLocked: Bool? = nil,
                    liveCategoryId: String? = nil,
                    locale: String? = nil,
                    manualPublish: Bool? = nil,
                    rollForward: Bool? = nil,
                    sourceId: String? = nil,
                    thumbnailMediaId: String? = nil,
                    title: String? = nil
                ) async throws(X.Failure) -> X.UpdateScheduledBroadcastResponse {
                    try await self.contract.broadcasts.scheduled.replace(
                        id: self.id,
                        X.API.Broadcasts.Scheduled.Request.Replace(
                            scheduledBroadcastId: scheduledBroadcastId,
                            scheduledEndMs: scheduledEndMs,
                            scheduledStartMs: scheduledStartMs,
                            availableForReplay: availableForReplay,
                            chatOption: chatOption,
                            description: description,
                            isLocked: isLocked,
                            liveCategoryId: liveCategoryId,
                            locale: locale,
                            manualPublish: manualPublish,
                            rollForward: rollForward,
                            sourceId: sourceId,
                            thumbnailMediaId: thumbnailMediaId,
                            title: title
                        )
                    )
                }
                public func delete(rollForward: Bool? = nil) async throws(X.Failure) -> X.DeleteScheduledBroadcastResponse {
                    try await self.contract.broadcasts.scheduled.delete(id: self.id, X.API.Broadcasts.Scheduled.Request.DeleteQuery(rollForward: rollForward))
                }
                public func live() async throws(X.Failure) -> X.GoLiveScheduledBroadcastResponse { try await self.contract.broadcasts.scheduled.live(id: self.id) }
            }
        }

        public struct Item: Sendable {
            let contract: X.API
            let id: String
            public var chat: X.Path.Broadcasts.Item.Chat { .init(contract: contract, id: id) }
            public var cohosts: X.Path.Broadcasts.Item.Cohosts { .init(contract: contract, id: id) }
            public var state: X.Path.Broadcasts.Item.State { .init(contract: contract, id: id) }
            public func message(_ messageId: String) -> X.Path.Broadcasts.Item.Message { .init(contract: contract, id: id, messageId: messageId) }
            public func user(_ userId: String) -> X.Path.Broadcasts.Item.User { .init(contract: contract, id: id, userId: userId) }
            public func get(broadcastFields: X.Joined<X.API.Broadcasts.Request.GetIdQuery.BroadcastFields>? = nil) async throws(X.Failure) -> X.GetBroadcastResponse {
                try await self.contract.broadcasts.get(id: self.id, X.API.Broadcasts.Request.GetIdQuery(broadcastFields: broadcastFields))
            }
            public func replace(chatOption: Int64? = nil, liveCategoryId: String? = nil, title: String? = nil) async throws(X.Failure) -> X.UpdateBroadcastResponse {
                try await self.contract.broadcasts.replace(id: self.id, X.API.Broadcasts.Request.Replace(chatOption: chatOption, liveCategoryId: liveCategoryId, title: title))
            }
            public func delete() async throws(X.Failure) -> X.DeleteBroadcastResponse { try await self.contract.broadcasts.delete(id: self.id) }

            public struct Chat: Sendable {
                let contract: X.API
                let id: String
                public var mutes: X.Path.Broadcasts.Item.Chat.Mutes { .init(contract: contract, id: id) }
                public func user(_ userId: String) -> X.Path.Broadcasts.Item.Chat.User { .init(contract: contract, id: id, userId: userId) }
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    broadcastChatMessageFields: X.Joined<X.API.Broadcasts.Chat.Request.GetQuery.BroadcastChatMessageFields>? = nil,
                    expansions: X.Joined<String>? = nil,
                    userFields: X.Joined<X.API.Broadcasts.Chat.Request.GetQuery.UserFields>? = nil
                ) async throws(X.Failure) -> X.GetBroadcastChatResponse {
                    try await self.contract.broadcasts.chat.get(
                        id: self.id,
                        X.API.Broadcasts.Chat.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            broadcastChatMessageFields: broadcastChatMessageFields,
                            expansions: expansions,
                            userFields: userFields
                        )
                    )
                }
                public func create(text: String, relaySource: String? = nil, relayUser: String? = nil, replyTo: String? = nil) async throws(X.Failure) -> X.SendBroadcastChatResponse {
                    try await self.contract.broadcasts.chat.create(id: self.id, X.API.Broadcasts.Chat.Request.Create(text: text, relaySource: relaySource, relayUser: relayUser, replyTo: replyTo))
                }

                public struct Mutes: Sendable {
                    let contract: X.API
                    let id: String
                    public func create(userId: String, endAtMs: String? = nil, messageId: String? = nil) async throws(X.Failure) -> X.MuteBroadcastChatUserResponse {
                        try await self.contract.broadcasts.chat.mutes.create(id: self.id, X.API.Broadcasts.Chat.Mutes.Request.CreateId(userId: userId, endAtMs: endAtMs, messageId: messageId))
                    }
                }

                public struct User: Sendable {
                    let contract: X.API
                    let id: String
                    let userId: String
                    public func delete() async throws(X.Failure) -> X.UnmuteBroadcastChatUserResponse { try await self.contract.broadcasts.chat.mutes.delete(id: self.id, userId: self.userId) }
                }
            }

            public struct Cohosts: Sendable {
                let contract: X.API
                let id: String
                public func get(broadcastCohostFields: X.Joined<X.API.Broadcasts.Cohosts.Request.GetQuery.BroadcastCohostFields>? = nil) async throws(X.Failure) -> X.GetBroadcastCohostsResponse {
                    try await self.contract.broadcasts.cohosts.get(id: self.id, X.API.Broadcasts.Cohosts.Request.GetQuery(broadcastCohostFields: broadcastCohostFields))
                }
                public func create(userId: String) async throws(X.Failure) -> X.InviteBroadcastCohostResponse {
                    try await self.contract.broadcasts.cohosts.create(id: self.id, X.API.Broadcasts.Cohosts.Request.Create(userId: userId))
                }
            }

            public struct State: Sendable {
                let contract: X.API
                let id: String
                public func replace(
                    state: String,
                    chatOption: Int64? = nil,
                    locale: String? = nil,
                    shouldNotTweet: Bool? = nil,
                    title: String? = nil
                ) async throws(X.Failure) -> X.UpdateBroadcastStateResponse {
                    try await self.contract.broadcasts.state.replace(
                        id: self.id,
                        X.API.Broadcasts.State.Request.Replace(state: state, chatOption: chatOption, locale: locale, shouldNotTweet: shouldNotTweet, title: title)
                    )
                }
            }

            public struct Message: Sendable {
                let contract: X.API
                let id: String
                let messageId: String
                public func delete() async throws(X.Failure) -> X.DeleteBroadcastChatMessageResponse { try await self.contract.broadcasts.chat.delete(id: self.id, messageId: self.messageId) }
            }

            public struct User: Sendable {
                let contract: X.API
                let id: String
                let userId: String
                public func replace(onAir: Bool) async throws(X.Failure) -> X.UpdateBroadcastCohostResponse {
                    try await self.contract.broadcasts.cohosts.replace(id: self.id, userId: self.userId, X.API.Broadcasts.Cohosts.Request.Replace(onAir: onAir))
                }
                public func delete() async throws(X.Failure) -> X.RemoveBroadcastCohostResponse { try await self.contract.broadcasts.cohosts.delete(id: self.id, userId: self.userId) }
            }
        }
    }
}

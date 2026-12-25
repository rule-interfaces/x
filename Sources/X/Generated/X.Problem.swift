public import JSON

extension X {
    public enum Problem: Hashable, Sendable, JSON.Coded {
        indirect case resourceNotFoundProblem(X.ResourceNotFoundProblem)
        indirect case invalidRequestProblem(X.InvalidRequestProblem)
        indirect case notAuthorizedForResourceProblem(X.NotAuthorizedForResourceProblem)
        indirect case notAuthorizedForFieldProblem(X.NotAuthorizedForFieldProblem)
        indirect case fieldUnauthorizedProblem(X.FieldUnauthorizedProblem)
        indirect case fieldHydrationFailureProblem(X.FieldHydrationFailureProblem)
        indirect case resourceUnavailableProblem(X.ResourceUnavailableProblem)
        indirect case disallowedResourceProblem(X.DisallowedResourceProblem)
        indirect case recipientNotMessageableProblem(X.RecipientNotMessageableProblem)
        indirect case internalErrorProblem(X.InternalErrorProblem)
        indirect case missingScopesProblem(X.MissingScopesProblem)
        indirect case unsupportedAuthenticationProblem(X.UnsupportedAuthenticationProblem)
        indirect case clientForbiddenProblem(X.ClientForbiddenProblem)
        indirect case creditsDepletedProblem(X.CreditsDepletedProblem)
        indirect case spendCapReachedProblem(X.SpendCapReachedProblem)
        indirect case usageCappedProblem(X.UsageCappedProblem)
        indirect case userSuspendedProblem(X.UserSuspendedProblem)
        indirect case userDeactivatedProblem(X.UserDeactivatedProblem)
        indirect case responseTooLargeProblem(X.ResponseTooLargeProblem)
        indirect case idempotencyKeyMismatchProblem(X.IdempotencyKeyMismatchProblem)
        indirect case idempotencyConflictProblem(X.IdempotencyConflictProblem)
        indirect case idempotencyResponseUnavailableProblem(X.IdempotencyResponseUnavailableProblem)
        indirect case genericProblem(X.GenericProblem)
        indirect case tooManyRequestsProblem(X.TooManyRequestsProblem)
        indirect case chatPermissionsUnavailableProblem(X.ChatPermissionsUnavailableProblem)
        indirect case conversationKeyOutOfDateProblem(X.ConversationKeyOutOfDateProblem)
        indirect case encryptionRequiredProblem(X.EncryptionRequiredProblem)
        indirect case messageRequestNotSupportedProblem(X.MessageRequestNotSupportedProblem)
        indirect case recipientKeyChangedProblem(X.RecipientKeyChangedProblem)
        indirect case recipientXchatSetupRequiredProblem(X.RecipientXchatSetupRequiredProblem)
        indirect case unencryptedSendNotAllowedProblem(X.UnencryptedSendNotAllowedProblem)
        indirect case xchatSetupRequiredProblem(X.XchatSetupRequiredProblem)
        indirect case connectedAppKeysRequiredProblem(X.ConnectedAppKeysRequiredProblem)
        indirect case dmBadAttachmentProblem(X.DmBadAttachmentProblem)
        indirect case dmBadCtaProblem(X.DmBadCtaProblem)
        indirect case dmBadCustomProfileProblem(X.DmBadCustomProfileProblem)
        indirect case dmBadMediaProblem(X.DmBadMediaProblem)
        indirect case dmBadQuickReplyProblem(X.DmBadQuickReplyProblem)
        indirect case dmBadUrlProblem(X.DmBadUrlProblem)
        indirect case dmConversationNameTooLongProblem(X.DmConversationNameTooLongProblem)
        indirect case dmConversationNotFoundProblem(X.DmConversationNotFoundProblem)
        indirect case dmDuplicateProblem(X.DmDuplicateProblem)
        indirect case dmInactiveDeviceProblem(X.DmInactiveDeviceProblem)
        indirect case dmNotDeliveredProblem(X.DmNotDeliveredProblem)
        indirect case dmNotFoundProblem(X.DmNotFoundProblem)
        indirect case dmNotOwnerProblem(X.DmNotOwnerProblem)
        indirect case dmParticipantNotAddedProblem(X.DmParticipantNotAddedProblem)
        indirect case dmParticipantNotFoundProblem(X.DmParticipantNotFoundProblem)
        indirect case dmParticipantRestrictedProblem(X.DmParticipantRestrictedProblem)
        indirect case dmParticipantUnavailableProblem(X.DmParticipantUnavailableProblem)
        indirect case dmRateLimitedProblem(X.DmRateLimitedProblem)
        indirect case dmRecipientBlocksSenderProblem(X.DmRecipientBlocksSenderProblem)
        indirect case dmRecipientCannotReceiveProblem(X.DmRecipientCannotReceiveProblem)
        indirect case dmRecipientEncryptedUnavailableProblem(X.DmRecipientEncryptedUnavailableProblem)
        indirect case dmRecipientNotAcceptingProblem(X.DmRecipientNotAcceptingProblem)
        indirect case dmRecipientNotFoundProblem(X.DmRecipientNotFoundProblem)
        indirect case dmRecipientRestrictsGroupsProblem(X.DmRecipientRestrictsGroupsProblem)
        indirect case dmRecipientUnavailableProblem(X.DmRecipientUnavailableProblem)
        indirect case dmRequestInProgressProblem(X.DmRequestInProgressProblem)
        indirect case dmSafetyLimitedProblem(X.DmSafetyLimitedProblem)
        indirect case dmSafetyRejectedProblem(X.DmSafetyRejectedProblem)
        indirect case dmSenderBlocksRecipientProblem(X.DmSenderBlocksRecipientProblem)
        indirect case dmSenderDeclinedDmsProblem(X.DmSenderDeclinedDmsProblem)
        indirect case dmSenderDmsClosedProblem(X.DmSenderDmsClosedProblem)
        indirect case dmSenderEncryptedUnavailableProblem(X.DmSenderEncryptedUnavailableProblem)
        indirect case dmSenderNotInConversationProblem(X.DmSenderNotInConversationProblem)
        indirect case dmSenderNotPermittedProblem(X.DmSenderNotPermittedProblem)
        indirect case dmSenderNotVerifiedProblem(X.DmSenderNotVerifiedProblem)
        indirect case dmSenderPhoneRequiredProblem(X.DmSenderPhoneRequiredProblem)
        indirect case dmSenderReadOnlyProblem(X.DmSenderReadOnlyProblem)
        indirect case dmSenderUnavailableProblem(X.DmSenderUnavailableProblem)
        indirect case dmTextEmptyProblem(X.DmTextEmptyProblem)
        indirect case dmTextTooLongProblem(X.DmTextTooLongProblem)
        indirect case dmTooFewParticipantsProblem(X.DmTooFewParticipantsProblem)
        indirect case dmTooManyParticipantsProblem(X.DmTooManyParticipantsProblem)
        indirect case dmUnsupportedMessageProblem(X.DmUnsupportedMessageProblem)
        indirect case duplicateRuleProblem(X.DuplicateRuleProblem)
        indirect case invalidRuleProblem(X.InvalidRuleProblem)
        case other(JSON)
        public static var coder: X.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/usage-capped") { return .usageCappedProblem(try X.UsageCappedProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/resource-not-found") {
                        return .resourceNotFoundProblem(try X.ResourceNotFoundProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/not-authorized-for-resource") {
                        return .notAuthorizedForResourceProblem(try X.NotAuthorizedForResourceProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/not-authorized-for-field") {
                        return .notAuthorizedForFieldProblem(try X.NotAuthorizedForFieldProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/field-unauthorized") {
                        return .fieldUnauthorizedProblem(try X.FieldUnauthorizedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/field-hydration-failure") {
                        return .fieldHydrationFailureProblem(try X.FieldHydrationFailureProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/resource-unavailable") {
                        return .resourceUnavailableProblem(try X.ResourceUnavailableProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/missing-scopes") { return .missingScopesProblem(try X.MissingScopesProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/client-forbidden") {
                        return .clientForbiddenProblem(try X.ClientForbiddenProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/credits-depleted") {
                        return .creditsDepletedProblem(try X.CreditsDepletedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/invalid-request") { return .invalidRequestProblem(try X.InvalidRequestProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/disallowed-resource") {
                        return .disallowedResourceProblem(try X.DisallowedResourceProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/recipient-not-messageable") {
                        return .recipientNotMessageableProblem(try X.RecipientNotMessageableProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/internal-error") { return .internalErrorProblem(try X.InternalErrorProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/unsupported-authentication") {
                        return .unsupportedAuthenticationProblem(try X.UnsupportedAuthenticationProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/spend-cap-reached") {
                        return .spendCapReachedProblem(try X.SpendCapReachedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/user-suspended") { return .userSuspendedProblem(try X.UserSuspendedProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/user-deactivated") {
                        return .userDeactivatedProblem(try X.UserDeactivatedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/response-too-large") {
                        return .responseTooLargeProblem(try X.ResponseTooLargeProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/idempotency-key-mismatch") {
                        return .idempotencyKeyMismatchProblem(try X.IdempotencyKeyMismatchProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/idempotency-conflict") {
                        return .idempotencyConflictProblem(try X.IdempotencyConflictProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/idempotency-response-unavailable") {
                        return .idempotencyResponseUnavailableProblem(try X.IdempotencyResponseUnavailableProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("about:blank") { return .genericProblem(try X.GenericProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/too-many-requests") {
                        return .tooManyRequestsProblem(try X.TooManyRequestsProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/chat-permissions-unavailable") {
                        return .chatPermissionsUnavailableProblem(try X.ChatPermissionsUnavailableProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/conversation-key-out-of-date") {
                        return .conversationKeyOutOfDateProblem(try X.ConversationKeyOutOfDateProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/encryption-required") {
                        return .encryptionRequiredProblem(try X.EncryptionRequiredProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/message-request-not-supported") {
                        return .messageRequestNotSupportedProblem(try X.MessageRequestNotSupportedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/recipient-key-changed") {
                        return .recipientKeyChangedProblem(try X.RecipientKeyChangedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/recipient-xchat-setup-required") {
                        return .recipientXchatSetupRequiredProblem(try X.RecipientXchatSetupRequiredProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/unencrypted-send-not-allowed") {
                        return .unencryptedSendNotAllowedProblem(try X.UnencryptedSendNotAllowedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/xchat-setup-required") {
                        return .xchatSetupRequiredProblem(try X.XchatSetupRequiredProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/connected-app-keys-required") {
                        return .connectedAppKeysRequiredProblem(try X.ConnectedAppKeysRequiredProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-bad-attachment") {
                        return .dmBadAttachmentProblem(try X.DmBadAttachmentProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-bad-cta") { return .dmBadCtaProblem(try X.DmBadCtaProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-bad-custom-profile") {
                        return .dmBadCustomProfileProblem(try X.DmBadCustomProfileProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-bad-media") { return .dmBadMediaProblem(try X.DmBadMediaProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-bad-quick-reply") {
                        return .dmBadQuickReplyProblem(try X.DmBadQuickReplyProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-bad-url") { return .dmBadUrlProblem(try X.DmBadUrlProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-conversation-name-too-long") {
                        return .dmConversationNameTooLongProblem(try X.DmConversationNameTooLongProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-conversation-not-found") {
                        return .dmConversationNotFoundProblem(try X.DmConversationNotFoundProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-duplicate") { return .dmDuplicateProblem(try X.DmDuplicateProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-inactive-device") {
                        return .dmInactiveDeviceProblem(try X.DmInactiveDeviceProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-not-delivered") { return .dmNotDeliveredProblem(try X.DmNotDeliveredProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-not-found") { return .dmNotFoundProblem(try X.DmNotFoundProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-not-owner") { return .dmNotOwnerProblem(try X.DmNotOwnerProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-participant-not-added") {
                        return .dmParticipantNotAddedProblem(try X.DmParticipantNotAddedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-participant-not-found") {
                        return .dmParticipantNotFoundProblem(try X.DmParticipantNotFoundProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-participant-restricted") {
                        return .dmParticipantRestrictedProblem(try X.DmParticipantRestrictedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-participant-unavailable") {
                        return .dmParticipantUnavailableProblem(try X.DmParticipantUnavailableProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-rate-limited") { return .dmRateLimitedProblem(try X.DmRateLimitedProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-recipient-blocks-sender") {
                        return .dmRecipientBlocksSenderProblem(try X.DmRecipientBlocksSenderProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-recipient-cannot-receive") {
                        return .dmRecipientCannotReceiveProblem(try X.DmRecipientCannotReceiveProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-recipient-encrypted-unavailable") {
                        return .dmRecipientEncryptedUnavailableProblem(try X.DmRecipientEncryptedUnavailableProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-recipient-not-accepting") {
                        return .dmRecipientNotAcceptingProblem(try X.DmRecipientNotAcceptingProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-recipient-not-found") {
                        return .dmRecipientNotFoundProblem(try X.DmRecipientNotFoundProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-recipient-restricts-groups") {
                        return .dmRecipientRestrictsGroupsProblem(try X.DmRecipientRestrictsGroupsProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-recipient-unavailable") {
                        return .dmRecipientUnavailableProblem(try X.DmRecipientUnavailableProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-request-in-progress") {
                        return .dmRequestInProgressProblem(try X.DmRequestInProgressProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-safety-limited") {
                        return .dmSafetyLimitedProblem(try X.DmSafetyLimitedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-safety-rejected") {
                        return .dmSafetyRejectedProblem(try X.DmSafetyRejectedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-sender-blocks-recipient") {
                        return .dmSenderBlocksRecipientProblem(try X.DmSenderBlocksRecipientProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-sender-declined-dms") {
                        return .dmSenderDeclinedDmsProblem(try X.DmSenderDeclinedDmsProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-sender-dms-closed") {
                        return .dmSenderDmsClosedProblem(try X.DmSenderDmsClosedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-sender-encrypted-unavailable") {
                        return .dmSenderEncryptedUnavailableProblem(try X.DmSenderEncryptedUnavailableProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-sender-not-in-conversation") {
                        return .dmSenderNotInConversationProblem(try X.DmSenderNotInConversationProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-sender-not-permitted") {
                        return .dmSenderNotPermittedProblem(try X.DmSenderNotPermittedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-sender-not-verified") {
                        return .dmSenderNotVerifiedProblem(try X.DmSenderNotVerifiedProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-sender-phone-required") {
                        return .dmSenderPhoneRequiredProblem(try X.DmSenderPhoneRequiredProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-sender-read-only") {
                        return .dmSenderReadOnlyProblem(try X.DmSenderReadOnlyProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-sender-unavailable") {
                        return .dmSenderUnavailableProblem(try X.DmSenderUnavailableProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-text-empty") { return .dmTextEmptyProblem(try X.DmTextEmptyProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-text-too-long") { return .dmTextTooLongProblem(try X.DmTextTooLongProblem.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-too-few-participants") {
                        return .dmTooFewParticipantsProblem(try X.DmTooFewParticipantsProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-too-many-participants") {
                        return .dmTooManyParticipantsProblem(try X.DmTooManyParticipantsProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.x.com/2/problems/dm-unsupported-message") {
                        return .dmUnsupportedMessageProblem(try X.DmUnsupportedMessageProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.twitter.com/2/problems/duplicate-rules") {
                        return .duplicateRuleProblem(try X.DuplicateRuleProblem.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("https://api.twitter.com/2/problems/invalid-rules") { return .invalidRuleProblem(try X.InvalidRuleProblem.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .resourceNotFoundProblem(let value): try X.ResourceNotFoundProblem.coder.json(value)
                    case .invalidRequestProblem(let value): try X.InvalidRequestProblem.coder.json(value)
                    case .notAuthorizedForResourceProblem(let value): try X.NotAuthorizedForResourceProblem.coder.json(value)
                    case .notAuthorizedForFieldProblem(let value): try X.NotAuthorizedForFieldProblem.coder.json(value)
                    case .fieldUnauthorizedProblem(let value): try X.FieldUnauthorizedProblem.coder.json(value)
                    case .fieldHydrationFailureProblem(let value): try X.FieldHydrationFailureProblem.coder.json(value)
                    case .resourceUnavailableProblem(let value): try X.ResourceUnavailableProblem.coder.json(value)
                    case .disallowedResourceProblem(let value): try X.DisallowedResourceProblem.coder.json(value)
                    case .recipientNotMessageableProblem(let value): try X.RecipientNotMessageableProblem.coder.json(value)
                    case .internalErrorProblem(let value): try X.InternalErrorProblem.coder.json(value)
                    case .missingScopesProblem(let value): try X.MissingScopesProblem.coder.json(value)
                    case .unsupportedAuthenticationProblem(let value): try X.UnsupportedAuthenticationProblem.coder.json(value)
                    case .clientForbiddenProblem(let value): try X.ClientForbiddenProblem.coder.json(value)
                    case .creditsDepletedProblem(let value): try X.CreditsDepletedProblem.coder.json(value)
                    case .spendCapReachedProblem(let value): try X.SpendCapReachedProblem.coder.json(value)
                    case .usageCappedProblem(let value): try X.UsageCappedProblem.coder.json(value)
                    case .userSuspendedProblem(let value): try X.UserSuspendedProblem.coder.json(value)
                    case .userDeactivatedProblem(let value): try X.UserDeactivatedProblem.coder.json(value)
                    case .responseTooLargeProblem(let value): try X.ResponseTooLargeProblem.coder.json(value)
                    case .idempotencyKeyMismatchProblem(let value): try X.IdempotencyKeyMismatchProblem.coder.json(value)
                    case .idempotencyConflictProblem(let value): try X.IdempotencyConflictProblem.coder.json(value)
                    case .idempotencyResponseUnavailableProblem(let value): try X.IdempotencyResponseUnavailableProblem.coder.json(value)
                    case .genericProblem(let value): try X.GenericProblem.coder.json(value)
                    case .tooManyRequestsProblem(let value): try X.TooManyRequestsProblem.coder.json(value)
                    case .chatPermissionsUnavailableProblem(let value): try X.ChatPermissionsUnavailableProblem.coder.json(value)
                    case .conversationKeyOutOfDateProblem(let value): try X.ConversationKeyOutOfDateProblem.coder.json(value)
                    case .encryptionRequiredProblem(let value): try X.EncryptionRequiredProblem.coder.json(value)
                    case .messageRequestNotSupportedProblem(let value): try X.MessageRequestNotSupportedProblem.coder.json(value)
                    case .recipientKeyChangedProblem(let value): try X.RecipientKeyChangedProblem.coder.json(value)
                    case .recipientXchatSetupRequiredProblem(let value): try X.RecipientXchatSetupRequiredProblem.coder.json(value)
                    case .unencryptedSendNotAllowedProblem(let value): try X.UnencryptedSendNotAllowedProblem.coder.json(value)
                    case .xchatSetupRequiredProblem(let value): try X.XchatSetupRequiredProblem.coder.json(value)
                    case .connectedAppKeysRequiredProblem(let value): try X.ConnectedAppKeysRequiredProblem.coder.json(value)
                    case .dmBadAttachmentProblem(let value): try X.DmBadAttachmentProblem.coder.json(value)
                    case .dmBadCtaProblem(let value): try X.DmBadCtaProblem.coder.json(value)
                    case .dmBadCustomProfileProblem(let value): try X.DmBadCustomProfileProblem.coder.json(value)
                    case .dmBadMediaProblem(let value): try X.DmBadMediaProblem.coder.json(value)
                    case .dmBadQuickReplyProblem(let value): try X.DmBadQuickReplyProblem.coder.json(value)
                    case .dmBadUrlProblem(let value): try X.DmBadUrlProblem.coder.json(value)
                    case .dmConversationNameTooLongProblem(let value): try X.DmConversationNameTooLongProblem.coder.json(value)
                    case .dmConversationNotFoundProblem(let value): try X.DmConversationNotFoundProblem.coder.json(value)
                    case .dmDuplicateProblem(let value): try X.DmDuplicateProblem.coder.json(value)
                    case .dmInactiveDeviceProblem(let value): try X.DmInactiveDeviceProblem.coder.json(value)
                    case .dmNotDeliveredProblem(let value): try X.DmNotDeliveredProblem.coder.json(value)
                    case .dmNotFoundProblem(let value): try X.DmNotFoundProblem.coder.json(value)
                    case .dmNotOwnerProblem(let value): try X.DmNotOwnerProblem.coder.json(value)
                    case .dmParticipantNotAddedProblem(let value): try X.DmParticipantNotAddedProblem.coder.json(value)
                    case .dmParticipantNotFoundProblem(let value): try X.DmParticipantNotFoundProblem.coder.json(value)
                    case .dmParticipantRestrictedProblem(let value): try X.DmParticipantRestrictedProblem.coder.json(value)
                    case .dmParticipantUnavailableProblem(let value): try X.DmParticipantUnavailableProblem.coder.json(value)
                    case .dmRateLimitedProblem(let value): try X.DmRateLimitedProblem.coder.json(value)
                    case .dmRecipientBlocksSenderProblem(let value): try X.DmRecipientBlocksSenderProblem.coder.json(value)
                    case .dmRecipientCannotReceiveProblem(let value): try X.DmRecipientCannotReceiveProblem.coder.json(value)
                    case .dmRecipientEncryptedUnavailableProblem(let value): try X.DmRecipientEncryptedUnavailableProblem.coder.json(value)
                    case .dmRecipientNotAcceptingProblem(let value): try X.DmRecipientNotAcceptingProblem.coder.json(value)
                    case .dmRecipientNotFoundProblem(let value): try X.DmRecipientNotFoundProblem.coder.json(value)
                    case .dmRecipientRestrictsGroupsProblem(let value): try X.DmRecipientRestrictsGroupsProblem.coder.json(value)
                    case .dmRecipientUnavailableProblem(let value): try X.DmRecipientUnavailableProblem.coder.json(value)
                    case .dmRequestInProgressProblem(let value): try X.DmRequestInProgressProblem.coder.json(value)
                    case .dmSafetyLimitedProblem(let value): try X.DmSafetyLimitedProblem.coder.json(value)
                    case .dmSafetyRejectedProblem(let value): try X.DmSafetyRejectedProblem.coder.json(value)
                    case .dmSenderBlocksRecipientProblem(let value): try X.DmSenderBlocksRecipientProblem.coder.json(value)
                    case .dmSenderDeclinedDmsProblem(let value): try X.DmSenderDeclinedDmsProblem.coder.json(value)
                    case .dmSenderDmsClosedProblem(let value): try X.DmSenderDmsClosedProblem.coder.json(value)
                    case .dmSenderEncryptedUnavailableProblem(let value): try X.DmSenderEncryptedUnavailableProblem.coder.json(value)
                    case .dmSenderNotInConversationProblem(let value): try X.DmSenderNotInConversationProblem.coder.json(value)
                    case .dmSenderNotPermittedProblem(let value): try X.DmSenderNotPermittedProblem.coder.json(value)
                    case .dmSenderNotVerifiedProblem(let value): try X.DmSenderNotVerifiedProblem.coder.json(value)
                    case .dmSenderPhoneRequiredProblem(let value): try X.DmSenderPhoneRequiredProblem.coder.json(value)
                    case .dmSenderReadOnlyProblem(let value): try X.DmSenderReadOnlyProblem.coder.json(value)
                    case .dmSenderUnavailableProblem(let value): try X.DmSenderUnavailableProblem.coder.json(value)
                    case .dmTextEmptyProblem(let value): try X.DmTextEmptyProblem.coder.json(value)
                    case .dmTextTooLongProblem(let value): try X.DmTextTooLongProblem.coder.json(value)
                    case .dmTooFewParticipantsProblem(let value): try X.DmTooFewParticipantsProblem.coder.json(value)
                    case .dmTooManyParticipantsProblem(let value): try X.DmTooManyParticipantsProblem.coder.json(value)
                    case .dmUnsupportedMessageProblem(let value): try X.DmUnsupportedMessageProblem.coder.json(value)
                    case .duplicateRuleProblem(let value): try X.DuplicateRuleProblem.coder.json(value)
                    case .invalidRuleProblem(let value): try X.InvalidRuleProblem.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

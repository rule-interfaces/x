#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import X_Contracts_1

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XContracts1.Account.Get.route", expected: 2) { Benchmark.consume(XContracts1.Account.Get.route) }
            Self.record("XContracts1.Account.Create.route", expected: 2) { Benchmark.consume(XContracts1.Account.Create.route) }
            Self.record("XContracts1.AccountActivity.Subscriptions.Count.Get.route", expected: 3) { Benchmark.consume(XContracts1.AccountActivity.Subscriptions.Count.Get.route) }
            Self.record("XContracts1.AccountActivity.Webhooks.Subscriptions.All.List.Get.route", expected: 4) {
                Benchmark.consume(XContracts1.AccountActivity.Webhooks.Subscriptions.All.List.Get.route)
            }
            Self.record("XContracts1.AccountActivity.Webhooks.Subscriptions.All.Get.route", expected: 4) { Benchmark.consume(XContracts1.AccountActivity.Webhooks.Subscriptions.All.Get.route) }
            Self.record("XContracts1.AccountActivity.Webhooks.Subscriptions.All.Create.route", expected: 4) { Benchmark.consume(XContracts1.AccountActivity.Webhooks.Subscriptions.All.Create.route) }
            Self.record("XContracts1.AccountActivity.Webhooks.Subscriptions.All.Delete.route", expected: 5) { Benchmark.consume(XContracts1.AccountActivity.Webhooks.Subscriptions.All.Delete.route) }
            Self.record("XContracts1.Activity.Stream.Get.route", expected: 2) { Benchmark.consume(XContracts1.Activity.Stream.Get.route) }
            Self.record("XContracts1.Activity.Subscriptions.Get.route", expected: 2) { Benchmark.consume(XContracts1.Activity.Subscriptions.Get.route) }
            Self.record("XContracts1.Activity.Subscriptions.Create.route", expected: 2) { Benchmark.consume(XContracts1.Activity.Subscriptions.Create.route) }
            Self.record("XContracts1.Activity.Subscriptions.DeleteQuery.route", expected: 2) { Benchmark.consume(XContracts1.Activity.Subscriptions.DeleteQuery.route) }
            Self.record("XContracts1.Activity.Subscriptions.Replace.route", expected: 2) { Benchmark.consume(XContracts1.Activity.Subscriptions.Replace.route) }
            Self.record("XContracts1.Activity.Subscriptions.DeleteSubscriptionId.route", expected: 2) { Benchmark.consume(XContracts1.Activity.Subscriptions.DeleteSubscriptionId.route) }
            Self.record("XContracts1.Articles.Draft.Create.route", expected: 2) { Benchmark.consume(XContracts1.Articles.Draft.Create.route) }
            Self.record("XContracts1.Articles.Publish.route", expected: 3) { Benchmark.consume(XContracts1.Articles.Publish.route) }
            Self.record("XContracts1.Bots.Token.Create.route", expected: 3) { Benchmark.consume(XContracts1.Bots.Token.Create.route) }
            Self.record("XContracts1.Bots.Token.Delete.route", expected: 3) { Benchmark.consume(XContracts1.Bots.Token.Delete.route) }
            Self.record("XContracts1.Bots.Get.route", expected: 2) { Benchmark.consume(XContracts1.Bots.Get.route) }
            Self.record("XContracts1.Bots.Create.route", expected: 2) { Benchmark.consume(XContracts1.Bots.Create.route) }
            Self.record("XContracts1.Bots.Replace.route", expected: 2) { Benchmark.consume(XContracts1.Bots.Replace.route) }
            Self.record("XContracts1.Bots.Delete.route", expected: 2) { Benchmark.consume(XContracts1.Bots.Delete.route) }
            Self.record("XContracts1.Broadcasts.Categories.Get.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Categories.Get.route) }
            Self.record("XContracts1.Broadcasts.Chat.Moderators.Get.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Chat.Moderators.Get.route) }
            Self.record("XContracts1.Broadcasts.Chat.Moderators.Create.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Chat.Moderators.Create.route) }
            Self.record("XContracts1.Broadcasts.Chat.Moderators.Delete.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Chat.Moderators.Delete.route) }
            Self.record("XContracts1.Broadcasts.Chat.Mutes.Get.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Chat.Mutes.Get.route) }
            Self.record("XContracts1.Broadcasts.Chat.Mutes.CreateRequest.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Chat.Mutes.CreateRequest.route) }
            Self.record("XContracts1.Broadcasts.Chat.Mutes.DeleteUserId.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Chat.Mutes.DeleteUserId.route) }
            Self.record("XContracts1.Broadcasts.Chat.Mutes.CreateId.route", expected: 3) { Benchmark.consume(XContracts1.Broadcasts.Chat.Mutes.CreateId.route) }
            Self.record("XContracts1.Broadcasts.Chat.Mutes.DeleteId.route", expected: 3) { Benchmark.consume(XContracts1.Broadcasts.Chat.Mutes.DeleteId.route) }
            Self.record("XContracts1.Broadcasts.Chat.Get.route", expected: 3) { Benchmark.consume(XContracts1.Broadcasts.Chat.Get.route) }
            Self.record("XContracts1.Broadcasts.Chat.Create.route", expected: 3) { Benchmark.consume(XContracts1.Broadcasts.Chat.Create.route) }
            Self.record("XContracts1.Broadcasts.Chat.Delete.route", expected: 3) { Benchmark.consume(XContracts1.Broadcasts.Chat.Delete.route) }
            Self.record("XContracts1.Broadcasts.Scheduled.GetQuery.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Scheduled.GetQuery.route) }
            Self.record("XContracts1.Broadcasts.Scheduled.Create.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Scheduled.Create.route) }
            Self.record("XContracts1.Broadcasts.Scheduled.GetId.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Scheduled.GetId.route) }
            Self.record("XContracts1.Broadcasts.Scheduled.Replace.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Scheduled.Replace.route) }
            Self.record("XContracts1.Broadcasts.Scheduled.Delete.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Scheduled.Delete.route) }
            Self.record("XContracts1.Broadcasts.Scheduled.Live.route", expected: 3) { Benchmark.consume(XContracts1.Broadcasts.Scheduled.Live.route) }
            Self.record("XContracts1.Broadcasts.Cohosts.Get.route", expected: 3) { Benchmark.consume(XContracts1.Broadcasts.Cohosts.Get.route) }
            Self.record("XContracts1.Broadcasts.Cohosts.Create.route", expected: 3) { Benchmark.consume(XContracts1.Broadcasts.Cohosts.Create.route) }
            Self.record("XContracts1.Broadcasts.Cohosts.Replace.route", expected: 3) { Benchmark.consume(XContracts1.Broadcasts.Cohosts.Replace.route) }
            Self.record("XContracts1.Broadcasts.Cohosts.Delete.route", expected: 3) { Benchmark.consume(XContracts1.Broadcasts.Cohosts.Delete.route) }
            Self.record("XContracts1.Broadcasts.State.Replace.route", expected: 3) { Benchmark.consume(XContracts1.Broadcasts.State.Replace.route) }
            Self.record("XContracts1.Broadcasts.GetQuery.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.GetQuery.route) }
            Self.record("XContracts1.Broadcasts.Create.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Create.route) }
            Self.record("XContracts1.Broadcasts.GetId.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.GetId.route) }
            Self.record("XContracts1.Broadcasts.Replace.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Replace.route) }
            Self.record("XContracts1.Broadcasts.Delete.route", expected: 2) { Benchmark.consume(XContracts1.Broadcasts.Delete.route) }
            Self.record("XContracts1.Calls.Calendar.Link.Create.route", expected: 2) { Benchmark.consume(XContracts1.Calls.Calendar.Link.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("XContracts1.Calls.Calendar.Link.Delete.route", expected: 2) { Benchmark.consume(XContracts1.Calls.Calendar.Link.Delete.route) }
            Self.record("XContracts1.Calls.Calendar.Links.Get.route", expected: 2) { Benchmark.consume(XContracts1.Calls.Calendar.Links.Get.route) }
            Self.record("XContracts1.Calls.Scheduled.GetQuery.route", expected: 2) { Benchmark.consume(XContracts1.Calls.Scheduled.GetQuery.route) }
            Self.record("XContracts1.Calls.Scheduled.Create.route", expected: 2) { Benchmark.consume(XContracts1.Calls.Scheduled.Create.route) }
            Self.record("XContracts1.Calls.Scheduled.GetId.route", expected: 2) { Benchmark.consume(XContracts1.Calls.Scheduled.GetId.route) }
            Self.record("XContracts1.Calls.Scheduled.Replace.route", expected: 2) { Benchmark.consume(XContracts1.Calls.Scheduled.Replace.route) }
            Self.record("XContracts1.Calls.Scheduled.Delete.route", expected: 2) { Benchmark.consume(XContracts1.Calls.Scheduled.Delete.route) }
            Self.record("XContracts1.Calls.Scheduled.Rsvp.route", expected: 3) { Benchmark.consume(XContracts1.Calls.Scheduled.Rsvp.route) }
            Self.record("XContracts1.Calls.Create.route", expected: 2) { Benchmark.consume(XContracts1.Calls.Create.route) }
            Self.record("XContracts1.Calls.Get.route", expected: 2) { Benchmark.consume(XContracts1.Calls.Get.route) }
            Self.record("XContracts1.Calls.Join.route", expected: 3) { Benchmark.consume(XContracts1.Calls.Join.route) }
            Self.record("XContracts1.Calls.Leave.route", expected: 3) { Benchmark.consume(XContracts1.Calls.Leave.route) }
            Self.record("XContracts1.Chat.Conversations.Group.Initialize.Create.route", expected: 2) { Benchmark.consume(XContracts1.Chat.Conversations.Group.Initialize.Create.route) }
            Self.record("XContracts1.Chat.Conversations.Group.Create.route", expected: 2) { Benchmark.consume(XContracts1.Chat.Conversations.Group.Create.route) }
            Self.record("XContracts1.Chat.Conversations.AdminRequests.Get.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.AdminRequests.Get.route) }
            Self.record("XContracts1.Chat.Conversations.AdminRequests.Create.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.AdminRequests.Create.route) }
            Self.record("XContracts1.Chat.Conversations.AdminRequests.Approve.route", expected: 4) { Benchmark.consume(XContracts1.Chat.Conversations.AdminRequests.Approve.route) }
            Self.record("XContracts1.Chat.Conversations.AdminRequests.Reject.route", expected: 4) { Benchmark.consume(XContracts1.Chat.Conversations.AdminRequests.Reject.route) }
            Self.record("XContracts1.Chat.Conversations.AdminSettings.Replace.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.AdminSettings.Replace.route) }
            Self.record("XContracts1.Chat.Conversations.Admins.Remove.Create.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Admins.Remove.Create.route) }
            Self.record("XContracts1.Chat.Conversations.Admins.Add.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Admins.Add.route) }
            Self.record("XContracts1.Chat.Conversations.Archive.Create.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Archive.Create.route) }
            Self.record("XContracts1.Chat.Conversations.Archive.Delete.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Archive.Delete.route) }
            Self.record("XContracts1.Chat.Conversations.Events.Get.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Events.Get.route) }
            Self.record("XContracts1.Chat.Conversations.Invite.Disable.Create.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Invite.Disable.Create.route) }
            Self.record("XContracts1.Chat.Conversations.Invite.Create.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Invite.Create.route) }
            Self.record("XContracts1.Chat.Conversations.Invites.Get.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Invites.Get.route) }
            Self.record("XContracts1.Chat.Conversations.JoinRequests.Reject.Create.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.JoinRequests.Reject.Create.route) }
            Self.record("XContracts1.Chat.Conversations.JoinRequests.Accept.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.JoinRequests.Accept.route) }
            Self.record("XContracts1.Chat.Conversations.Keys.Get.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Keys.Get.route) }
            Self.record("XContracts1.Chat.Conversations.Keys.Create.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Keys.Create.route) }
            Self.record("XContracts1.Chat.Conversations.Members.Remove.Create.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Members.Remove.Create.route) }
            Self.record("XContracts1.Chat.Conversations.Members.Add.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Members.Add.route) }
            Self.record("XContracts1.Chat.Conversations.MessageTtl.Remove.Create.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.MessageTtl.Remove.Create.route) }
            Self.record("XContracts1.Chat.Conversations.MessageTtl.Replace.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.MessageTtl.Replace.route) }
            Self.record("XContracts1.Chat.Conversations.Messages.Delete.Create.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Messages.Delete.Create.route) }
            Self.record("XContracts1.Chat.Conversations.Messages.Send.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Messages.Send.route) }
            Self.record("XContracts1.Chat.Conversations.PinnedMessages.Get.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.PinnedMessages.Get.route) }
            Self.record("XContracts1.Chat.Conversations.ScreenCapture.Replace.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.ScreenCapture.Replace.route) }
            Self.record("XContracts1.Chat.Conversations.GetQuery.route", expected: 2) { Benchmark.consume(XContracts1.Chat.Conversations.GetQuery.route) }
            Self.record("XContracts1.Chat.Conversations.GetId.route", expected: 2) { Benchmark.consume(XContracts1.Chat.Conversations.GetId.route) }
            Self.record("XContracts1.Chat.Conversations.Replace.route", expected: 2) { Benchmark.consume(XContracts1.Chat.Conversations.Replace.route) }
            Self.record("XContracts1.Chat.Conversations.Delete.route", expected: 2) { Benchmark.consume(XContracts1.Chat.Conversations.Delete.route) }
            Self.record("XContracts1.Chat.Conversations.DeleteId.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.DeleteId.route) }
            Self.record("XContracts1.Chat.Conversations.Mute.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Mute.route) }
            Self.record("XContracts1.Chat.Conversations.Read.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Read.route) }
            Self.record("XContracts1.Chat.Conversations.Typing.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Typing.route) }
            Self.record("XContracts1.Chat.Conversations.Unarchive.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Unarchive.route) }
            Self.record("XContracts1.Chat.Conversations.Unmute.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Unmute.route) }
            Self.record("XContracts1.Chat.Conversations.Unread.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Conversations.Unread.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("XContracts1.Chat.Media.Upload.Initialize.Create.route", expected: 2) { Benchmark.consume(XContracts1.Chat.Media.Upload.Initialize.Create.route) }
            Self.record("XContracts1.Chat.Media.Upload.Append.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Media.Upload.Append.route) }
            Self.record("XContracts1.Chat.Media.Upload.Finalize.route", expected: 3) { Benchmark.consume(XContracts1.Chat.Media.Upload.Finalize.route) }
            Self.record("XContracts1.Chat.Media.Get.route", expected: 2) { Benchmark.consume(XContracts1.Chat.Media.Get.route) }
            Self.record("XContracts1.Chat.MessageRequests.GetQuery.route", expected: 3) { Benchmark.consume(XContracts1.Chat.MessageRequests.GetQuery.route) }
            Self.record("XContracts1.Chat.MessageRequests.GetId.route", expected: 3) { Benchmark.consume(XContracts1.Chat.MessageRequests.GetId.route) }
            Self.record("XContracts1.Chat.MessageRequests.Accept.route", expected: 4) { Benchmark.consume(XContracts1.Chat.MessageRequests.Accept.route) }
            Self.record("XContracts1.Chat.Settings.Get.route", expected: 2) { Benchmark.consume(XContracts1.Chat.Settings.Get.route) }
            Self.record("XContracts1.Chat.Settings.Replace.route", expected: 2) { Benchmark.consume(XContracts1.Chat.Settings.Replace.route) }
        }
    }
#endif

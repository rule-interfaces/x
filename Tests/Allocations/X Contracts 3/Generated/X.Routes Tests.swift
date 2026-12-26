#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import X_Contracts_3

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XContracts3.Tweets.Analytics.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Analytics.Get.route) }
            Self.record("XContracts3.Tweets.Compliance.Stream.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Compliance.Stream.Get.route) }
            Self.record("XContracts3.Tweets.Counts.All.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Counts.All.Get.route) }
            Self.record("XContracts3.Tweets.Counts.Recent.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Counts.Recent.Get.route) }
            Self.record("XContracts3.Tweets.Firehose.Stream.Lang.En.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Firehose.Stream.Lang.En.Get.route) }
            Self.record("XContracts3.Tweets.Firehose.Stream.Lang.Ja.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Firehose.Stream.Lang.Ja.Get.route) }
            Self.record("XContracts3.Tweets.Firehose.Stream.Lang.Ko.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Firehose.Stream.Lang.Ko.Get.route) }
            Self.record("XContracts3.Tweets.Firehose.Stream.Lang.Pt.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Firehose.Stream.Lang.Pt.Get.route) }
            Self.record("XContracts3.Tweets.Firehose.Stream.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Firehose.Stream.Get.route) }
            Self.record("XContracts3.Tweets.Label.Stream.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Label.Stream.Get.route) }
            Self.record("XContracts3.Tweets.Sample.Stream.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Sample.Stream.Get.route) }
            Self.record("XContracts3.Tweets.Sample10.Stream.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Sample10.Stream.Get.route) }
            Self.record("XContracts3.Tweets.Search.All.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Search.All.Get.route) }
            Self.record("XContracts3.Tweets.Search.Recent.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Search.Recent.Get.route) }
            Self.record("XContracts3.Tweets.Search.Stream.Rules.Counts.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Search.Stream.Rules.Counts.Get.route) }
            Self.record("XContracts3.Tweets.Search.Stream.Rules.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Search.Stream.Rules.Get.route) }
            Self.record("XContracts3.Tweets.Search.Stream.Rules.Create.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Search.Stream.Rules.Create.route) }
            Self.record("XContracts3.Tweets.Search.Stream.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Search.Stream.Get.route) }
            Self.record("XContracts3.Tweets.Search.Webhooks.Get.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Search.Webhooks.Get.route) }
            Self.record("XContracts3.Tweets.Search.Webhooks.Update.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Search.Webhooks.Update.route) }
            Self.record("XContracts3.Tweets.Search.Webhooks.Delete.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Search.Webhooks.Delete.route) }
            Self.record("XContracts3.Tweets.LikingUsers.Get.route", expected: 3) { Benchmark.consume(XContracts3.Tweets.LikingUsers.Get.route) }
            Self.record("XContracts3.Tweets.QuoteTweets.Get.route", expected: 3) { Benchmark.consume(XContracts3.Tweets.QuoteTweets.Get.route) }
            Self.record("XContracts3.Tweets.RetweetedBy.Get.route", expected: 3) { Benchmark.consume(XContracts3.Tweets.RetweetedBy.Get.route) }
            Self.record("XContracts3.Tweets.Retweets.Get.route", expected: 3) { Benchmark.consume(XContracts3.Tweets.Retweets.Get.route) }
            Self.record("XContracts3.Tweets.Hidden.Replace.route", expected: 3) { Benchmark.consume(XContracts3.Tweets.Hidden.Replace.route) }
            Self.record("XContracts3.Tweets.GetQuery.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.GetQuery.route) }
            Self.record("XContracts3.Tweets.Create.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Create.route) }
            Self.record("XContracts3.Tweets.GetId.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.GetId.route) }
            Self.record("XContracts3.Tweets.Delete.route", expected: 2) { Benchmark.consume(XContracts3.Tweets.Delete.route) }
            Self.record("XContracts3.Usage.Credits.Get.route", expected: 2) { Benchmark.consume(XContracts3.Usage.Credits.Get.route) }
            Self.record("XContracts3.Usage.Tweets.Get.route", expected: 2) { Benchmark.consume(XContracts3.Usage.Tweets.Get.route) }
            Self.record("XContracts3.Users.By.Username.Get.route", expected: 2) { Benchmark.consume(XContracts3.Users.By.Username.Get.route) }
            Self.record("XContracts3.Users.By.Get.route", expected: 2) { Benchmark.consume(XContracts3.Users.By.Get.route) }
            Self.record("XContracts3.Users.Compliance.Stream.Get.route", expected: 2) { Benchmark.consume(XContracts3.Users.Compliance.Stream.Get.route) }
            Self.record("XContracts3.Users.Me.Followers.Get.route", expected: 2) { Benchmark.consume(XContracts3.Users.Me.Followers.Get.route) }
            Self.record("XContracts3.Users.Me.Following.Get.route", expected: 2) { Benchmark.consume(XContracts3.Users.Me.Following.Get.route) }
            Self.record("XContracts3.Users.Me.Get.route", expected: 2) { Benchmark.consume(XContracts3.Users.Me.Get.route) }
            Self.record("XContracts3.Users.PersonalizedTrends.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.PersonalizedTrends.Get.route) }
            Self.record("XContracts3.Users.PublicKeys.GetQuery.route", expected: 2) { Benchmark.consume(XContracts3.Users.PublicKeys.GetQuery.route) }
            Self.record("XContracts3.Users.PublicKeys.GetId.route", expected: 3) { Benchmark.consume(XContracts3.Users.PublicKeys.GetId.route) }
            Self.record("XContracts3.Users.PublicKeys.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.PublicKeys.Create.route) }
            Self.record("XContracts3.Users.RepostsOfMe.Get.route", expected: 2) { Benchmark.consume(XContracts3.Users.RepostsOfMe.Get.route) }
            Self.record("XContracts3.Users.Search.Get.route", expected: 2) { Benchmark.consume(XContracts3.Users.Search.Get.route) }
            Self.record("XContracts3.Users.Affiliates.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.Affiliates.Get.route) }
            Self.record("XContracts3.Users.Blocking.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.Blocking.Get.route) }
            Self.record("XContracts3.Users.Blocking.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.Blocking.Create.route) }
            Self.record("XContracts3.Users.Blocking.Delete.route", expected: 3) { Benchmark.consume(XContracts3.Users.Blocking.Delete.route) }
            Self.record("XContracts3.Users.Bookmarks.Folders.GetIdQuery.route", expected: 3) { Benchmark.consume(XContracts3.Users.Bookmarks.Folders.GetIdQuery.route) }
            Self.record("XContracts3.Users.Bookmarks.Folders.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.Bookmarks.Folders.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("XContracts3.Users.Bookmarks.Folders.GetIdFolderId.route", expected: 3) { Benchmark.consume(XContracts3.Users.Bookmarks.Folders.GetIdFolderId.route) }
            Self.record("XContracts3.Users.Bookmarks.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.Bookmarks.Get.route) }
            Self.record("XContracts3.Users.Bookmarks.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.Bookmarks.Create.route) }
            Self.record("XContracts3.Users.Bookmarks.Delete.route", expected: 3) { Benchmark.consume(XContracts3.Users.Bookmarks.Delete.route) }
            Self.record("XContracts3.Users.Broadcasts.State.Replace.route", expected: 4) { Benchmark.consume(XContracts3.Users.Broadcasts.State.Replace.route) }
            Self.record("XContracts3.Users.Broadcasts.GetIdQuery.route", expected: 3) { Benchmark.consume(XContracts3.Users.Broadcasts.GetIdQuery.route) }
            Self.record("XContracts3.Users.Broadcasts.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.Broadcasts.Create.route) }
            Self.record("XContracts3.Users.Broadcasts.GetIdBroadcastId.route", expected: 3) { Benchmark.consume(XContracts3.Users.Broadcasts.GetIdBroadcastId.route) }
            Self.record("XContracts3.Users.Broadcasts.Delete.route", expected: 3) { Benchmark.consume(XContracts3.Users.Broadcasts.Delete.route) }
            Self.record("XContracts3.Users.Dm.Block.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.Dm.Block.Create.route) }
            Self.record("XContracts3.Users.Dm.Unblock.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.Dm.Unblock.Create.route) }
            Self.record("XContracts3.Users.FollowedLists.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.FollowedLists.Get.route) }
            Self.record("XContracts3.Users.FollowedLists.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.FollowedLists.Create.route) }
            Self.record("XContracts3.Users.FollowedLists.Delete.route", expected: 3) { Benchmark.consume(XContracts3.Users.FollowedLists.Delete.route) }
            Self.record("XContracts3.Users.Followers.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.Followers.Get.route) }
            Self.record("XContracts3.Users.Following.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.Following.Get.route) }
            Self.record("XContracts3.Users.Following.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.Following.Create.route) }
            Self.record("XContracts3.Users.Following.Delete.route", expected: 3) { Benchmark.consume(XContracts3.Users.Following.Delete.route) }
            Self.record("XContracts3.Users.LikedTweets.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.LikedTweets.Get.route) }
            Self.record("XContracts3.Users.Likes.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.Likes.Create.route) }
            Self.record("XContracts3.Users.Likes.Delete.route", expected: 3) { Benchmark.consume(XContracts3.Users.Likes.Delete.route) }
            Self.record("XContracts3.Users.ListMemberships.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.ListMemberships.Get.route) }
            Self.record("XContracts3.Users.Mentions.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.Mentions.Get.route) }
            Self.record("XContracts3.Users.Muting.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.Muting.Get.route) }
            Self.record("XContracts3.Users.Muting.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.Muting.Create.route) }
            Self.record("XContracts3.Users.Muting.Delete.route", expected: 3) { Benchmark.consume(XContracts3.Users.Muting.Delete.route) }
            Self.record("XContracts3.Users.OwnedLists.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.OwnedLists.Get.route) }
            Self.record("XContracts3.Users.PinnedLists.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.PinnedLists.Get.route) }
            Self.record("XContracts3.Users.PinnedLists.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.PinnedLists.Create.route) }
            Self.record("XContracts3.Users.PinnedLists.Delete.route", expected: 3) { Benchmark.consume(XContracts3.Users.PinnedLists.Delete.route) }
            Self.record("XContracts3.Users.Retweets.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.Retweets.Create.route) }
            Self.record("XContracts3.Users.Retweets.Delete.route", expected: 3) { Benchmark.consume(XContracts3.Users.Retweets.Delete.route) }
            Self.record("XContracts3.Users.Sources.GetId.route", expected: 3) { Benchmark.consume(XContracts3.Users.Sources.GetId.route) }
            Self.record("XContracts3.Users.Sources.Create.route", expected: 3) { Benchmark.consume(XContracts3.Users.Sources.Create.route) }
            Self.record("XContracts3.Users.Sources.GetIdSourceId.route", expected: 3) { Benchmark.consume(XContracts3.Users.Sources.GetIdSourceId.route) }
            Self.record("XContracts3.Users.Sources.Replace.route", expected: 3) { Benchmark.consume(XContracts3.Users.Sources.Replace.route) }
            Self.record("XContracts3.Users.Sources.Delete.route", expected: 3) { Benchmark.consume(XContracts3.Users.Sources.Delete.route) }
            Self.record("XContracts3.Users.Timelines.ReverseChronological.Get.route", expected: 4) { Benchmark.consume(XContracts3.Users.Timelines.ReverseChronological.Get.route) }
            Self.record("XContracts3.Users.Tweets.Get.route", expected: 3) { Benchmark.consume(XContracts3.Users.Tweets.Get.route) }
            Self.record("XContracts3.Users.GetQuery.route", expected: 2) { Benchmark.consume(XContracts3.Users.GetQuery.route) }
            Self.record("XContracts3.Users.GetId.route", expected: 2) { Benchmark.consume(XContracts3.Users.GetId.route) }
        }
    }
#endif

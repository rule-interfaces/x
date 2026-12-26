#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import X_Contracts_2

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("XContracts2.Communities.Search.Get.route", expected: 2) { Benchmark.consume(XContracts2.Communities.Search.Get.route) }
            Self.record("XContracts2.Communities.Get.route", expected: 2) { Benchmark.consume(XContracts2.Communities.Get.route) }
            Self.record("XContracts2.Compliance.Jobs.Download.Get.route", expected: 3) { Benchmark.consume(XContracts2.Compliance.Jobs.Download.Get.route) }
            Self.record("XContracts2.Compliance.Jobs.Upload.Replace.route", expected: 3) { Benchmark.consume(XContracts2.Compliance.Jobs.Upload.Replace.route) }
            Self.record("XContracts2.Compliance.Jobs.GetQuery.route", expected: 2) { Benchmark.consume(XContracts2.Compliance.Jobs.GetQuery.route) }
            Self.record("XContracts2.Compliance.Jobs.Create.route", expected: 2) { Benchmark.consume(XContracts2.Compliance.Jobs.Create.route) }
            Self.record("XContracts2.Compliance.Jobs.GetId.route", expected: 2) { Benchmark.consume(XContracts2.Compliance.Jobs.GetId.route) }
            Self.record("XContracts2.Compliance.Jobs.Delete.route", expected: 2) { Benchmark.consume(XContracts2.Compliance.Jobs.Delete.route) }
            Self.record("XContracts2.Connections.All.Delete.route", expected: 2) { Benchmark.consume(XContracts2.Connections.All.Delete.route) }
            Self.record("XContracts2.Connections.Get.route", expected: 2) { Benchmark.consume(XContracts2.Connections.Get.route) }
            Self.record("XContracts2.Connections.DeleteRequest.route", expected: 2) { Benchmark.consume(XContracts2.Connections.DeleteRequest.route) }
            Self.record("XContracts2.Connections.DeleteEndpointId.route", expected: 2) { Benchmark.consume(XContracts2.Connections.DeleteEndpointId.route) }
            Self.record("XContracts2.DmConversations.Media.Get.route", expected: 3) { Benchmark.consume(XContracts2.DmConversations.Media.Get.route) }
            Self.record("XContracts2.DmConversations.With.DmEvents.Get.route", expected: 4) { Benchmark.consume(XContracts2.DmConversations.With.DmEvents.Get.route) }
            Self.record("XContracts2.DmConversations.With.Messages.route", expected: 4) { Benchmark.consume(XContracts2.DmConversations.With.Messages.route) }
            Self.record("XContracts2.DmConversations.DmEvents.Get.route", expected: 4) { Benchmark.consume(XContracts2.DmConversations.DmEvents.Get.route) }
            Self.record("XContracts2.DmConversations.Create.route", expected: 3) { Benchmark.consume(XContracts2.DmConversations.Create.route) }
            Self.record("XContracts2.DmConversations.Messages.route", expected: 4) { Benchmark.consume(XContracts2.DmConversations.Messages.route) }
            Self.record("XContracts2.DmEvents.GetQuery.route", expected: 2) { Benchmark.consume(XContracts2.DmEvents.GetQuery.route) }
            Self.record("XContracts2.DmEvents.GetEventId.route", expected: 2) { Benchmark.consume(XContracts2.DmEvents.GetEventId.route) }
            Self.record("XContracts2.DmEvents.Delete.route", expected: 2) { Benchmark.consume(XContracts2.DmEvents.Delete.route) }
            Self.record("XContracts2.Likes.Compliance.Stream.Get.route", expected: 2) { Benchmark.consume(XContracts2.Likes.Compliance.Stream.Get.route) }
            Self.record("XContracts2.Likes.Firehose.Stream.Get.route", expected: 2) { Benchmark.consume(XContracts2.Likes.Firehose.Stream.Get.route) }
            Self.record("XContracts2.Likes.Sample10.Stream.Get.route", expected: 2) { Benchmark.consume(XContracts2.Likes.Sample10.Stream.Get.route) }
            Self.record("XContracts2.Lists.Followers.Get.route", expected: 3) { Benchmark.consume(XContracts2.Lists.Followers.Get.route) }
            Self.record("XContracts2.Lists.Members.Get.route", expected: 3) { Benchmark.consume(XContracts2.Lists.Members.Get.route) }
            Self.record("XContracts2.Lists.Members.Create.route", expected: 3) { Benchmark.consume(XContracts2.Lists.Members.Create.route) }
            Self.record("XContracts2.Lists.Members.Delete.route", expected: 3) { Benchmark.consume(XContracts2.Lists.Members.Delete.route) }
            Self.record("XContracts2.Lists.Tweets.Get.route", expected: 3) { Benchmark.consume(XContracts2.Lists.Tweets.Get.route) }
            Self.record("XContracts2.Lists.Create.route", expected: 2) { Benchmark.consume(XContracts2.Lists.Create.route) }
            Self.record("XContracts2.Lists.Get.route", expected: 2) { Benchmark.consume(XContracts2.Lists.Get.route) }
            Self.record("XContracts2.Lists.Replace.route", expected: 2) { Benchmark.consume(XContracts2.Lists.Replace.route) }
            Self.record("XContracts2.Lists.Delete.route", expected: 2) { Benchmark.consume(XContracts2.Lists.Delete.route) }
            Self.record("XContracts2.Media.Amplify.Posts.Create.route", expected: 2) { Benchmark.consume(XContracts2.Media.Amplify.Posts.Create.route) }
            Self.record("XContracts2.Media.Amplify.Programs.Posts.Get.route", expected: 3) { Benchmark.consume(XContracts2.Media.Amplify.Programs.Posts.Get.route) }
            Self.record("XContracts2.Media.Amplify.Programs.Get.route", expected: 2) { Benchmark.consume(XContracts2.Media.Amplify.Programs.Get.route) }
            Self.record("XContracts2.Media.Amplify.Programs.GetProgramId.route", expected: 2) { Benchmark.consume(XContracts2.Media.Amplify.Programs.GetProgramId.route) }
            Self.record("XContracts2.Media.Analytics.Get.route", expected: 2) { Benchmark.consume(XContracts2.Media.Analytics.Get.route) }
            Self.record("XContracts2.Media.Library.Categories.Get.route", expected: 2) { Benchmark.consume(XContracts2.Media.Library.Categories.Get.route) }
            Self.record("XContracts2.Media.Library.Create.route", expected: 2) { Benchmark.consume(XContracts2.Media.Library.Create.route) }
            Self.record("XContracts2.Media.Library.Replace.route", expected: 2) { Benchmark.consume(XContracts2.Media.Library.Replace.route) }
            Self.record("XContracts2.Media.Library.Delete.route", expected: 2) { Benchmark.consume(XContracts2.Media.Library.Delete.route) }
            Self.record("XContracts2.Media.Metadata.Create.route", expected: 2) { Benchmark.consume(XContracts2.Media.Metadata.Create.route) }
            Self.record("XContracts2.Media.Subtitles.Create.route", expected: 2) { Benchmark.consume(XContracts2.Media.Subtitles.Create.route) }
            Self.record("XContracts2.Media.Subtitles.Delete.route", expected: 2) { Benchmark.consume(XContracts2.Media.Subtitles.Delete.route) }
            Self.record("XContracts2.Media.Upload.Initialize.Create.route", expected: 2) { Benchmark.consume(XContracts2.Media.Upload.Initialize.Create.route) }
            Self.record("XContracts2.Media.Upload.Get.route", expected: 2) { Benchmark.consume(XContracts2.Media.Upload.Get.route) }
            Self.record("XContracts2.Media.Upload.Create.route", expected: 2) { Benchmark.consume(XContracts2.Media.Upload.Create.route) }
            Self.record("XContracts2.Media.Upload.Append.route", expected: 3) { Benchmark.consume(XContracts2.Media.Upload.Append.route) }
            Self.record("XContracts2.Media.Upload.Finalize.route", expected: 3) { Benchmark.consume(XContracts2.Media.Upload.Finalize.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("XContracts2.Media.GetQuery.route", expected: 2) { Benchmark.consume(XContracts2.Media.GetQuery.route) }
            Self.record("XContracts2.Media.GetMediaKey.route", expected: 2) { Benchmark.consume(XContracts2.Media.GetMediaKey.route) }
            Self.record("XContracts2.News.Search.Get.route", expected: 2) { Benchmark.consume(XContracts2.News.Search.Get.route) }
            Self.record("XContracts2.News.Get.route", expected: 2) { Benchmark.consume(XContracts2.News.Get.route) }
            Self.record("XContracts2.Notes.Evaluate.Create.route", expected: 2) { Benchmark.consume(XContracts2.Notes.Evaluate.Create.route) }
            Self.record("XContracts2.Notes.Quota.Get.route", expected: 2) { Benchmark.consume(XContracts2.Notes.Quota.Get.route) }
            Self.record("XContracts2.Notes.Search.NotesWritten.Get.route", expected: 2) { Benchmark.consume(XContracts2.Notes.Search.NotesWritten.Get.route) }
            Self.record("XContracts2.Notes.Search.PostsEligibleForNotes.Get.route", expected: 3) { Benchmark.consume(XContracts2.Notes.Search.PostsEligibleForNotes.Get.route) }
            Self.record("XContracts2.Notes.Create.route", expected: 2) { Benchmark.consume(XContracts2.Notes.Create.route) }
            Self.record("XContracts2.Notes.Delete.route", expected: 2) { Benchmark.consume(XContracts2.Notes.Delete.route) }
            Self.record("XContracts2.OpenapiJson.Get.route", expected: 2) { Benchmark.consume(XContracts2.OpenapiJson.Get.route) }
            Self.record("XContracts2.Posts.Drafts.Get.route", expected: 2) { Benchmark.consume(XContracts2.Posts.Drafts.Get.route) }
            Self.record("XContracts2.Posts.Drafts.Create.route", expected: 2) { Benchmark.consume(XContracts2.Posts.Drafts.Create.route) }
            Self.record("XContracts2.Posts.Drafts.Delete.route", expected: 2) { Benchmark.consume(XContracts2.Posts.Drafts.Delete.route) }
            Self.record("XContracts2.Region.Get.route", expected: 2) { Benchmark.consume(XContracts2.Region.Get.route) }
            Self.record("XContracts2.Sources.StreamKey.Get.route", expected: 3) { Benchmark.consume(XContracts2.Sources.StreamKey.Get.route) }
            Self.record("XContracts2.Sources.Get.route", expected: 2) { Benchmark.consume(XContracts2.Sources.Get.route) }
            Self.record("XContracts2.Sources.Create.route", expected: 2) { Benchmark.consume(XContracts2.Sources.Create.route) }
            Self.record("XContracts2.Sources.GetId.route", expected: 2) { Benchmark.consume(XContracts2.Sources.GetId.route) }
            Self.record("XContracts2.Sources.Replace.route", expected: 2) { Benchmark.consume(XContracts2.Sources.Replace.route) }
            Self.record("XContracts2.Sources.Delete.route", expected: 2) { Benchmark.consume(XContracts2.Sources.Delete.route) }
            Self.record("XContracts2.Spaces.By.CreatorIds.Get.route", expected: 2) { Benchmark.consume(XContracts2.Spaces.By.CreatorIds.Get.route) }
            Self.record("XContracts2.Spaces.Search.Get.route", expected: 2) { Benchmark.consume(XContracts2.Spaces.Search.Get.route) }
            Self.record("XContracts2.Spaces.Buyers.Get.route", expected: 3) { Benchmark.consume(XContracts2.Spaces.Buyers.Get.route) }
            Self.record("XContracts2.Spaces.Tweets.Get.route", expected: 3) { Benchmark.consume(XContracts2.Spaces.Tweets.Get.route) }
            Self.record("XContracts2.Spaces.GetQuery.route", expected: 2) { Benchmark.consume(XContracts2.Spaces.GetQuery.route) }
            Self.record("XContracts2.Spaces.GetId.route", expected: 2) { Benchmark.consume(XContracts2.Spaces.GetId.route) }
            Self.record("XContracts2.Trends.By.Woeid.Get.route", expected: 2) { Benchmark.consume(XContracts2.Trends.By.Woeid.Get.route) }
            Self.record("XContracts2.Trends.Locations.Get.route", expected: 2) { Benchmark.consume(XContracts2.Trends.Locations.Get.route) }
        }
    }
#endif

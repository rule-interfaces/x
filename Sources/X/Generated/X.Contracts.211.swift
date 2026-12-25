public import Coder
public import Form
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension X.Path {
    public struct Tweets: Sendable {
        let contract: X.API
        public var analytics: X.Path.Tweets.Analytics { .init(contract: contract) }
        public var compliance: X.Path.Tweets.Compliance { .init(contract: contract) }
        public var counts: X.Path.Tweets.Counts { .init(contract: contract) }
        public var firehose: X.Path.Tweets.Firehose { .init(contract: contract) }
        public var label: X.Path.Tweets.Label { .init(contract: contract) }
        public var sample: X.Path.Tweets.Sample { .init(contract: contract) }
        public var sample10: X.Path.Tweets.Sample10 { .init(contract: contract) }
        public var search: X.Path.Tweets.Search { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> X.Path.Tweets.Item { .init(contract: contract, id: id) }
        public func get(
            ids: X.Joined<String>,
            postFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.PostFields>? = nil,
            expansions: X.Joined<X.API.Tweets.Request.GetQueryQuery.Expansions>? = nil,
            userFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.UserFields>? = nil,
            mediaFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.MediaFields>? = nil,
            pollFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.PollFields>? = nil,
            placeFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.PlaceFields>? = nil
        ) async throws(X.Failure) -> X.GetPostsByIdsResponse {
            try await self.contract.tweets.get(
                X.API.Tweets.Request.GetQueryQuery(
                    ids: ids,
                    postFields: postFields,
                    expansions: expansions,
                    userFields: userFields,
                    mediaFields: mediaFields,
                    pollFields: pollFields,
                    placeFields: placeFields
                )
            ).body
        }
        public func create(
            cardUri: String? = nil,
            clip: X.CreatePostsClip? = nil,
            communityId: String? = nil,
            directMessageDeepLink: String? = nil,
            editOptions: X.CreatePostsEditOptions? = nil,
            forSuperFollowersOnly: Bool? = nil,
            geo: X.CreatePostsGeo? = nil,
            madeWithAi: Bool? = nil,
            media: X.CreatePostsMedia? = nil,
            nullcast: Bool? = nil,
            paidPartnership: Bool? = nil,
            poll: X.CreatePostsPoll? = nil,
            quoteTweetId: String? = nil,
            reply: X.CreatePostsReply? = nil,
            replySettings: X.API.Tweets.Request.Create.ReplySettings? = nil,
            shareWithFollowers: Bool? = nil,
            text: String? = nil
        ) async throws(X.Failure) -> X.CreatePostsResponse {
            try await self.contract.tweets.create(
                X.API.Tweets.Request.Create(
                    cardUri: cardUri,
                    clip: clip,
                    communityId: communityId,
                    directMessageDeepLink: directMessageDeepLink,
                    editOptions: editOptions,
                    forSuperFollowersOnly: forSuperFollowersOnly,
                    geo: geo,
                    madeWithAi: madeWithAi,
                    media: media,
                    nullcast: nullcast,
                    paidPartnership: paidPartnership,
                    poll: poll,
                    quoteTweetId: quoteTweetId,
                    reply: reply,
                    replySettings: replySettings,
                    shareWithFollowers: shareWithFollowers,
                    text: text
                )
            ).body
        }
        public func getReply(
            ids: X.Joined<String>,
            postFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.PostFields>? = nil,
            expansions: X.Joined<X.API.Tweets.Request.GetQueryQuery.Expansions>? = nil,
            userFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.UserFields>? = nil,
            mediaFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.MediaFields>? = nil,
            pollFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.PollFields>? = nil,
            placeFields: X.Joined<X.API.Tweets.Request.GetQueryQuery.PlaceFields>? = nil
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Reply.GetQueryHeaders, X.GetPostsByIdsResponse> {
            try await self.contract.tweets.get(
                X.API.Tweets.Request.GetQueryQuery(
                    ids: ids,
                    postFields: postFields,
                    expansions: expansions,
                    userFields: userFields,
                    mediaFields: mediaFields,
                    pollFields: pollFields,
                    placeFields: placeFields
                )
            )
        }
        public func createReply(
            cardUri: String? = nil,
            clip: X.CreatePostsClip? = nil,
            communityId: String? = nil,
            directMessageDeepLink: String? = nil,
            editOptions: X.CreatePostsEditOptions? = nil,
            forSuperFollowersOnly: Bool? = nil,
            geo: X.CreatePostsGeo? = nil,
            madeWithAi: Bool? = nil,
            media: X.CreatePostsMedia? = nil,
            nullcast: Bool? = nil,
            paidPartnership: Bool? = nil,
            poll: X.CreatePostsPoll? = nil,
            quoteTweetId: String? = nil,
            reply: X.CreatePostsReply? = nil,
            replySettings: X.API.Tweets.Request.Create.ReplySettings? = nil,
            shareWithFollowers: Bool? = nil,
            text: String? = nil
        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Reply.CreateHeaders, X.CreatePostsResponse> {
            try await self.contract.tweets.create(
                X.API.Tweets.Request.Create(
                    cardUri: cardUri,
                    clip: clip,
                    communityId: communityId,
                    directMessageDeepLink: directMessageDeepLink,
                    editOptions: editOptions,
                    forSuperFollowersOnly: forSuperFollowersOnly,
                    geo: geo,
                    madeWithAi: madeWithAi,
                    media: media,
                    nullcast: nullcast,
                    paidPartnership: paidPartnership,
                    poll: poll,
                    quoteTweetId: quoteTweetId,
                    reply: reply,
                    replySettings: replySettings,
                    shareWithFollowers: shareWithFollowers,
                    text: text
                )
            )
        }

        public struct Analytics: Sendable {
            let contract: X.API
            public func get(
                ids: X.Joined<String>,
                startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
                endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
                granularity: X.API.Tweets.Analytics.Request.GetQuery.Granularity? = nil,
                analyticsFields: X.Joined<X.API.Tweets.Analytics.Request.GetQuery.AnalyticsFields>? = nil
            ) async throws(X.Failure) -> X.GetPostsAnalyticsResponse {
                try await self.contract.tweets.analytics.get(
                    X.API.Tweets.Analytics.Request.GetQuery(ids: ids, startTime: startTime, endTime: endTime, granularity: granularity, analyticsFields: analyticsFields)
                ).body
            }
            public func getReply(
                ids: X.Joined<String>,
                startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
                endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
                granularity: X.API.Tweets.Analytics.Request.GetQuery.Granularity? = nil,
                analyticsFields: X.Joined<X.API.Tweets.Analytics.Request.GetQuery.AnalyticsFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Analytics.Reply.GetHeaders, X.GetPostsAnalyticsResponse> {
                try await self.contract.tweets.analytics.get(
                    X.API.Tweets.Analytics.Request.GetQuery(ids: ids, startTime: startTime, endTime: endTime, granularity: granularity, analyticsFields: analyticsFields)
                )
            }
        }

        public struct Compliance: Sendable {
            let contract: X.API
            public var stream: X.Path.Tweets.Compliance.Stream { .init(contract: contract) }

            public struct Stream: Sendable {
                let contract: X.API
                public func get(
                    partition: Int64,
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                ) async throws(X.Failure) -> X.StreamPostsComplianceResponse {
                    try await self.contract.tweets.compliance.stream.get(
                        X.API.Tweets.Compliance.Stream.Request.GetQuery(partition: partition, backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime)
                    ).body
                }
                public func getReply(
                    partition: Int64,
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Compliance.Stream.Reply.GetHeaders, X.StreamPostsComplianceResponse> {
                    try await self.contract.tweets.compliance.stream.get(
                        X.API.Tweets.Compliance.Stream.Request.GetQuery(partition: partition, backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime)
                    )
                }
            }
        }

        public struct Counts: Sendable {
            let contract: X.API
            public var all: X.Path.Tweets.Counts.All { .init(contract: contract) }
            public var recent: X.Path.Tweets.Counts.Recent { .init(contract: contract) }

            public struct All: Sendable {
                let contract: X.API
                public func get(
                    query: String,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    sinceId: String? = nil,
                    untilId: String? = nil,
                    nextToken: String? = nil,
                    paginationToken: String? = nil,
                    granularity: X.API.Tweets.Counts.All.Request.GetQuery.Granularity? = nil,
                    searchCountFields: String? = nil
                ) async throws(X.Failure) -> X.GetPostsCountsAllResponse {
                    try await self.contract.tweets.counts.all.get(
                        X.API.Tweets.Counts.All.Request.GetQuery(
                            query: query,
                            startTime: startTime,
                            endTime: endTime,
                            sinceId: sinceId,
                            untilId: untilId,
                            nextToken: nextToken,
                            paginationToken: paginationToken,
                            granularity: granularity,
                            searchCountFields: searchCountFields
                        )
                    ).body
                }
                public func getReply(
                    query: String,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    sinceId: String? = nil,
                    untilId: String? = nil,
                    nextToken: String? = nil,
                    paginationToken: String? = nil,
                    granularity: X.API.Tweets.Counts.All.Request.GetQuery.Granularity? = nil,
                    searchCountFields: String? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Counts.All.Reply.GetHeaders, X.GetPostsCountsAllResponse> {
                    try await self.contract.tweets.counts.all.get(
                        X.API.Tweets.Counts.All.Request.GetQuery(
                            query: query,
                            startTime: startTime,
                            endTime: endTime,
                            sinceId: sinceId,
                            untilId: untilId,
                            nextToken: nextToken,
                            paginationToken: paginationToken,
                            granularity: granularity,
                            searchCountFields: searchCountFields
                        )
                    )
                }
            }

            public struct Recent: Sendable {
                let contract: X.API
                public func get(
                    query: String,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    sinceId: String? = nil,
                    untilId: String? = nil,
                    nextToken: String? = nil,
                    paginationToken: String? = nil,
                    granularity: X.API.Tweets.Counts.Recent.Request.GetQuery.Granularity? = nil,
                    searchCountFields: String? = nil
                ) async throws(X.Failure) -> X.GetPostsCountsRecentResponse {
                    try await self.contract.tweets.counts.recent.get(
                        X.API.Tweets.Counts.Recent.Request.GetQuery(
                            query: query,
                            startTime: startTime,
                            endTime: endTime,
                            sinceId: sinceId,
                            untilId: untilId,
                            nextToken: nextToken,
                            paginationToken: paginationToken,
                            granularity: granularity,
                            searchCountFields: searchCountFields
                        )
                    ).body
                }
                public func getReply(
                    query: String,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    sinceId: String? = nil,
                    untilId: String? = nil,
                    nextToken: String? = nil,
                    paginationToken: String? = nil,
                    granularity: X.API.Tweets.Counts.Recent.Request.GetQuery.Granularity? = nil,
                    searchCountFields: String? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Counts.Recent.Reply.GetHeaders, X.GetPostsCountsRecentResponse> {
                    try await self.contract.tweets.counts.recent.get(
                        X.API.Tweets.Counts.Recent.Request.GetQuery(
                            query: query,
                            startTime: startTime,
                            endTime: endTime,
                            sinceId: sinceId,
                            untilId: untilId,
                            nextToken: nextToken,
                            paginationToken: paginationToken,
                            granularity: granularity,
                            searchCountFields: searchCountFields
                        )
                    )
                }
            }
        }

        public struct Firehose: Sendable {
            let contract: X.API
            public var stream: X.Path.Tweets.Firehose.Stream { .init(contract: contract) }

            public struct Stream: Sendable {
                let contract: X.API
                public var lang: X.Path.Tweets.Firehose.Stream.Lang { .init(contract: contract) }
                public func get(
                    partition: Int64,
                    backfillMinutes: Int64? = nil,
                    tweetFields: X.Joined<X.API.Tweets.Firehose.Stream.Request.GetQuery.TweetFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Firehose.Stream.Request.GetQuery.Expansions>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Firehose.Stream.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Firehose.Stream.Request.GetQuery.PollFields>? = nil,
                    userFields: X.Joined<X.API.Tweets.Firehose.Stream.Request.GetQuery.UserFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Firehose.Stream.Request.GetQuery.PlaceFields>? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                ) async throws(X.Failure) -> X.StreamPostsFirehoseResponse {
                    try await self.contract.tweets.firehose.stream.get(
                        X.API.Tweets.Firehose.Stream.Request.GetQuery(
                            partition: partition,
                            backfillMinutes: backfillMinutes,
                            tweetFields: tweetFields,
                            expansions: expansions,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            userFields: userFields,
                            placeFields: placeFields,
                            startTime: startTime,
                            endTime: endTime
                        )
                    ).body
                }
                public func getReply(
                    partition: Int64,
                    backfillMinutes: Int64? = nil,
                    tweetFields: X.Joined<X.API.Tweets.Firehose.Stream.Request.GetQuery.TweetFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Firehose.Stream.Request.GetQuery.Expansions>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Firehose.Stream.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Firehose.Stream.Request.GetQuery.PollFields>? = nil,
                    userFields: X.Joined<X.API.Tweets.Firehose.Stream.Request.GetQuery.UserFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Firehose.Stream.Request.GetQuery.PlaceFields>? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Firehose.Stream.Reply.GetHeaders, X.StreamPostsFirehoseResponse> {
                    try await self.contract.tweets.firehose.stream.get(
                        X.API.Tweets.Firehose.Stream.Request.GetQuery(
                            partition: partition,
                            backfillMinutes: backfillMinutes,
                            tweetFields: tweetFields,
                            expansions: expansions,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            userFields: userFields,
                            placeFields: placeFields,
                            startTime: startTime,
                            endTime: endTime
                        )
                    )
                }

                public struct Lang: Sendable {
                    let contract: X.API
                    public var en: X.Path.Tweets.Firehose.Stream.Lang.En { .init(contract: contract) }
                    public var ja: X.Path.Tweets.Firehose.Stream.Lang.Ja { .init(contract: contract) }
                    public var ko: X.Path.Tweets.Firehose.Stream.Lang.Ko { .init(contract: contract) }
                    public var pt: X.Path.Tweets.Firehose.Stream.Lang.Pt { .init(contract: contract) }

                    public struct En: Sendable {
                        let contract: X.API
                        public func get(
                            partition: Int64,
                            backfillMinutes: Int64? = nil,
                            tweetFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery.TweetFields>? = nil,
                            expansions: X.Joined<X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery.Expansions>? = nil,
                            mediaFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery.MediaFields>? = nil,
                            pollFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery.PollFields>? = nil,
                            userFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery.UserFields>? = nil,
                            placeFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery.PlaceFields>? = nil,
                            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                        ) async throws(X.Failure) -> X.StreamPostsFirehoseEnResponse {
                            try await self.contract.tweets.firehose.stream.lang.en.get(
                                X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery(
                                    partition: partition,
                                    backfillMinutes: backfillMinutes,
                                    tweetFields: tweetFields,
                                    expansions: expansions,
                                    mediaFields: mediaFields,
                                    pollFields: pollFields,
                                    userFields: userFields,
                                    placeFields: placeFields,
                                    startTime: startTime,
                                    endTime: endTime
                                )
                            ).body
                        }
                        public func getReply(
                            partition: Int64,
                            backfillMinutes: Int64? = nil,
                            tweetFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery.TweetFields>? = nil,
                            expansions: X.Joined<X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery.Expansions>? = nil,
                            mediaFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery.MediaFields>? = nil,
                            pollFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery.PollFields>? = nil,
                            userFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery.UserFields>? = nil,
                            placeFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery.PlaceFields>? = nil,
                            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Firehose.Stream.Lang.En.Reply.GetHeaders, X.StreamPostsFirehoseEnResponse> {
                            try await self.contract.tweets.firehose.stream.lang.en.get(
                                X.API.Tweets.Firehose.Stream.Lang.En.Request.GetQuery(
                                    partition: partition,
                                    backfillMinutes: backfillMinutes,
                                    tweetFields: tweetFields,
                                    expansions: expansions,
                                    mediaFields: mediaFields,
                                    pollFields: pollFields,
                                    userFields: userFields,
                                    placeFields: placeFields,
                                    startTime: startTime,
                                    endTime: endTime
                                )
                            )
                        }
                    }

                    public struct Ja: Sendable {
                        let contract: X.API
                        public func get(
                            partition: Int64,
                            backfillMinutes: Int64? = nil,
                            tweetFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.TweetFields>? = nil,
                            expansions: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.Expansions>? = nil,
                            mediaFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.MediaFields>? = nil,
                            pollFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.PollFields>? = nil,
                            userFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.UserFields>? = nil,
                            placeFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.PlaceFields>? = nil,
                            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                        ) async throws(X.Failure) -> X.StreamPostsFirehoseJaResponse {
                            try await self.contract.tweets.firehose.stream.lang.ja.get(
                                X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery(
                                    partition: partition,
                                    backfillMinutes: backfillMinutes,
                                    tweetFields: tweetFields,
                                    expansions: expansions,
                                    mediaFields: mediaFields,
                                    pollFields: pollFields,
                                    userFields: userFields,
                                    placeFields: placeFields,
                                    startTime: startTime,
                                    endTime: endTime
                                )
                            ).body
                        }
                        public func getReply(
                            partition: Int64,
                            backfillMinutes: Int64? = nil,
                            tweetFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.TweetFields>? = nil,
                            expansions: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.Expansions>? = nil,
                            mediaFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.MediaFields>? = nil,
                            pollFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.PollFields>? = nil,
                            userFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.UserFields>? = nil,
                            placeFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery.PlaceFields>? = nil,
                            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Firehose.Stream.Lang.Ja.Reply.GetHeaders, X.StreamPostsFirehoseJaResponse> {
                            try await self.contract.tweets.firehose.stream.lang.ja.get(
                                X.API.Tweets.Firehose.Stream.Lang.Ja.Request.GetQuery(
                                    partition: partition,
                                    backfillMinutes: backfillMinutes,
                                    tweetFields: tweetFields,
                                    expansions: expansions,
                                    mediaFields: mediaFields,
                                    pollFields: pollFields,
                                    userFields: userFields,
                                    placeFields: placeFields,
                                    startTime: startTime,
                                    endTime: endTime
                                )
                            )
                        }
                    }

                    public struct Ko: Sendable {
                        let contract: X.API
                        public func get(
                            partition: Int64,
                            backfillMinutes: Int64? = nil,
                            tweetFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.TweetFields>? = nil,
                            expansions: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.Expansions>? = nil,
                            mediaFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.MediaFields>? = nil,
                            pollFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.PollFields>? = nil,
                            userFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.UserFields>? = nil,
                            placeFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.PlaceFields>? = nil,
                            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                        ) async throws(X.Failure) -> X.StreamPostsFirehoseKoResponse {
                            try await self.contract.tweets.firehose.stream.lang.ko.get(
                                X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery(
                                    partition: partition,
                                    backfillMinutes: backfillMinutes,
                                    tweetFields: tweetFields,
                                    expansions: expansions,
                                    mediaFields: mediaFields,
                                    pollFields: pollFields,
                                    userFields: userFields,
                                    placeFields: placeFields,
                                    startTime: startTime,
                                    endTime: endTime
                                )
                            ).body
                        }
                        public func getReply(
                            partition: Int64,
                            backfillMinutes: Int64? = nil,
                            tweetFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.TweetFields>? = nil,
                            expansions: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.Expansions>? = nil,
                            mediaFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.MediaFields>? = nil,
                            pollFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.PollFields>? = nil,
                            userFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.UserFields>? = nil,
                            placeFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery.PlaceFields>? = nil,
                            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Firehose.Stream.Lang.Ko.Reply.GetHeaders, X.StreamPostsFirehoseKoResponse> {
                            try await self.contract.tweets.firehose.stream.lang.ko.get(
                                X.API.Tweets.Firehose.Stream.Lang.Ko.Request.GetQuery(
                                    partition: partition,
                                    backfillMinutes: backfillMinutes,
                                    tweetFields: tweetFields,
                                    expansions: expansions,
                                    mediaFields: mediaFields,
                                    pollFields: pollFields,
                                    userFields: userFields,
                                    placeFields: placeFields,
                                    startTime: startTime,
                                    endTime: endTime
                                )
                            )
                        }
                    }

                    public struct Pt: Sendable {
                        let contract: X.API
                        public func get(
                            partition: Int64,
                            backfillMinutes: Int64? = nil,
                            tweetFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery.TweetFields>? = nil,
                            expansions: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery.Expansions>? = nil,
                            mediaFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery.MediaFields>? = nil,
                            pollFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery.PollFields>? = nil,
                            userFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery.UserFields>? = nil,
                            placeFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery.PlaceFields>? = nil,
                            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                        ) async throws(X.Failure) -> X.StreamPostsFirehosePtResponse {
                            try await self.contract.tweets.firehose.stream.lang.pt.get(
                                X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery(
                                    partition: partition,
                                    backfillMinutes: backfillMinutes,
                                    tweetFields: tweetFields,
                                    expansions: expansions,
                                    mediaFields: mediaFields,
                                    pollFields: pollFields,
                                    userFields: userFields,
                                    placeFields: placeFields,
                                    startTime: startTime,
                                    endTime: endTime
                                )
                            ).body
                        }
                        public func getReply(
                            partition: Int64,
                            backfillMinutes: Int64? = nil,
                            tweetFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery.TweetFields>? = nil,
                            expansions: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery.Expansions>? = nil,
                            mediaFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery.MediaFields>? = nil,
                            pollFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery.PollFields>? = nil,
                            userFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery.UserFields>? = nil,
                            placeFields: X.Joined<X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery.PlaceFields>? = nil,
                            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Firehose.Stream.Lang.Pt.Reply.GetHeaders, X.StreamPostsFirehosePtResponse> {
                            try await self.contract.tweets.firehose.stream.lang.pt.get(
                                X.API.Tweets.Firehose.Stream.Lang.Pt.Request.GetQuery(
                                    partition: partition,
                                    backfillMinutes: backfillMinutes,
                                    tweetFields: tweetFields,
                                    expansions: expansions,
                                    mediaFields: mediaFields,
                                    pollFields: pollFields,
                                    userFields: userFields,
                                    placeFields: placeFields,
                                    startTime: startTime,
                                    endTime: endTime
                                )
                            )
                        }
                    }
                }
            }
        }

        public struct Label: Sendable {
            let contract: X.API
            public var stream: X.Path.Tweets.Label.Stream { .init(contract: contract) }

            public struct Stream: Sendable {
                let contract: X.API
                public func get(
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                ) async throws(X.Failure) -> X.StreamLabelsComplianceResponse {
                    try await self.contract.tweets.label.stream.get(X.API.Tweets.Label.Stream.Request.GetQuery(backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime)).body
                }
                public func getReply(
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Label.Stream.Reply.GetHeaders, X.StreamLabelsComplianceResponse> {
                    try await self.contract.tweets.label.stream.get(X.API.Tweets.Label.Stream.Request.GetQuery(backfillMinutes: backfillMinutes, startTime: startTime, endTime: endTime))
                }
            }
        }

        public struct Sample: Sendable {
            let contract: X.API
            public var stream: X.Path.Tweets.Sample.Stream { .init(contract: contract) }

            public struct Stream: Sendable {
                let contract: X.API
                public func get(
                    backfillMinutes: Int64? = nil,
                    tweetFields: X.Joined<X.API.Tweets.Sample.Stream.Request.GetQuery.TweetFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Sample.Stream.Request.GetQuery.Expansions>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Sample.Stream.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Sample.Stream.Request.GetQuery.PollFields>? = nil,
                    userFields: X.Joined<X.API.Tweets.Sample.Stream.Request.GetQuery.UserFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Sample.Stream.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> X.StreamPostsSampleResponse {
                    try await self.contract.tweets.sample.stream.get(
                        X.API.Tweets.Sample.Stream.Request.GetQuery(
                            backfillMinutes: backfillMinutes,
                            tweetFields: tweetFields,
                            expansions: expansions,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            userFields: userFields,
                            placeFields: placeFields
                        )
                    ).body
                }
                public func getReply(
                    backfillMinutes: Int64? = nil,
                    tweetFields: X.Joined<X.API.Tweets.Sample.Stream.Request.GetQuery.TweetFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Sample.Stream.Request.GetQuery.Expansions>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Sample.Stream.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Sample.Stream.Request.GetQuery.PollFields>? = nil,
                    userFields: X.Joined<X.API.Tweets.Sample.Stream.Request.GetQuery.UserFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Sample.Stream.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Sample.Stream.Reply.GetHeaders, X.StreamPostsSampleResponse> {
                    try await self.contract.tweets.sample.stream.get(
                        X.API.Tweets.Sample.Stream.Request.GetQuery(
                            backfillMinutes: backfillMinutes,
                            tweetFields: tweetFields,
                            expansions: expansions,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            userFields: userFields,
                            placeFields: placeFields
                        )
                    )
                }
            }
        }

        public struct Sample10: Sendable {
            let contract: X.API
            public var stream: X.Path.Tweets.Sample10.Stream { .init(contract: contract) }

            public struct Stream: Sendable {
                let contract: X.API
                public func get(
                    partition: Int64,
                    backfillMinutes: Int64? = nil,
                    tweetFields: X.Joined<X.API.Tweets.Sample10.Stream.Request.GetQuery.TweetFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Sample10.Stream.Request.GetQuery.Expansions>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Sample10.Stream.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Sample10.Stream.Request.GetQuery.PollFields>? = nil,
                    userFields: X.Joined<X.API.Tweets.Sample10.Stream.Request.GetQuery.UserFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Sample10.Stream.Request.GetQuery.PlaceFields>? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                ) async throws(X.Failure) -> X.StreamPostsSample10Response {
                    try await self.contract.tweets.sample10.stream.get(
                        X.API.Tweets.Sample10.Stream.Request.GetQuery(
                            partition: partition,
                            backfillMinutes: backfillMinutes,
                            tweetFields: tweetFields,
                            expansions: expansions,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            userFields: userFields,
                            placeFields: placeFields,
                            startTime: startTime,
                            endTime: endTime
                        )
                    ).body
                }
                public func getReply(
                    partition: Int64,
                    backfillMinutes: Int64? = nil,
                    tweetFields: X.Joined<X.API.Tweets.Sample10.Stream.Request.GetQuery.TweetFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Sample10.Stream.Request.GetQuery.Expansions>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Sample10.Stream.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Sample10.Stream.Request.GetQuery.PollFields>? = nil,
                    userFields: X.Joined<X.API.Tweets.Sample10.Stream.Request.GetQuery.UserFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Sample10.Stream.Request.GetQuery.PlaceFields>? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Sample10.Stream.Reply.GetHeaders, X.StreamPostsSample10Response> {
                    try await self.contract.tweets.sample10.stream.get(
                        X.API.Tweets.Sample10.Stream.Request.GetQuery(
                            partition: partition,
                            backfillMinutes: backfillMinutes,
                            tweetFields: tweetFields,
                            expansions: expansions,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            userFields: userFields,
                            placeFields: placeFields,
                            startTime: startTime,
                            endTime: endTime
                        )
                    )
                }
            }
        }

        public struct Search: Sendable {
            let contract: X.API
            public var all: X.Path.Tweets.Search.All { .init(contract: contract) }
            public var recent: X.Path.Tweets.Search.Recent { .init(contract: contract) }
            public var stream: X.Path.Tweets.Search.Stream { .init(contract: contract) }
            public var webhooks: X.Path.Tweets.Search.Webhooks { .init(contract: contract) }
            public func webhook(_ webhookId: String) -> X.Path.Tweets.Search.Webhook { .init(contract: contract, webhookId: webhookId) }

            public struct All: Sendable {
                let contract: X.API
                public func get(
                    query: String,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    sinceId: String? = nil,
                    untilId: String? = nil,
                    maxResults: Int64? = nil,
                    nextToken: String? = nil,
                    paginationToken: String? = nil,
                    sortOrder: X.API.Tweets.Search.All.Request.GetQuery.SortOrder? = nil,
                    postFields: X.Joined<X.API.Tweets.Search.All.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Search.All.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Tweets.Search.All.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Search.All.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Search.All.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Search.All.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> X.SearchPostsAllResponse {
                    try await self.contract.tweets.search.all.get(
                        X.API.Tweets.Search.All.Request.GetQuery(
                            query: query,
                            startTime: startTime,
                            endTime: endTime,
                            sinceId: sinceId,
                            untilId: untilId,
                            maxResults: maxResults,
                            nextToken: nextToken,
                            paginationToken: paginationToken,
                            sortOrder: sortOrder,
                            postFields: postFields,
                            expansions: expansions,
                            userFields: userFields,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            placeFields: placeFields
                        )
                    ).body
                }
                public func getReply(
                    query: String,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    sinceId: String? = nil,
                    untilId: String? = nil,
                    maxResults: Int64? = nil,
                    nextToken: String? = nil,
                    paginationToken: String? = nil,
                    sortOrder: X.API.Tweets.Search.All.Request.GetQuery.SortOrder? = nil,
                    postFields: X.Joined<X.API.Tweets.Search.All.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Search.All.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Tweets.Search.All.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Search.All.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Search.All.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Search.All.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Search.All.Reply.GetHeaders, X.SearchPostsAllResponse> {
                    try await self.contract.tweets.search.all.get(
                        X.API.Tweets.Search.All.Request.GetQuery(
                            query: query,
                            startTime: startTime,
                            endTime: endTime,
                            sinceId: sinceId,
                            untilId: untilId,
                            maxResults: maxResults,
                            nextToken: nextToken,
                            paginationToken: paginationToken,
                            sortOrder: sortOrder,
                            postFields: postFields,
                            expansions: expansions,
                            userFields: userFields,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            placeFields: placeFields
                        )
                    )
                }
            }

            public struct Recent: Sendable {
                let contract: X.API
                public func get(
                    query: String,
                    maxResults: Int64? = nil,
                    nextToken: String? = nil,
                    paginationToken: String? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    sinceId: String? = nil,
                    untilId: String? = nil,
                    sortOrder: X.API.Tweets.Search.Recent.Request.GetQuery.SortOrder? = nil,
                    postFields: X.Joined<X.API.Tweets.Search.Recent.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Search.Recent.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Tweets.Search.Recent.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Search.Recent.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Search.Recent.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Search.Recent.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> X.SearchPostsRecentResponse {
                    try await self.contract.tweets.search.recent.get(
                        X.API.Tweets.Search.Recent.Request.GetQuery(
                            query: query,
                            maxResults: maxResults,
                            nextToken: nextToken,
                            paginationToken: paginationToken,
                            startTime: startTime,
                            endTime: endTime,
                            sinceId: sinceId,
                            untilId: untilId,
                            sortOrder: sortOrder,
                            postFields: postFields,
                            expansions: expansions,
                            userFields: userFields,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            placeFields: placeFields
                        )
                    ).body
                }
                public func getReply(
                    query: String,
                    maxResults: Int64? = nil,
                    nextToken: String? = nil,
                    paginationToken: String? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    sinceId: String? = nil,
                    untilId: String? = nil,
                    sortOrder: X.API.Tweets.Search.Recent.Request.GetQuery.SortOrder? = nil,
                    postFields: X.Joined<X.API.Tweets.Search.Recent.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Search.Recent.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Tweets.Search.Recent.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Search.Recent.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Search.Recent.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Search.Recent.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Search.Recent.Reply.GetHeaders, X.SearchPostsRecentResponse> {
                    try await self.contract.tweets.search.recent.get(
                        X.API.Tweets.Search.Recent.Request.GetQuery(
                            query: query,
                            maxResults: maxResults,
                            nextToken: nextToken,
                            paginationToken: paginationToken,
                            startTime: startTime,
                            endTime: endTime,
                            sinceId: sinceId,
                            untilId: untilId,
                            sortOrder: sortOrder,
                            postFields: postFields,
                            expansions: expansions,
                            userFields: userFields,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            placeFields: placeFields
                        )
                    )
                }
            }

            public struct Stream: Sendable {
                let contract: X.API
                public var rules: X.Path.Tweets.Search.Stream.Rules { .init(contract: contract) }
                public func get(
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    tweetFields: X.Joined<X.API.Tweets.Search.Stream.Request.GetQuery.TweetFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Search.Stream.Request.GetQuery.Expansions>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Search.Stream.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Search.Stream.Request.GetQuery.PollFields>? = nil,
                    userFields: X.Joined<X.API.Tweets.Search.Stream.Request.GetQuery.UserFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Search.Stream.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> X.StreamPostsResponse {
                    try await self.contract.tweets.search.stream.get(
                        X.API.Tweets.Search.Stream.Request.GetQuery(
                            backfillMinutes: backfillMinutes,
                            startTime: startTime,
                            endTime: endTime,
                            tweetFields: tweetFields,
                            expansions: expansions,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            userFields: userFields,
                            placeFields: placeFields
                        )
                    ).body
                }
                public func getReply(
                    backfillMinutes: Int64? = nil,
                    startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                    tweetFields: X.Joined<X.API.Tweets.Search.Stream.Request.GetQuery.TweetFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Search.Stream.Request.GetQuery.Expansions>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Search.Stream.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Search.Stream.Request.GetQuery.PollFields>? = nil,
                    userFields: X.Joined<X.API.Tweets.Search.Stream.Request.GetQuery.UserFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Search.Stream.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Search.Stream.Reply.GetHeaders, X.StreamPostsResponse> {
                    try await self.contract.tweets.search.stream.get(
                        X.API.Tweets.Search.Stream.Request.GetQuery(
                            backfillMinutes: backfillMinutes,
                            startTime: startTime,
                            endTime: endTime,
                            tweetFields: tweetFields,
                            expansions: expansions,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            userFields: userFields,
                            placeFields: placeFields
                        )
                    )
                }

                public struct Rules: Sendable {
                    let contract: X.API
                    public var counts: X.Path.Tweets.Search.Stream.Rules.Counts { .init(contract: contract) }
                    public func get(ids: X.Joined<String>? = nil, maxResults: Int64? = nil, paginationToken: String? = nil) async throws(X.Failure) -> X.GetRulesResponse {
                        try await self.contract.tweets.search.stream.rules.get(X.API.Tweets.Search.Stream.Rules.Request.GetQuery(ids: ids, maxResults: maxResults, paginationToken: paginationToken))
                            .body
                    }
                    public func create(
                        _ query: X.API.Tweets.Search.Stream.Rules.Request.CreateQuery,
                        _ request: X.API.Tweets.Search.Stream.Rules.Request.Create
                    ) async throws(X.Failure) -> X.UpdateRulesResponse { try await self.contract.tweets.search.stream.rules.create(query, request).body }
                    public func getReply(
                        ids: X.Joined<String>? = nil,
                        maxResults: Int64? = nil,
                        paginationToken: String? = nil
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Search.Stream.Rules.Reply.GetHeaders, X.GetRulesResponse> {
                        try await self.contract.tweets.search.stream.rules.get(X.API.Tweets.Search.Stream.Rules.Request.GetQuery(ids: ids, maxResults: maxResults, paginationToken: paginationToken))
                    }
                    public func createReply(
                        _ query: X.API.Tweets.Search.Stream.Rules.Request.CreateQuery,
                        _ request: X.API.Tweets.Search.Stream.Rules.Request.Create
                    ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Search.Stream.Rules.Reply.CreateHeaders, X.UpdateRulesResponse> {
                        try await self.contract.tweets.search.stream.rules.create(query, request)
                    }

                    public struct Counts: Sendable {
                        let contract: X.API
                        public func get(rulesCountFields: String? = nil) async throws(X.Failure) -> X.GetRuleCountsResponse {
                            try await self.contract.tweets.search.stream.rules.counts.get(X.API.Tweets.Search.Stream.Rules.Counts.Request.GetQuery(rulesCountFields: rulesCountFields)).body
                        }
                        public func getReply(
                            rulesCountFields: String? = nil
                        ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Search.Stream.Rules.Counts.Reply.GetHeaders, X.GetRuleCountsResponse> {
                            try await self.contract.tweets.search.stream.rules.counts.get(X.API.Tweets.Search.Stream.Rules.Counts.Request.GetQuery(rulesCountFields: rulesCountFields))
                        }
                    }
                }
            }

            public struct Webhooks: Sendable {
                let contract: X.API
                public func get() async throws(X.Failure) -> X.GetWebhooksStreamLinksResponse { try await self.contract.tweets.search.webhooks.get().body }
                public func getReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Search.Webhooks.Reply.GetHeaders, X.GetWebhooksStreamLinksResponse> {
                    try await self.contract.tweets.search.webhooks.get()
                }
            }

            public struct Webhook: Sendable {
                let contract: X.API
                let webhookId: String
                public func update() async throws(X.Failure) -> X.CreateWebhooksStreamLinkResponse { try await self.contract.tweets.search.webhooks.update(webhookId: self.webhookId).body }
                public func delete() async throws(X.Failure) -> X.DeleteWebhooksStreamLinkResponse { try await self.contract.tweets.search.webhooks.delete(webhookId: self.webhookId).body }
                public func updateReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Search.Webhooks.Reply.UpdateHeaders, X.CreateWebhooksStreamLinkResponse> {
                    try await self.contract.tweets.search.webhooks.update(webhookId: self.webhookId)
                }
                public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Search.Webhooks.Reply.DeleteHeaders, X.DeleteWebhooksStreamLinkResponse> {
                    try await self.contract.tweets.search.webhooks.delete(webhookId: self.webhookId)
                }
            }
        }

        public struct Item: Sendable {
            let contract: X.API
            let id: String
            public var likingUsers: X.Path.Tweets.Item.LikingUsers { .init(contract: contract, id: id) }
            public var quoteTweets: X.Path.Tweets.Item.QuoteTweets { .init(contract: contract, id: id) }
            public var retweetedBy: X.Path.Tweets.Item.RetweetedBy { .init(contract: contract, id: id) }
            public var retweets: X.Path.Tweets.Item.Retweets { .init(contract: contract, id: id) }
            public func get(
                postFields: X.Joined<X.API.Tweets.Request.GetIdQuery.PostFields>? = nil,
                expansions: X.Joined<X.API.Tweets.Request.GetIdQuery.Expansions>? = nil,
                userFields: X.Joined<X.API.Tweets.Request.GetIdQuery.UserFields>? = nil,
                mediaFields: X.Joined<X.API.Tweets.Request.GetIdQuery.MediaFields>? = nil,
                pollFields: X.Joined<X.API.Tweets.Request.GetIdQuery.PollFields>? = nil,
                placeFields: X.Joined<X.API.Tweets.Request.GetIdQuery.PlaceFields>? = nil
            ) async throws(X.Failure) -> X.GetPostsByIdResponse {
                try await self.contract.tweets.get(
                    id: self.id,
                    X.API.Tweets.Request.GetIdQuery(postFields: postFields, expansions: expansions, userFields: userFields, mediaFields: mediaFields, pollFields: pollFields, placeFields: placeFields)
                ).body
            }
            public func delete() async throws(X.Failure) -> X.DeletePostsResponse { try await self.contract.tweets.delete(id: self.id).body }
            public func getReply(
                postFields: X.Joined<X.API.Tweets.Request.GetIdQuery.PostFields>? = nil,
                expansions: X.Joined<X.API.Tweets.Request.GetIdQuery.Expansions>? = nil,
                userFields: X.Joined<X.API.Tweets.Request.GetIdQuery.UserFields>? = nil,
                mediaFields: X.Joined<X.API.Tweets.Request.GetIdQuery.MediaFields>? = nil,
                pollFields: X.Joined<X.API.Tweets.Request.GetIdQuery.PollFields>? = nil,
                placeFields: X.Joined<X.API.Tweets.Request.GetIdQuery.PlaceFields>? = nil
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Reply.GetIdHeaders, X.GetPostsByIdResponse> {
                try await self.contract.tweets.get(
                    id: self.id,
                    X.API.Tweets.Request.GetIdQuery(postFields: postFields, expansions: expansions, userFields: userFields, mediaFields: mediaFields, pollFields: pollFields, placeFields: placeFields)
                )
            }
            public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Reply.DeleteHeaders, X.DeletePostsResponse> { try await self.contract.tweets.delete(id: self.id) }

            public struct LikingUsers: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Tweets.LikingUsers.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.LikingUsers.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Tweets.LikingUsers.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> X.GetPostsLikingUsersResponse {
                    try await self.contract.tweets.likingUsers.get(
                        id: self.id,
                        X.API.Tweets.LikingUsers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Tweets.LikingUsers.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.LikingUsers.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Tweets.LikingUsers.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.LikingUsers.Reply.GetHeaders, X.GetPostsLikingUsersResponse> {
                    try await self.contract.tweets.likingUsers.get(
                        id: self.id,
                        X.API.Tweets.LikingUsers.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    )
                }
            }

            public struct QuoteTweets: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    exclude: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.Exclude>? = nil,
                    postFields: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> X.GetPostsQuotedPostsResponse {
                    try await self.contract.tweets.quoteTweets.get(
                        id: self.id,
                        X.API.Tweets.QuoteTweets.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            exclude: exclude,
                            postFields: postFields,
                            expansions: expansions,
                            userFields: userFields,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            placeFields: placeFields
                        )
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    exclude: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.Exclude>? = nil,
                    postFields: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.QuoteTweets.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.QuoteTweets.Reply.GetHeaders, X.GetPostsQuotedPostsResponse> {
                    try await self.contract.tweets.quoteTweets.get(
                        id: self.id,
                        X.API.Tweets.QuoteTweets.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            exclude: exclude,
                            postFields: postFields,
                            expansions: expansions,
                            userFields: userFields,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            placeFields: placeFields
                        )
                    )
                }
            }

            public struct RetweetedBy: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Tweets.RetweetedBy.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.RetweetedBy.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Tweets.RetweetedBy.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> X.GetPostsRepostedByResponse {
                    try await self.contract.tweets.retweetedBy.get(
                        id: self.id,
                        X.API.Tweets.RetweetedBy.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    userFields: X.Joined<X.API.Tweets.RetweetedBy.Request.GetQuery.UserFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.RetweetedBy.Request.GetQuery.Expansions>? = nil,
                    postFields: X.Joined<X.API.Tweets.RetweetedBy.Request.GetQuery.PostFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.RetweetedBy.Reply.GetHeaders, X.GetPostsRepostedByResponse> {
                    try await self.contract.tweets.retweetedBy.get(
                        id: self.id,
                        X.API.Tweets.RetweetedBy.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, userFields: userFields, expansions: expansions, postFields: postFields)
                    )
                }
            }

            public struct Retweets: Sendable {
                let contract: X.API
                let id: String
                public func get(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    postFields: X.Joined<X.API.Tweets.Retweets.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Retweets.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Tweets.Retweets.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Retweets.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Retweets.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Retweets.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> X.GetPostsRepostsResponse {
                    try await self.contract.tweets.retweets.get(
                        id: self.id,
                        X.API.Tweets.Retweets.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            postFields: postFields,
                            expansions: expansions,
                            userFields: userFields,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            placeFields: placeFields
                        )
                    ).body
                }
                public func getReply(
                    maxResults: Int64? = nil,
                    paginationToken: String? = nil,
                    postFields: X.Joined<X.API.Tweets.Retweets.Request.GetQuery.PostFields>? = nil,
                    expansions: X.Joined<X.API.Tweets.Retweets.Request.GetQuery.Expansions>? = nil,
                    userFields: X.Joined<X.API.Tweets.Retweets.Request.GetQuery.UserFields>? = nil,
                    mediaFields: X.Joined<X.API.Tweets.Retweets.Request.GetQuery.MediaFields>? = nil,
                    pollFields: X.Joined<X.API.Tweets.Retweets.Request.GetQuery.PollFields>? = nil,
                    placeFields: X.Joined<X.API.Tweets.Retweets.Request.GetQuery.PlaceFields>? = nil
                ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Tweets.Retweets.Reply.GetHeaders, X.GetPostsRepostsResponse> {
                    try await self.contract.tweets.retweets.get(
                        id: self.id,
                        X.API.Tweets.Retweets.Request.GetQuery(
                            maxResults: maxResults,
                            paginationToken: paginationToken,
                            postFields: postFields,
                            expansions: expansions,
                            userFields: userFields,
                            mediaFields: mediaFields,
                            pollFields: pollFields,
                            placeFields: placeFields
                        )
                    )
                }
            }
        }
    }
}

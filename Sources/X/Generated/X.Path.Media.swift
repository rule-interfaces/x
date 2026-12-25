public import Form

extension X.Path {
    public struct Media: Sendable {
        let contract: X.API
        public var amplify: X.Path.Media.Amplify { .init(contract: contract) }
        public var analytics: X.Path.Media.Analytics { .init(contract: contract) }
        public var library: X.Path.Media.Library { .init(contract: contract) }
        public var metadata: X.Path.Media.Metadata { .init(contract: contract) }
        public var subtitles: X.Path.Media.Subtitles { .init(contract: contract) }
        public var upload: X.Path.Media.Upload { .init(contract: contract) }
        public func mediaKey(_ mediaKey: String) -> X.Path.Media.MediaKey { .init(contract: contract, mediaKey: mediaKey) }
        public func get(mediaKeys: X.Joined<String>, mediaFields: X.Joined<X.API.Media.Request.GetQueryQuery.MediaFields>? = nil) async throws(X.Failure) -> X.GetMediaByMediaKeysResponse {
            try await self.contract.media.get(X.API.Media.Request.GetQueryQuery(mediaKeys: mediaKeys, mediaFields: mediaFields))
        }

        public struct Amplify: Sendable {
            let contract: X.API
            public var posts: X.Path.Media.Amplify.Posts { .init(contract: contract) }
            public var programs: X.Path.Media.Amplify.Programs { .init(contract: contract) }
            public func program(_ programId: String) -> X.Path.Media.Amplify.Program { .init(contract: contract, programId: programId) }

            public struct Posts: Sendable {
                let contract: X.API
                public func create(
                    postId: String,
                    programIds: [String],
                    blockedAdvertiserIds: [String]? = nil,
                    promotionEndsAt: String? = nil
                ) async throws(X.Failure) -> X.AddPostToAmplifyProgramsResponse {
                    try await self.contract.media.amplify.posts.create(
                        X.API.Media.Amplify.Posts.Request.Create(postId: postId, programIds: programIds, blockedAdvertiserIds: blockedAdvertiserIds, promotionEndsAt: promotionEndsAt)
                    )
                }
            }

            public struct Programs: Sendable {
                let contract: X.API
                public func get() async throws(X.Failure) -> X.GetAmplifyProgramsResponse { try await self.contract.media.amplify.programs.get() }
            }

            public struct Program: Sendable {
                let contract: X.API
                let programId: String
                public var posts: X.Path.Media.Amplify.Program.Posts { .init(contract: contract, programId: programId) }
                public func get() async throws(X.Failure) -> X.GetAmplifyProgramResponse { try await self.contract.media.amplify.programs.get(programId: self.programId) }

                public struct Posts: Sendable {
                    let contract: X.API
                    let programId: String
                    public func get() async throws(X.Failure) -> X.GetAmplifyProgramPostsResponse { try await self.contract.media.amplify.programs.posts.get(programId: self.programId) }
                }
            }
        }

        public struct Analytics: Sendable {
            let contract: X.API
            public func get(
                mediaKeys: X.Joined<String>,
                startTime: String,
                endTime: String,
                granularity: X.API.Media.Analytics.Request.GetQuery.Granularity? = nil,
                mediaAnalyticsFields: X.Joined<X.API.Media.Analytics.Request.GetQuery.MediaAnalyticsFields>? = nil
            ) async throws(X.Failure) -> X.GetMediaAnalyticsResponse {
                try await self.contract.media.analytics.get(
                    X.API.Media.Analytics.Request.GetQuery(mediaKeys: mediaKeys, startTime: startTime, endTime: endTime, granularity: granularity, mediaAnalyticsFields: mediaAnalyticsFields)
                )
            }
        }

        public struct Library: Sendable {
            let contract: X.API
            public var categories: X.Path.Media.Library.Categories { .init(contract: contract) }
            public func create(
                mediaKey: String,
                description: String? = nil,
                label: String? = nil,
                monetization: X.AddMediaToLibraryMonetization? = nil,
                name: String? = nil,
                title: String? = nil
            ) async throws(X.Failure) -> X.AddMediaToLibraryResponse {
                try await self.contract.media.library.create(
                    X.API.Media.Library.Request.Create(mediaKey: mediaKey, description: description, label: label, monetization: monetization, name: name, title: title)
                )
            }

            public struct Categories: Sendable {
                let contract: X.API
                public func get(lang: String? = nil) async throws(X.Failure) -> X.GetMediaLibraryCategoriesResponse {
                    try await self.contract.media.library.categories.get(X.API.Media.Library.Categories.Request.GetQuery(lang: lang))
                }
            }
        }

        public struct Metadata: Sendable {
            let contract: X.API
            public func create(id: String, metadata: X.CreateMediaMetadataMetadata) async throws(X.Failure) -> X.CreateMediaMetadataResponse {
                try await self.contract.media.metadata.create(X.API.Media.Metadata.Request.Create(id: id, metadata: metadata))
            }
        }

        public struct Subtitles: Sendable {
            let contract: X.API
            public func create(
                id: String,
                mediaCategory: X.API.Media.Subtitles.Request.Create.MediaCategory,
                subtitles: X.CreateMediaSubtitlesSubtitles
            ) async throws(X.Failure) -> X.CreateMediaSubtitlesResponse {
                try await self.contract.media.subtitles.create(X.API.Media.Subtitles.Request.Create(id: id, mediaCategory: mediaCategory, subtitles: subtitles))
            }
            public func delete(id: String, languageCode: String, mediaCategory: String) async throws(X.Failure) -> X.DeleteMediaSubtitlesResponse {
                try await self.contract.media.subtitles.delete(X.API.Media.Subtitles.Request.Delete(id: id, languageCode: languageCode, mediaCategory: mediaCategory))
            }
        }

        public struct Upload: Sendable {
            let contract: X.API
            public var initialize: X.Path.Media.Upload.Initialize { .init(contract: contract) }
            public func callAsFunction(_ id: String) -> X.Path.Media.Upload.Item { .init(contract: contract, id: id) }
            public func get(mediaId: String, command: String? = nil) async throws(X.Failure) -> X.GetMediaUploadStatusResponse {
                try await self.contract.media.upload.get(X.API.Media.Upload.Request.GetQuery(mediaId: mediaId, command: command))
            }
            public func create(
                media: X.API.Media.Upload.Request.Create.Media,
                mediaCategory: X.API.Media.Upload.Request.Create.MediaCategory,
                additionalOwners: String? = nil
            ) async throws(X.Failure) -> X.MediaUploadResponse {
                try await self.contract.media.upload.create(X.API.Media.Upload.Request.Create(media: media, mediaCategory: mediaCategory, additionalOwners: additionalOwners))
            }

            public struct Initialize: Sendable {
                let contract: X.API
                public func create(
                    additionalOwners: [String]? = nil,
                    mediaCategory: X.API.Media.Upload.Initialize.Request.Create.MediaCategory? = nil,
                    mediaType: X.API.Media.Upload.Initialize.Request.Create.MediaType? = nil,
                    shared: Bool? = nil,
                    totalBytes: Int64? = nil
                ) async throws(X.Failure) -> X.InitializeMediaUploadResponse {
                    try await self.contract.media.upload.initialize.create(
                        X.API.Media.Upload.Initialize.Request.Create(additionalOwners: additionalOwners, mediaCategory: mediaCategory, mediaType: mediaType, shared: shared, totalBytes: totalBytes)
                    )
                }
            }

            public struct Item: Sendable {
                let contract: X.API
                let id: String
                public func append(media: X.API.Media.Upload.Request.Append.Media, segmentIndex: Int64) async throws(X.Failure) -> X.AppendMediaUploadResponse {
                    try await self.contract.media.upload.append(id: self.id, X.API.Media.Upload.Request.Append(media: media, segmentIndex: segmentIndex))
                }
                public func finalize() async throws(X.Failure) -> X.FinalizeMediaUploadResponse { try await self.contract.media.upload.finalize(id: self.id) }
            }
        }

        public struct MediaKey: Sendable {
            let contract: X.API
            let mediaKey: String
            public func replace(
                description: String? = nil,
                label: String? = nil,
                monetization: X.UpdateMediaInLibraryMonetization? = nil,
                name: String? = nil,
                title: String? = nil
            ) async throws(X.Failure) -> X.UpdateMediaInLibraryResponse {
                try await self.contract.media.library.replace(
                    mediaKey: self.mediaKey,
                    X.API.Media.Library.Request.Replace(description: description, label: label, monetization: monetization, name: name, title: title)
                )
            }
            public func delete() async throws(X.Failure) -> X.RemoveMediaFromLibraryResponse { try await self.contract.media.library.delete(mediaKey: self.mediaKey) }
        }
    }
}

#if HTTPClient
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import HTTP_Router_Reply
    import IETF_RFC_9110
    import Testing
    import X

    extension X.API {
        @Suite
        struct Test {
            @Suite
            struct Unit {}
        }
    }

    extension X.API.Test.Unit {
        @Test(.timeLimit(.minutes(1)))
        func `the account is read at users me with its fields joined by commas`() async throws {
            let wire = Wire(#"{"data":{"id":"7","username":"ada","name":"Ada","confirmed_email":"ada@example.com"}}"#)
            let user = try await X.API(over: wire.client).users.me.get(.init(userFields: [.confirmedEmail, .profileImageUrl])).body.data

            #expect(user?.confirmedEmail == "ada@example.com")
            #expect(wire.request?.method == .get)
            #expect(wire.request?.target.reference == "/2/users/me?user.fields=confirmed_email,profile_image_url")
        }

        @Test(.timeLimit(.minutes(1)))
        func `an upload begins with its type, size and category as JSON`() async throws {
            let wire = Wire(#"{"data":{"id":"77","media_key":"7_77"}}"#)
            let media = try await X.API(over: wire.client).media.upload.initialize
                .create(.init(mediaCategory: .tweetVideo, mediaType: .videoMp4, totalBytes: 3))
                .body.data

            #expect(media?.mediaKey == "7_77")
            #expect(wire.request?.target.reference == "/2/media/upload/initialize")
            #expect(text(wire.request?.content) == #"{"media_category":"tweet_video","media_type":"video/mp4","total_bytes":3}"#)
        }

        @Test(.timeLimit(.minutes(1)))
        func `a part is appended as a file part with its segment index`() async throws {
            let wire = Wire()
            let media = HTTP.Body.Multipart.File(name: "part.bin", content: "bytes".utf8.map(Byte.init(bitPattern:)))
            _ = try await X.API(over: wire.client).media.upload.append(id: "77", .init(media: media, segmentIndex: 2))

            #expect(wire.request?.target.reference == "/2/media/upload/77/append")
            let content = text(wire.request?.content)
            #expect(content.contains(#"Content-Disposition: form-data; filename="part.bin"; name="media""#))
            #expect(content.contains("\r\nbytes\r\n"))
            #expect(content.contains(#"name="segment_index""#))
        }

        @Test(.timeLimit(.minutes(1)))
        func `a repeated create carries its idempotency key`() async throws {
            let wire = Wire(#"{"data":{"id":"1","text":"a"}}"#)
            _ = try await X.API(over: wire.client).tweets.create(.init(idempotencyKey: "once"), .init(text: "a"))

            #expect(wire.request?.headers[try HTTP.Field.Name("Idempotency-Key")].first?.text == "once")
        }

        @Test(.timeLimit(.minutes(1)))
        func `the state of an upload is asked with the id and the command, and reads why X failed it`() async throws {
            let wire = Wire(#"{"data":{"id":"77","processing_info":{"state":"failed","error":{"code":1,"message":"Unsupported codec"}}}}"#)
            let media = try await X.API(over: wire.client).media.upload.get(.init(mediaId: "77", command: "STATUS")).body.data

            #expect(media?.processingInfo?.error?.message == "Unsupported codec")
            #expect(wire.request?.target.reference == "/2/media/upload?media_id=77&command=STATUS")
        }

        @Test(.timeLimit(.minutes(1)))
        func `the account's posts are listed with their attachments and without replies`() async throws {
            let wire = Wire(#"{"data":[{"id":"88","text":"a","attachments":{"media_keys":["7_77"]}}],"meta":{"next_token":"n"}}"#)
            let page = try await X.API(over: wire.client).users.tweets
                .get(id: "7", .init(maxResults: 100, exclude: [.replies, .retweets], postFields: [.attachments]))

            #expect(page.body.data?.first?.attachments?.mediaKeys == ["7_77"])
            #expect(page.body.data?.first?.address?.value == "https://x.com/i/status/88")
            #expect(page.body.meta?.nextToken == "n")
            #expect(wire.request?.target.reference == "/2/users/7/tweets?max_results=100&exclude=replies,retweets&post.fields=attachments")
        }

        @Test(.timeLimit(.minutes(1)))
        func `a refusal keeps what the service says of it`() async {
            let wire = Wire(#"{"title":"Invalid Request","detail":"Your media IDs are invalid."}"#, status: 400)

            await #expect(
                throws: X.Failure.refused(X.Error(title: "Invalid Request", detail: "Your media IDs are invalid.", type: nil, error: nil), .badRequest)
            ) {
                try await X.API(over: wire.client).tweets.create(.init(), .init(text: "a"))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `a refusal with a code and a message keeps the message`() async {
            let wire = Wire(#"{"code":88,"message":"Rate limit exceeded"}"#, status: 429)

            await #expect(
                throws: X.Failure.refused(X.Error(title: nil, detail: nil, type: nil, error: nil, message: "Rate limit exceeded"), .init(429))
            ) {
                try await X.API(over: wire.client).tweets.create(.init(), .init(text: "a"))
            }
        }
    }
#endif

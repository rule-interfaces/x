#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP_Router_Interface
    import Testing
    import X

    extension Allocations {
        // CEILING: An address holds its text and the parts of the URI read from it.
        @Test
        func `X.Post.address by hand`() {
            let post = X.Post(id: "a", text: "a", attachments: nil)
            Self.record("X.Post.address", expected: 3) { Benchmark.consume(post.address) }
        }

        // CEILING: A coder holds the closures it composes.
        @Test
        func `X.Post.Page.Target by hand`() {
            Self.record("X.Post.Page.Target.body", expected: 3) { Benchmark.consume(X.Post.Page.Target().body) }
        }

        @Test
        func `a Posts Create route allocates once plus once per literal path part`() {
            Self.record("X.Posts.Create.route", expected: 2) { Benchmark.consume(X.Posts.Create.route) }
        }

        @Test
        func `a Posts List route allocates once plus once per literal path part`() {
            Self.record("X.Posts.List.route", expected: 2) { Benchmark.consume(X.Posts.List.route) }
        }

        @Test
        func `a Tokens Create route allocates once plus once per literal path part`() {
            Self.record("X.Tokens.Create.route", expected: 2) { Benchmark.consume(X.Tokens.Create.route) }
        }

        @Test
        func `a Uploads Append route allocates once plus once per literal path part`() {
            Self.record("X.Uploads.Append.route", expected: 3) { Benchmark.consume(X.Uploads.Append.route) }
        }

        @Test
        func `a Uploads Finalize route allocates once plus once per literal path part`() {
            Self.record("X.Uploads.Finalize.route", expected: 3) { Benchmark.consume(X.Uploads.Finalize.route) }
        }

        @Test
        func `a Uploads Initialize route allocates once plus once per literal path part`() {
            Self.record("X.Uploads.Initialize.route", expected: 2) { Benchmark.consume(X.Uploads.Initialize.route) }
        }

        @Test
        func `a Uploads Status route allocates once plus once per literal path part`() {
            Self.record("X.Uploads.Status.route", expected: 2) { Benchmark.consume(X.Uploads.Status.route) }
        }

        @Test
        func `a Users Me route allocates once plus once per literal path part`() {
            Self.record("X.Users.Me.route", expected: 2) { Benchmark.consume(X.Users.Me.route) }
        }
    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP_Router_Interface
    import Testing
    import X

    extension Allocations {
        // CEILING: An address holds its text and the parts of the URI read from it.
        @Test
        func `X.Post.address by hand`() {
            let post = X.Post(id: "a")
            Self.record("X.Post.address", expected: 3) { Benchmark.consume(post.address) }
        }

        @Test
        func `a Tokens Create route allocates once plus once per literal path part`() {
            Self.record("X.Tokens.Create.route", expected: 2) { Benchmark.consume(X.Tokens.Create.route) }
        }
    }
#endif

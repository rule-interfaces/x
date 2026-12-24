#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Testing
    import X
    import X_HTTP_Client

    extension Allocations {
        @Test
        func `a client for an account holds the origin and the authorization it prepares with`() {
            let client = HTTP.Client.answered(by: { _ in IETF.RFC.`9110`.Message.Response(status: .ok) })
            Self.record("X.client(access:over:)", expected: 5) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try X.client(access: "a", over: client))
                } catch {
                    Issue.record(error)
                }
            }
        }
    }
#endif

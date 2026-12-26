#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_7636
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import X

    @Suite
    struct `X.Tokens Tests` {}

    extension `X.Tokens Tests` {
        static let token = #"{"token_type":"bearer","access_token":"a","refresh_token":"r","expires_in":7200}"#

        @Test
        func `a code is exchanged for a token with a form`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return IETF.RFC.`9110`.Message.Response(status: .init(200), headers: .init([]), content: Self.token.utf8.map { Byte($0) })
            }
            let verifier = try IETF.RFC.`7636`.Code.Verifier("dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk")

            _ = try await X.Tokens(over: network)
                .create(.authorization(code: "code-1", redirect: IETF.RFC.`3986`.URI(unchecked: "https://example.com/back"), verifier: verifier))

            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "/2/oauth2/token")
            #expect(request.headers[.contentType].first?.text == "application/x-www-form-urlencoded")
            #expect(
                String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == "grant_type=authorization_code&code=code-1&redirect_uri=https%3A%2F%2Fexample.com%2Fback"
                    + "&code_verifier=dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk"
            )
        }
    }
#endif

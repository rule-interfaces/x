#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_6749
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import X
    import X_HTTP_Client

    @Suite
    struct `X Tests` {}

    extension `X Tests` {
        static let token = #"{"token_type":"bearer","access_token":"a","refresh_token":"r","expires_in":7200}"#

        @Test
        func `the account's client sends each call to X's origin with the access token as bearer`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return IETF.RFC.`9110`.Message.Response(status: .init(200), headers: .init([]), content: #"{"data":{"id":"7"}}"#.utf8.map { Byte($0) })
            }

            _ = try await X.API(over: try X.client(access: "access-1", over: network)).users.me.get(.init())

            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://api.x.com/2/users/me")
            #expect(request.headers[.authorization].first?.text == "Bearer access-1")
        }

        @Test
        func `the app's client asks for a token with the app's id and secret as Basic`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return IETF.RFC.`9110`.Message.Response(status: .init(200), headers: .init([]), content: Self.token.utf8.map { Byte($0) })
            }
            let password = IETF.RFC.`6749`.Client.Password(
                identifier: try IETF.RFC.`6749`.Client.Identifier("app"),
                secret: try IETF.RFC.`6749`.Client.Secret("secret")
            )

            _ = try await X.Tokens(over: try X.client(app: password, over: network)).create(.refresh("refresh-1"))

            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://api.x.com/2/oauth2/token")
            #expect(String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == "grant_type=refresh_token&refresh_token=refresh-1")
            #expect(request.headers[.authorization].first?.text == "Basic YXBwOnNlY3JldA==")
        }
    }
#endif

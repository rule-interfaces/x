#if HTTPClient
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router_Interface
    import IETF_RFC_6749
    import IETF_RFC_9110
    import Testing
    import X
    import X_HTTP_Client

    extension X.Consent {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension X.Consent.Test.Integration {
        @Test(.timeLimit(.minutes(1)))
        func `the account's client sends each call to X's origin with the access token as bearer`() async throws {
            let wire = Wire(#"{"data":{"id":"7"}}"#)
            _ = try await X.API(over: try X.client(access: "access-1", over: wire.client)).users.me.get(.init())

            #expect(wire.request?.target.reference == "https://api.x.com/2/users/me")
            #expect(wire.request?.headers[.authorization].first?.text == "Bearer access-1")
        }

        @Test(.timeLimit(.minutes(1)))
        func `the app's client asks for a token with the app's id and secret as Basic`() async throws {
            let wire = Wire(X.Tokens.Test.Unit.token)
            let password = IETF.RFC.`6749`.Client.Password(
                identifier: try IETF.RFC.`6749`.Client.Identifier("app"),
                secret: try IETF.RFC.`6749`.Client.Secret("secret")
            )
            _ = try await X.Tokens(over: try X.client(app: password, over: wire.client)).create(.refresh("refresh-1"))

            #expect(wire.request?.target.reference == "https://api.x.com/2/oauth2/token")
            #expect(text(wire.request?.content) == "grant_type=refresh_token&refresh_token=refresh-1")
            #expect(wire.request?.headers[.authorization].first?.text == "Basic YXBwOnNlY3JldA==")
        }
    }
#endif

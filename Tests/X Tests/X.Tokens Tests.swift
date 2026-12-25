import HTTP
import HTTP_Client
import HTTP_Client_Interface
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_6749
import IETF_RFC_7636
import IETF_RFC_9110
import Testing
import X

extension X.Tokens {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension X.Tokens.Test.Unit {
    static let token = #"{"token_type":"bearer","access_token":"a","refresh_token":"r","expires_in":7200}"#

    #if HTTPClient
        @Test(.timeLimit(.minutes(1)))
        func `a code is exchanged for a token with a form`() async throws {
            let wire = Wire(Self.token)
            let verifier = try IETF.RFC.`7636`.Code.Verifier("dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk")
            _ = try await X.Tokens(over: wire.client)
                .create(.authorization(code: "code-1", redirect: IETF.RFC.`3986`.URI(unchecked: "https://example.com/back"), verifier: verifier))

            #expect(wire.request?.method == .post)
            #expect(wire.request?.target.reference == "/2/oauth2/token")
            #expect(wire.request?.headers[.contentType].first?.text == "application/x-www-form-urlencoded")
            #expect(
                text(wire.request?.content)
                    == "grant_type=authorization_code&code=code-1&redirect_uri=https%3A%2F%2Fexample.com%2Fback"
                    + "&code_verifier=dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk"
            )
        }
    #endif

    @Test
    func `the consent address carries the client, the scope, the state and the S256 challenge`() throws {
        let verifier = try IETF.RFC.`7636`.Code.Verifier("dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk")
        let consent = try X.Consent(
            client: IETF.RFC.`6749`.Client.Identifier("app"),
            redirect: IETF.RFC.`3986`.URI(unchecked: "https://example.com/back"),
            scope: IETF.RFC.`6749`.Scope("tweet.read users.read"),
            state: IETF.RFC.`6749`.State("state-1"),
            verifier: verifier
        )

        #expect(
            consent.address.value
                == "https://x.com/i/oauth2/authorize?response_type=code&client_id=app&redirect_uri=https%3A%2F%2Fexample.com%2Fback"
                + "&scope=tweet.read+users.read&state=state-1&code_challenge=E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM"
                + "&code_challenge_method=S256"
        )
    }
}

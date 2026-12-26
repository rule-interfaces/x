import IETF_RFC_3986
import IETF_RFC_6749
import IETF_RFC_7636
import Testing
import X

@Suite
struct `X.Consent Tests` {}

extension `X.Consent Tests` {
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

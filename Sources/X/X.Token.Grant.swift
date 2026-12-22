public import Form

extension X.Token {
    @frozen public enum Grant: String, Hashable, CaseIterable {
        case authorization = "authorization_code"
        case refresh = "refresh_token"
    }
}

extension X.Token.Grant: Form.Coded {}

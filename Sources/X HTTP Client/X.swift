#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_6749
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import X

    extension X {
        public static let origin: IETF.RFC.`3986`.URI = IETF.RFC.`3986`.URI(unchecked: "https://api.x.com")

        public static func client(
            access token: String,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.origin(origin).bearer(bearer)
        }

        public static func client(
            app password: IETF.RFC.`6749`.Client.Password,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: .authorization, value: try .init(password.authorizationHeaderValue())))
        }
    }
#endif

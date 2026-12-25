public import X

extension X.API {
    public static func served(_ api: X.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}

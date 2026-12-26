public import IETF_RFC_3986

extension X.Post {
    public var address: IETF.RFC.`3986`.URI? {
        id.map { IETF.RFC.`3986`.URI(unchecked: "https://x.com/i/status/" + $0) }
    }
}

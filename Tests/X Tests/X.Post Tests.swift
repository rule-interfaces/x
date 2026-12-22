import HTTP_Router
import Testing
import X

extension X.Post {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension X.Post.Test.Unit {
    @Test
    func `a post is at its status address and lists the media it carries`() {
        let post = X.Post(id: "7", text: "Lantern", attachments: .init(keys: ["7_1"]))
        #expect(post.address.value == "https://x.com/i/status/7")
        #expect(post.media.map(\.description) == ["7_1"])
        #expect(X.Post(id: "8", text: "Lantern", attachments: nil).media.isEmpty)
    }

    @Test
    func `a problem holds what the service says of it`() {
        let problem = X.Error.Problem(title: "Unauthorized", detail: nil, message: "no token")
        #expect(problem.title == "Unauthorized")
        #expect(problem.detail == nil)
        #expect(problem.message == "no token")
    }

    @Test
    func `a request that did not reach the server or whose answer is unreadable says which`() {
        struct Offline: Swift.Error {}
        #expect(X.Failure.unreachable(Offline()) == .unreachable)
        #expect(X.Failure.unreadable(.malformed) == .unreadable)
    }
}

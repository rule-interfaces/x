#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Router
    import IETF_RFC_9110
    import Synchronization

    func text(_ bytes: [Byte]?) -> String {
        String(decoding: (bytes ?? []).map(\.bitPattern), as: UTF8.self)
    }

    final class Wire: Sendable {
        // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await.
        let asked = Mutex<[HTTP.Router.Request]>([])

        let status: Int

        let body: String

        init(_ body: String = "{}", status: Int = 200) {
            self.status = status
            self.body = body
        }

        var client: HTTP.Client {
            HTTP.Client.answered { [self] request in
                asked.withLock { $0.append(request) }
                return IETF.RFC.`9110`.Message.Response(status: .init(status), headers: .init([]), content: body.utf8.map { Byte($0) })
            }
        }

        var request: HTTP.Router.Request? { asked.withLock { $0.first } }
    }
#endif

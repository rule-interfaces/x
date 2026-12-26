public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var conversations: XContracts1.Chat.Conversations { get }
            var media: XContracts1.Chat.Media { get }
            var messageRequests: XContracts1.Chat.MessageRequests { get }
            var settings: XContracts1.Chat.Settings { get }
        }
    }
}

extension XContracts1.Chat: HTTP.Interface {}

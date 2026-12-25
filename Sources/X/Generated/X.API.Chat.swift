public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var conversations: X.API.Chat.Conversations { get }
            var media: X.API.Chat.Media { get }
            var messageRequests: X.API.Chat.MessageRequests { get }
            var settings: X.API.Chat.Settings { get }
        }
    }
}

extension X.API.Chat: HTTP.Interface {}

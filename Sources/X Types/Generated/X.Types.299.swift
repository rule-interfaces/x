public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expansions: Hashable, Sendable, JSON.Coded {
        public var calls: [X.Call]?
        public var media: [X.Media]?
        public var places: [X.Place]?
        public var polls: [X.Poll]?
        public var posts: [X.Post]?
        public var topics: [X.Topic]?
        public var users: [X.User]?

        public init(calls: [X.Call]? = nil, media: [X.Media]? = nil, places: [X.Place]? = nil, polls: [X.Poll]? = nil, posts: [X.Post]? = nil, topics: [X.Topic]? = nil, users: [X.User]? = nil) {
            self.calls = calls
            self.media = media
            self.places = places
            self.polls = polls
            self.posts = posts
            self.topics = topics
            self.users = users
        }
    }
}

public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnrepostPostResponseData: Hashable, Sendable, JSON.Coded {
        public var retweeted: Bool

        public init(retweeted: Bool) {
            self.retweeted = retweeted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserSourcesResponseData: Hashable, Sendable, JSON.Coded {
        public var sources: [X.ListUserSourcesResponseDataSources]

        public init(sources: [X.ListUserSourcesResponseDataSources]) {
            self.sources = sources
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUserSourceResponseData: Hashable, Sendable, JSON.Coded {
        public var source: X.CreateUserSourceResponseDataSource

        public init(source: X.CreateUserSourceResponseDataSource) {
            self.source = source
        }
    }
}

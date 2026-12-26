public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAmplifyProgramsResponseData: Hashable, Sendable, JSON.Coded {
        public var advertiserIds: [String]
        public var id: String
        public var name: String
        public var publisherIds: [String]
        public var state: X.GetAmplifyProgramsResponseData.State

        public init(advertiserIds: [String], id: String, name: String, publisherIds: [String], state: X.GetAmplifyProgramsResponseData.State) {
            self.advertiserIds = advertiserIds
            self.id = id
            self.name = name
            self.publisherIds = publisherIds
            self.state = state
        }
    }
}

extension X.GetAmplifyProgramsResponseData.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension X.GetAmplifyProgramsResponseData {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case deleted
        case other(String)
    }
}

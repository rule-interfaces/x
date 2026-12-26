public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinCallMediaAudio: Hashable, Sendable, JSON.Coded {
        public var encoding: String?
        public var sampleRate: Int64?
        public var streams: X.JoinCallMediaAudio.Streams?

        public init(encoding: String? = nil, sampleRate: Int64? = nil, streams: X.JoinCallMediaAudio.Streams? = nil) {
            self.encoding = encoding
            self.sampleRate = sampleRate
            self.streams = streams
        }
    }
}

extension X.JoinCallMediaAudio.Streams {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mixed": .mixed
            case "per_speaker": .perSpeaker
            case "both": .both
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mixed: "mixed"
        case .perSpeaker: "per_speaker"
        case .both: "both"
        case .other(let value): value
        }
    }
}

extension X.JoinCallMediaAudio {
    public enum Streams: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mixed
        case perSpeaker
        case both
        case other(String)
    }
}

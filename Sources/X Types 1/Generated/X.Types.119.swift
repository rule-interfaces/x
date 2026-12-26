public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataAltText: Hashable, Sendable, JSON.Coded {
        public var text: String

        public init(text: String) {
            self.text = text
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataContentExpiration: Hashable, Sendable, JSON.Coded {
        public var timestampSec: Double

        public init(timestampSec: Double) {
            self.timestampSec = timestampSec
        }
    }
}

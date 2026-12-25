public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMediaMetadataMetadataContentExpiration: Hashable, Sendable, JSON.Coded {
        public var timestampSec: Double

        public init(timestampSec: Double) {
            self.timestampSec = timestampSec
        }
    }
}

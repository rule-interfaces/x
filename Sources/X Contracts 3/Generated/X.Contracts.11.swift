public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts3.Tweets.Firehose.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lang: Lang.Interface, Sendable {
        public protocol Interface {
            var en: XContracts3.Tweets.Firehose.Stream.Lang.En { get }
            var ja: XContracts3.Tweets.Firehose.Stream.Lang.Ja { get }
            var ko: XContracts3.Tweets.Firehose.Stream.Lang.Ko { get }
            var pt: XContracts3.Tweets.Firehose.Stream.Lang.Pt { get }
        }
    }
}

extension XContracts3.Tweets.Firehose.Stream.Lang: HTTP.Interface {}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Tweets.Firehose.Stream {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lang: Lang.Interface, Sendable {
        public protocol Interface {
            var en: X.API.Tweets.Firehose.Stream.Lang.En { get }
            var ja: X.API.Tweets.Firehose.Stream.Lang.Ja { get }
            var ko: X.API.Tweets.Firehose.Stream.Lang.Ko { get }
            var pt: X.API.Tweets.Firehose.Stream.Lang.Pt { get }
        }
    }
}

extension X.API.Tweets.Firehose.Stream.Lang: HTTP.Interface {}

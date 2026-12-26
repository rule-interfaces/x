public import Form
public import JSON

extension X {
    public static func has(_ json: JSON, _ keys: [String]) -> Bool {
        let present = Set((json.object ?? []).map(\.key))
        return keys.allSatisfy(present.contains)
    }
}

extension X {
    public struct Alternatives<Output>: Sendable {
        let read: @Sendable (JSON) throws(JSON.Error) -> Output
        let write: @Sendable (Output) throws(JSON.Error) -> JSON

        public init(
            read: @escaping @Sendable (JSON) throws(JSON.Error) -> Output,
            write: @escaping @Sendable (Output) throws(JSON.Error) -> JSON
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension X.Alternatives: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Output { try read(try JSON.coder.parse(&input)) }

    public func serialize(_ output: borrowing Output, into buffer: inout [UInt8]) throws(JSON.Error) {
        JSON.Encode.encode(try write(copy output).value, into: &buffer)
    }
}

extension X {
    public struct Joined<Element: Hashable & Sendable & Form.Coded>: Hashable, Sendable, ExpressibleByArrayLiteral {
        public var elements: [Element]

        public init(_ elements: [Element]) { self.elements = elements }

        public init(arrayLiteral elements: Element...) { self.elements = elements }
    }
}

extension X.Joined: Form.Coded {
    public struct Fields: Form.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var fields: Fields { Fields() }
}

extension X.Joined.Fields {
    public typealias Input = Form.Node
    public typealias Output = X.Joined<Element>
    public typealias Buffer = Form.Node
    public typealias Failure = Form.Error

    public var shape: Form.Shape { .array(Element.fields.shape, .joined(by: ",")) }

    public func parse(_ input: inout Form.Node) throws(Form.Error) -> X.Joined<Element> {
        guard case .value(let text) = input else { throw .shape(path: [], expected: "a list joined by commas") }
        var elements: [Element] = []
        for part in text.split(separator: ",") {
            var node = Form.Node.value(String(part))
            elements.append(try Element.fields.parse(&node))
        }
        return .init(elements)
    }

    public func serialize(_ output: borrowing X.Joined<Element>, into buffer: inout Form.Node) throws(Form.Error) {
        var texts: [String] = []
        for element in output.elements {
            var written = Form.Node.empty
            try Element.fields.serialize(element, into: &written)
            guard case .value(let text) = written else { throw .shape(path: [], expected: "a single value") }
            texts.append(text)
        }
        buffer = texts.isEmpty ? .empty : .value(texts.joined(separator: ","))
    }
}

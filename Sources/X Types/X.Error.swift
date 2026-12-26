import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension X {
    @Coded(nulls: .omitted)
    @Memberwise
    @frozen public struct Error: JSON.Coded, Hashable {
        public var title: String?
        public var detail: String?
        public var type: String?
        public var error: String?
        public var message: String? = nil
        @Named("error_description")
        public var reason: String? = nil
        @Absent([])
        public var errors: [Problem] = []
    }
}

#if Coder
    public import Coder

    extension IETF.RFC.`791`.IPv4.Address: Coder::Coder.Textual {

        public init(coded text: Swift::String) throws(Coder::Coder.Refusal) {
            do throws(IETF.RFC.`791`.IPv4.Address.Error) {
                try self.init(text)
            } catch {
                throw Coder::Coder.Refusal(expected: "IPv4 address", text: text)
            }
        }

        public var coded: Swift::String { description }
    }
#endif

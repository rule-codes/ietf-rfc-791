extension IETF.RFC.`791`.IPv4.Address {
    @frozen public struct Is {
        @usableFromInline
        let address: IETF.RFC.`791`.IPv4.Address

        @usableFromInline
        init(_ address: IETF.RFC.`791`.IPv4.Address) {
            self.address = address
        }
    }
}

extension IETF.RFC.`791`.IPv4.Address.Is: Swift.Equatable {}
extension IETF.RFC.`791`.IPv4.Address.Is: Swift.Hashable {}

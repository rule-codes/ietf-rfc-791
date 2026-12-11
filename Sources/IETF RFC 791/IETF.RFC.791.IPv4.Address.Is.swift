extension IETF.RFC.`791`.IPv4.Address {
    @frozen public struct Is: Sendable {
        @usableFromInline
        let address: IETF.RFC.`791`.IPv4.Address

        @usableFromInline
        init(_ address: IETF.RFC.`791`.IPv4.Address) {
            self.address = address
        }
    }
}

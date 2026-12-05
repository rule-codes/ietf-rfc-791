import IETF_RFC_791
import Testing

extension IETF.RFC.`791`.Version.Test.Unit {

    @Test
    func `accepts nibble values`() {
        #expect(IETF.RFC.`791`.Version(rawValue: 4)?.rawValue == 4)
        #expect(IETF.RFC.`791`.Version(rawValue: 15)?.rawValue == 15)
    }

    @Test
    func `rejects values above 15`() {
        #expect(IETF.RFC.`791`.Version(rawValue: 16) == nil)
        #expect(IETF.RFC.`791`.Version(rawValue: 255) == nil)
    }

    @Test
    func `names the IP versions`() {
        #expect(IETF.RFC.`791`.Version.v4.rawValue == 4)
        #expect(IETF.RFC.`791`.Version.v4.isIPv4)
        #expect(!IETF.RFC.`791`.Version.v4.isIPv6)
        #expect(IETF.RFC.`791`.Version.v6.rawValue == 6)
        #expect(IETF.RFC.`791`.Version.v6.isIPv6)
    }

    @Test
    func `describes itself`() {
        #expect(IETF.RFC.`791`.Version.v4.description == "IPv4")
        #expect(IETF.RFC.`791`.Version.v6.description == "IPv6")
        #expect(IETF.RFC.`791`.Version(rawValue: 5)?.description == "Version(5)")
    }

    @Test
    func `orders versions numerically`() {
        #expect(IETF.RFC.`791`.Version.v4 < IETF.RFC.`791`.Version.v6)
    }
}

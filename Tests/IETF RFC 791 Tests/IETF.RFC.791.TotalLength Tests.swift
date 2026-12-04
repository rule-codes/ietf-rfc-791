import IETF_RFC_791
import Testing

extension IETF.RFC.`791`.TotalLength.Test.Unit {

    @Test
    func `accepts 20 through 65535 bytes`() {
        #expect(IETF.RFC.`791`.TotalLength(rawValue: 20)?.rawValue == 20)
        #expect(IETF.RFC.`791`.TotalLength(rawValue: 576)?.rawValue == 576)
        #expect(IETF.RFC.`791`.TotalLength(rawValue: 1500)?.rawValue == 1500)
        #expect(IETF.RFC.`791`.TotalLength(rawValue: 65535)?.rawValue == 65535)
    }

    @Test
    func `rejects lengths shorter than a minimal header`() {
        (UInt16(0)..<20).forEach { value in
            #expect(IETF.RFC.`791`.TotalLength(rawValue: value) == nil)
        }
    }

    @Test
    func `names the well-known lengths`() {
        #expect(IETF.RFC.`791`.TotalLength.minimum.rawValue == 20)
        #expect(IETF.RFC.`791`.TotalLength.minimum.isMinimum)
        #expect(IETF.RFC.`791`.TotalLength.maximum.rawValue == 65535)
        #expect(IETF.RFC.`791`.TotalLength.minimumReassemblyBuffer.rawValue == 576)
        #expect(IETF.RFC.`791`.TotalLength.ethernetMTU.rawValue == 1500)
    }

    @Test
    func `derives the maximum data length`() {
        #expect(IETF.RFC.`791`.TotalLength(rawValue: 20)?.maximumDataLength == 0)
        #expect(IETF.RFC.`791`.TotalLength(rawValue: 1500)?.maximumDataLength == 1480)
        #expect(IETF.RFC.`791`.TotalLength(rawValue: 65535)?.maximumDataLength == 65515)
    }

    @Test
    func `reports whether it is the minimum`() {
        #expect(IETF.RFC.`791`.TotalLength(rawValue: 21)?.isMinimum == false)
    }

    @Test
    func `describes itself`() {
        #expect(IETF.RFC.`791`.TotalLength(rawValue: 1500)?.description == "1500 bytes")
    }

    @Test
    func `orders lengths numerically`() {
        #expect(IETF.RFC.`791`.TotalLength.minimum < IETF.RFC.`791`.TotalLength.ethernetMTU)
        #expect(IETF.RFC.`791`.TotalLength.ethernetMTU < IETF.RFC.`791`.TotalLength.maximum)
    }
}

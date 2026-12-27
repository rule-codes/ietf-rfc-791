import IETF_RFC_791
import Testing

extension IETF.RFC.`791`.FragmentOffset.Test.Unit {

    @Test
    func `accepts 13-bit values`() {
        #expect(IETF.RFC.`791`.FragmentOffset(rawValue: 0)?.rawValue == 0)
        #expect(IETF.RFC.`791`.FragmentOffset(rawValue: 185)?.rawValue == 185)
        #expect(IETF.RFC.`791`.FragmentOffset(rawValue: 0x1FFF)?.rawValue == 8191)
    }

    @Test
    func `rejects values above 13 bits`() {
        #expect(IETF.RFC.`791`.FragmentOffset(rawValue: 0x2000) == nil)
        #expect(IETF.RFC.`791`.FragmentOffset(rawValue: 0xFFFF) == nil)
    }

    @Test
    func `names the bounds`() {
        #expect(IETF.RFC.`791`.FragmentOffset.zero.rawValue == 0)
        #expect(IETF.RFC.`791`.FragmentOffset.zero.isFirstFragment)
        #expect(IETF.RFC.`791`.FragmentOffset.maximum.rawValue == 8191)
        #expect(IETF.RFC.`791`.FragmentOffset.maximum.byteOffset == 65528)
    }

    @Test
    func `measures the offset in 8-octet units`() {
        #expect(IETF.RFC.`791`.FragmentOffset(rawValue: 1)?.byteOffset == 8)
        #expect(IETF.RFC.`791`.FragmentOffset(rawValue: 185)?.byteOffset == 1480)
    }

    @Test
    func `reports the first fragment`() {
        #expect(IETF.RFC.`791`.FragmentOffset(rawValue: 0)?.isFirstFragment == true)
        #expect(IETF.RFC.`791`.FragmentOffset(rawValue: 1)?.isFirstFragment == false)
    }

    @Test
    func `derives the offset from an aligned byte offset`() {
        #expect(IETF.RFC.`791`.FragmentOffset.fromByteOffset(0)?.rawValue == 0)
        #expect(IETF.RFC.`791`.FragmentOffset.fromByteOffset(8)?.rawValue == 1)
        #expect(IETF.RFC.`791`.FragmentOffset.fromByteOffset(1480)?.rawValue == 185)
        #expect(IETF.RFC.`791`.FragmentOffset.fromByteOffset(65528)?.rawValue == 8191)
    }

    @Test
    func `rejects byte offsets that are unaligned or too large`() {
        #expect(IETF.RFC.`791`.FragmentOffset.fromByteOffset(7) == nil)
        #expect(IETF.RFC.`791`.FragmentOffset.fromByteOffset(65536) == nil)
    }

    @Test
    func `describes itself`() {
        #expect(IETF.RFC.`791`.FragmentOffset.zero.description == "FragmentOffset(0 = 0 bytes)")
        #expect(IETF.RFC.`791`.FragmentOffset(rawValue: 185)?.description == "FragmentOffset(185 = 1480 bytes)")
    }

    @Test
    func `orders offsets numerically`() {
        #expect(IETF.RFC.`791`.FragmentOffset.zero < IETF.RFC.`791`.FragmentOffset.maximum)
        #expect(IETF.RFC.`791`.FragmentOffset(rawValue: 100)! < IETF.RFC.`791`.FragmentOffset(rawValue: 200)!)
    }

    @Test
    func `rejects every byte offset past the last unit`() {
        for offset in UInt(65529)...65552 {
            #expect(IETF.RFC.`791`.FragmentOffset.fromByteOffset(Cardinal(offset)) == nil)
        }
        #expect(IETF.RFC.`791`.FragmentOffset.fromByteOffset(.max) == nil)
    }
}

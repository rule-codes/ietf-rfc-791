import Byte
import IETF_RFC_791
import Testing

extension IETF.RFC.`791`.HeaderChecksum.Test.Unit {

    @Test
    func `accepts every 16-bit value`() {
        #expect(IETF.RFC.`791`.HeaderChecksum(rawValue: 0).rawValue == 0)
        #expect(IETF.RFC.`791`.HeaderChecksum(rawValue: 0xB861).rawValue == 0xB861)
        #expect(IETF.RFC.`791`.HeaderChecksum(rawValue: 0xFFFF).rawValue == 65535)
        #expect(IETF.RFC.`791`.HeaderChecksum.zero.rawValue == 0)
    }

    @Test
    func `computes the one's complement checksum of a header`() {
        let header = bytes(
            0x45,
            0x00,
            0x00,
            0x73,
            0x00,
            0x00,
            0x40,
            0x00,
            0x40,
            0x11,
            0x00,
            0x00,
            0xC0,
            0xA8,
            0x00,
            0x01,
            0xC0,
            0xA8,
            0x00,
            0xC7
        )
        #expect(IETF.RFC.`791`.HeaderChecksum.compute(over: header).rawValue == 0xB861)
    }

    @Test
    func `verifies a header carrying its checksum`() {
        let header = bytes(
            0x45,
            0x00,
            0x00,
            0x73,
            0x00,
            0x00,
            0x40,
            0x00,
            0x40,
            0x11,
            0xB8,
            0x61,
            0xC0,
            0xA8,
            0x00,
            0x01,
            0xC0,
            0xA8,
            0x00,
            0xC7
        )
        #expect(IETF.RFC.`791`.HeaderChecksum.verify(header: header))
    }

    @Test
    func `rejects a header with a zeroed checksum`() {
        let header = bytes(
            0x45,
            0x00,
            0x00,
            0x73,
            0x00,
            0x00,
            0x40,
            0x00,
            0x40,
            0x11,
            0x00,
            0x00,
            0xC0,
            0xA8,
            0x00,
            0x01,
            0xC0,
            0xA8,
            0x00,
            0xC7
        )
        #expect(!IETF.RFC.`791`.HeaderChecksum.verify(header: header))
    }

    @Test
    func `an odd last byte is summed as if a zero followed it`() {
        let odd = [0x12, 0x34, 0x56].map { Byte(bitPattern: $0) }
        let padded = odd + [Byte(bitPattern: 0)]
        #expect(IETF.RFC.`791`.HeaderChecksum.compute(over: odd).rawValue == 0x97CB)
        #expect(IETF.RFC.`791`.HeaderChecksum.compute(over: padded).rawValue == 0x97CB)
        let valid = [0x12, 0x34, 0x97, 0xCB, 0x56].map { Byte(bitPattern: $0) }
        #expect(IETF.RFC.`791`.HeaderChecksum.verify(header: valid))
    }

    @Test
    func `checksums all zeros to all ones`() {
        let header = [Byte](repeating: Byte(bitPattern: 0), count: 20)
        #expect(IETF.RFC.`791`.HeaderChecksum.compute(over: header).rawValue == 0xFFFF)
    }

    @Test
    func `checksums all ones to zero`() {
        var header = [Byte](repeating: Byte(bitPattern: 0xFF), count: 20)
        header[10] = Byte(bitPattern: 0)
        header[11] = Byte(bitPattern: 0)
        #expect(IETF.RFC.`791`.HeaderChecksum.compute(over: header).rawValue == 0)
    }

    @Test
    func `describes itself in hexadecimal`() {
        #expect(IETF.RFC.`791`.HeaderChecksum(rawValue: 0xB861).description == "0xB861")
        #expect(IETF.RFC.`791`.HeaderChecksum(rawValue: 0x0001).description == "0x1")
    }

    @Test
    func `sums a header longer than 65537 words`() {
        for count in [131_074, 131_076, 131_078, 400_000] {
            let ones = [Byte](repeating: Byte(bitPattern: 0xFF), count: count)
            #expect(IETF.RFC.`791`.HeaderChecksum.compute(over: ones).rawValue == 0)
            #expect(IETF.RFC.`791`.HeaderChecksum.verify(header: ones))
        }
    }

    @Test
    func `the checksum is the complement of the word sum modulo 65535`() {
        var state: UInt64 = 791
        var headers = [[0, 0], [0, 1], [1, 0xFFFE], [0xFFFE, 0xFFFF], [0xFFFF, 0xFFFF], [0x8000, 0x8000]] as [[UInt16]]
        for count in [1, 2, 3, 10, 750, 70_000] {
            headers.append(
                (0..<count).map { _ in
                    state = state &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
                    return UInt16(truncatingIfNeeded: state >> 48)
                }
            )
        }
        for words in headers {
            let total = words.reduce(UInt64(0)) { $0 + UInt64($1) }
            let sum = total == 0 ? 0 : UInt16((total - 1) % 0xFFFF + 1)
            let header = words.flatMap { bytes(UInt8($0 >> 8), UInt8($0 & 0xFF)) }
            #expect(IETF.RFC.`791`.HeaderChecksum.compute(over: header).rawValue == ~sum)
            #expect(IETF.RFC.`791`.HeaderChecksum.verify(header: header) == (sum == 0xFFFF))
        }
    }
}

import IETF_RFC_791
import Testing

extension IETF.RFC.`791`.Identification.Test.Unit {

    @Test
    func `accepts every 16-bit value`() {
        #expect(IETF.RFC.`791`.Identification(rawValue: 0).rawValue == 0)
        #expect(IETF.RFC.`791`.Identification(rawValue: 0x1234).rawValue == 0x1234)
        #expect(IETF.RFC.`791`.Identification(rawValue: 0xFFFF).rawValue == 65535)
    }

    @Test
    func `is expressible by an integer literal`() {
        let id: IETF.RFC.`791`.Identification = 0x5678
        #expect(id.rawValue == 0x5678)
    }

    @Test
    func `describes itself in hexadecimal`() {
        #expect(IETF.RFC.`791`.Identification(rawValue: 0x1234).description == "0x1234")
        #expect(IETF.RFC.`791`.Identification(rawValue: 0x0001).description == "0x1")
        #expect(IETF.RFC.`791`.Identification(rawValue: 0xFFFF).description == "0xFFFF")
    }

    @Test
    func `orders identifications numerically`() {
        #expect(IETF.RFC.`791`.Identification(rawValue: 100) < IETF.RFC.`791`.Identification(rawValue: 200))
    }
}

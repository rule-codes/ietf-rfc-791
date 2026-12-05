import IETF_RFC_791
import Testing

extension IETF.RFC.`791`.TTL.Test.Unit {

    @Test
    func `accepts every 8-bit value`() {
        (UInt8(0)...255).forEach { value in
            #expect(IETF.RFC.`791`.TTL(rawValue: value).rawValue == value)
        }
    }

    @Test
    func `names the conventional values`() {
        #expect(IETF.RFC.`791`.TTL.default64.rawValue == 64)
        #expect(IETF.RFC.`791`.TTL.default128.rawValue == 128)
        #expect(IETF.RFC.`791`.TTL.maximum.rawValue == 255)
        #expect(IETF.RFC.`791`.TTL.expired.rawValue == 0)
        #expect(IETF.RFC.`791`.TTL.linkLocal.rawValue == 1)
    }

    @Test
    func `expires at zero`() {
        #expect(IETF.RFC.`791`.TTL.expired.isExpired)
        #expect(!IETF.RFC.`791`.TTL(rawValue: 1).isExpired)
        #expect(!IETF.RFC.`791`.TTL.maximum.isExpired)
    }

    @Test
    func `decrements until it expires`() {
        #expect(IETF.RFC.`791`.TTL(rawValue: 64).decremented?.rawValue == 63)
        #expect(IETF.RFC.`791`.TTL(rawValue: 1).decremented == .expired)
        #expect(IETF.RFC.`791`.TTL.expired.decremented == nil)
    }

    @Test
    func `counts the hops of a decrement chain`() {
        var ttl: IETF.RFC.`791`.TTL? = IETF.RFC.`791`.TTL(rawValue: 5)
        var hops = 0
        while let current = ttl {
            ttl = current.decremented
            hops += 1
        }
        #expect(hops == 6)
    }

    @Test
    func `is expressible by an integer literal`() {
        let ttl: IETF.RFC.`791`.TTL = 64
        #expect(ttl == .default64)
    }

    @Test
    func `describes itself`() {
        #expect(IETF.RFC.`791`.TTL.default64.description == "TTL(64)")
        #expect(IETF.RFC.`791`.TTL.expired.description == "TTL(0)")
    }

    @Test
    func `orders TTLs numerically`() {
        #expect(IETF.RFC.`791`.TTL.expired < IETF.RFC.`791`.TTL.default64)
        #expect(IETF.RFC.`791`.TTL.default64 < IETF.RFC.`791`.TTL.maximum)
    }
}

import IETF_RFC_791
import Testing

extension IETF.RFC.`791`.Precedence.Test.Unit {

    @Test
    func `accepts 0 through 7`() {
        (UInt8(0)...7).forEach { value in
            #expect(IETF.RFC.`791`.Precedence(rawValue: value)?.rawValue == value)
        }
    }

    @Test
    func `rejects values above 7`() {
        #expect(IETF.RFC.`791`.Precedence(rawValue: 8) == nil)
        #expect(IETF.RFC.`791`.Precedence(rawValue: 255) == nil)
    }

    @Test
    func `names the eight levels`() {
        #expect(IETF.RFC.`791`.Precedence.routine.rawValue == 0)
        #expect(IETF.RFC.`791`.Precedence.priority.rawValue == 1)
        #expect(IETF.RFC.`791`.Precedence.immediate.rawValue == 2)
        #expect(IETF.RFC.`791`.Precedence.flash.rawValue == 3)
        #expect(IETF.RFC.`791`.Precedence.flashOverride.rawValue == 4)
        #expect(IETF.RFC.`791`.Precedence.criticEcp.rawValue == 5)
        #expect(IETF.RFC.`791`.Precedence.internetworkControl.rawValue == 6)
        #expect(IETF.RFC.`791`.Precedence.networkControl.rawValue == 7)
    }

    @Test
    func `orders the levels from routine to network control`() {
        #expect(IETF.RFC.`791`.Precedence.routine < .priority)
        #expect(IETF.RFC.`791`.Precedence.priority < .immediate)
        #expect(IETF.RFC.`791`.Precedence.immediate < .flash)
        #expect(IETF.RFC.`791`.Precedence.flash < .flashOverride)
        #expect(IETF.RFC.`791`.Precedence.flashOverride < .criticEcp)
        #expect(IETF.RFC.`791`.Precedence.criticEcp < .internetworkControl)
        #expect(IETF.RFC.`791`.Precedence.internetworkControl < .networkControl)
    }

    @Test
    func `describes each level`() {
        #expect(IETF.RFC.`791`.Precedence.routine.description == "Routine")
        #expect(IETF.RFC.`791`.Precedence.priority.description == "Priority")
        #expect(IETF.RFC.`791`.Precedence.immediate.description == "Immediate")
        #expect(IETF.RFC.`791`.Precedence.flash.description == "Flash")
        #expect(IETF.RFC.`791`.Precedence.flashOverride.description == "Flash Override")
        #expect(IETF.RFC.`791`.Precedence.criticEcp.description == "CRITIC/ECP")
        #expect(IETF.RFC.`791`.Precedence.internetworkControl.description == "Internetwork Control")
        #expect(IETF.RFC.`791`.Precedence.networkControl.description == "Network Control")
    }

    @Test
    func `is equatable and hashable by value`() {
        #expect(IETF.RFC.`791`.Precedence.flash == IETF.RFC.`791`.Precedence(rawValue: 3))
        let set: Set<IETF.RFC.`791`.Precedence> = [.routine, .priority, .routine]
        #expect(set.count == 2)
    }
}

import IETF_RFC_791
import Testing

extension IETF.RFC.`791`.TypeOfService.Test.Unit {

    @Test
    func `accepts a raw value with the reserved bits clear`() {
        #expect(IETF.RFC.`791`.TypeOfService(rawValue: 0b1110_0100)?.rawValue == 0b1110_0100)
    }

    @Test
    func `rejects a raw value with a reserved bit set`() {
        #expect(IETF.RFC.`791`.TypeOfService(rawValue: 0b0000_0001) == nil)
        #expect(IETF.RFC.`791`.TypeOfService(rawValue: 0b0000_0010) == nil)
        #expect(IETF.RFC.`791`.TypeOfService(rawValue: 0b0000_0011) == nil)
    }

    @Test
    func `composes precedence and flags`() {
        let tos = IETF.RFC.`791`.TypeOfService(
            precedence: .immediate,
            delay: .low,
            throughput: .normal,
            reliability: .high
        )
        #expect(tos.precedence == .immediate)
        #expect(tos.lowDelay)
        #expect(!tos.highThroughput)
        #expect(tos.highReliability)
        #expect(tos.rawValue == 0b0101_0100)
    }

    @Test
    func `defaults to routine precedence with no flags`() {
        let tos = IETF.RFC.`791`.TypeOfService()
        #expect(tos == .default)
        #expect(tos.precedence == .routine)
        #expect(!tos.lowDelay)
        #expect(!tos.highThroughput)
        #expect(!tos.highReliability)
    }

    @Test
    func `extracts the precedence from the top three bits`() {
        #expect(IETF.RFC.`791`.TypeOfService(rawValue: 0b1110_0000)?.precedence == .networkControl)
        #expect(IETF.RFC.`791`.TypeOfService(rawValue: 0b0100_0000)?.precedence == .immediate)
    }

    @Test
    func `extracts each flag from its bit`() {
        #expect(IETF.RFC.`791`.TypeOfService(rawValue: 0b0001_0000)?.lowDelay == true)
        #expect(IETF.RFC.`791`.TypeOfService(rawValue: 0b0000_1000)?.highThroughput == true)
        #expect(IETF.RFC.`791`.TypeOfService(rawValue: 0b0000_0100)?.highReliability == true)

        let all = IETF.RFC.`791`.TypeOfService(rawValue: 0b0001_1100)!
        #expect(all.lowDelay && all.highThroughput && all.highReliability)
    }

    @Test
    func `names the single-flag services`() {
        #expect(IETF.RFC.`791`.TypeOfService.minimizeDelay.lowDelay)
        #expect(IETF.RFC.`791`.TypeOfService.maximizeThroughput.highThroughput)
        #expect(IETF.RFC.`791`.TypeOfService.maximizeReliability.highReliability)
    }

    @Test
    func `is equatable and hashable by value`() {
        #expect(
            IETF.RFC.`791`.TypeOfService(precedence: .flash, delay: .low)
                == IETF.RFC.`791`.TypeOfService(precedence: .flash, delay: .low)
        )
        let set: Set<IETF.RFC.`791`.TypeOfService> = [.default, .minimizeDelay, .default]
        #expect(set.count == 2)
    }

    @Test
    func `describes itself`() {
        #expect(
            IETF.RFC.`791`.TypeOfService.default.description
                == "TypeOfService(precedence: Routine, flags: [None])"
        )
        #expect(
            IETF.RFC.`791`.TypeOfService(precedence: .flash, delay: .low, reliability: .high).description
                == "TypeOfService(precedence: Flash, flags: [LowDelay, HighReliability])"
        )
        #expect(IETF.RFC.`791`.TypeOfService.maximizeReliability.description == "TypeOfService(precedence: Routine, flags: [HighReliability])")
    }

    @Test
    func `describes high throughput alone and beside the other flags`() {
        #expect(
            IETF.RFC.`791`.TypeOfService.maximizeThroughput.description
                == "TypeOfService(precedence: Routine, flags: [HighThroughput])"
        )
        #expect(
            IETF.RFC.`791`.TypeOfService(throughput: .high, reliability: .high).description
                == "TypeOfService(precedence: Routine, flags: [HighThroughput, HighReliability])"
        )
        #expect(
            IETF.RFC.`791`.TypeOfService(delay: .low, throughput: .high, reliability: .high).description
                == "TypeOfService(precedence: Routine, flags: [LowDelay, HighThroughput, HighReliability])"
        )
    }
}

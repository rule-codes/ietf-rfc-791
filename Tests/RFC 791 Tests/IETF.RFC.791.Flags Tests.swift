import RFC_791
import Testing

extension `RFC 791 Tests`.`Flags Tests` {

    @Test
    func `accepts a raw value with the reserved bit clear`() {
        let flags = IETF.RFC.`791`.Flags(rawValue: 0b011)
        #expect(flags?.dontFragment == true)
        #expect(flags?.moreFragments == true)
    }

    @Test
    func `rejects a raw value with the reserved bit set`() {
        #expect(IETF.RFC.`791`.Flags(rawValue: 0b100) == nil)
        #expect(IETF.RFC.`791`.Flags(rawValue: 0b111) == nil)
    }

    @Test
    func `composes the two flags`() {
        let df = IETF.RFC.`791`.Flags(dontFragment: true, moreFragments: false)
        #expect(df.dontFragment && !df.moreFragments)

        let mf = IETF.RFC.`791`.Flags(dontFragment: false, moreFragments: true)
        #expect(!mf.dontFragment && mf.moreFragments)

        let both = IETF.RFC.`791`.Flags(dontFragment: true, moreFragments: true)
        #expect(both.dontFragment && both.moreFragments)
    }

    @Test
    func `defaults to no flags`() {
        let flags = IETF.RFC.`791`.Flags()
        #expect(flags == .none)
        #expect(!flags.dontFragment)
        #expect(!flags.moreFragments)
    }

    @Test
    func `names the single-flag values`() {
        #expect(IETF.RFC.`791`.Flags.none.rawValue == 0)
        #expect(IETF.RFC.`791`.Flags.dontFragment.dontFragment)
        #expect(!IETF.RFC.`791`.Flags.dontFragment.moreFragments)
        #expect(IETF.RFC.`791`.Flags.moreFragments.moreFragments)
        #expect(!IETF.RFC.`791`.Flags.moreFragments.dontFragment)
    }

    @Test
    func `is equatable and hashable by value`() {
        #expect(IETF.RFC.`791`.Flags(dontFragment: true) == IETF.RFC.`791`.Flags(dontFragment: true))
        let set: Set<IETF.RFC.`791`.Flags> = [.none, .dontFragment, .none]
        #expect(set.count == 2)
    }

    @Test
    func `describes itself`() {
        #expect(IETF.RFC.`791`.Flags.none.description == "Flags(none)")
        #expect(IETF.RFC.`791`.Flags.dontFragment.description == "Flags(DF)")
        #expect(IETF.RFC.`791`.Flags.moreFragments.description == "Flags(MF)")
        #expect(IETF.RFC.`791`.Flags(dontFragment: true, moreFragments: true).description == "Flags(DF, MF)")
    }
}

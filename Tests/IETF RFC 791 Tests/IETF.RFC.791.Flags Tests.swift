import IETF_RFC_791
import Testing

extension IETF.RFC.`791`.Flags.Test.Unit {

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
        let df = IETF.RFC.`791`.Flags(fragmentation: .forbidden)
        #expect(df.dontFragment && !df.moreFragments)

        let mf = IETF.RFC.`791`.Flags(fragment: .followed)
        #expect(!mf.dontFragment && mf.moreFragments)

        let both = IETF.RFC.`791`.Flags(fragmentation: .forbidden, fragment: .followed)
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
        #expect(IETF.RFC.`791`.Flags(fragmentation: .forbidden) == IETF.RFC.`791`.Flags(fragmentation: .forbidden))
        let set: Set<IETF.RFC.`791`.Flags> = [.none, .dontFragment, .none]
        #expect(set.count == 2)
    }

    @Test
    func `describes itself`() {
        #expect(IETF.RFC.`791`.Flags.none.description == "Flags(none)")
        #expect(IETF.RFC.`791`.Flags.dontFragment.description == "Flags(DF)")
        #expect(IETF.RFC.`791`.Flags.moreFragments.description == "Flags(MF)")
        #expect(IETF.RFC.`791`.Flags(fragmentation: .forbidden, fragment: .followed).description == "Flags(DF, MF)")
    }
}

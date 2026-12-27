import IETF_RFC_791
import Testing

extension IETF.RFC.`791`.IHL.Test.Unit {

    @Test
    func `accepts 5 through 15 words`() {
        for value in (UInt8(5)...15) {
            #expect(IETF.RFC.`791`.IHL(rawValue: value)?.rawValue == value)
        }
    }

    @Test
    func `rejects fewer than 5 words`() {
        for value in (UInt8(0)..<5) {
            #expect(IETF.RFC.`791`.IHL(rawValue: value) == nil)
        }
    }

    @Test
    func `rejects more than 15 words`() {
        for value in (UInt8(16)...255) {
            #expect(IETF.RFC.`791`.IHL(rawValue: value) == nil)
        }
    }

    @Test
    func `bounds the header length`() {
        #expect(IETF.RFC.`791`.IHL.minimum.rawValue == 5)
        #expect(IETF.RFC.`791`.IHL.minimum.byteLength == 20)
        #expect(IETF.RFC.`791`.IHL.maximum.rawValue == 15)
        #expect(IETF.RFC.`791`.IHL.maximum.byteLength == 60)
    }

    @Test
    func `measures the header in bytes`() {
        #expect(IETF.RFC.`791`.IHL(rawValue: 6)?.byteLength == 24)
        #expect(IETF.RFC.`791`.IHL(rawValue: 10)?.byteLength == 40)
    }

    @Test
    func `measures the options in bytes`() {
        #expect(IETF.RFC.`791`.IHL(rawValue: 5)?.optionsLength == 0)
        #expect(IETF.RFC.`791`.IHL(rawValue: 6)?.optionsLength == 4)
        #expect(IETF.RFC.`791`.IHL(rawValue: 15)?.optionsLength == 40)
    }

    @Test
    func `reports whether options are present`() {
        #expect(IETF.RFC.`791`.IHL(rawValue: 5)?.hasOptions == false)
        #expect(IETF.RFC.`791`.IHL(rawValue: 6)?.hasOptions == true)
    }

    @Test
    func `derives the word count from a byte length`() {
        #expect(IETF.RFC.`791`.IHL.fromByteLength(20)?.rawValue == 5)
        #expect(IETF.RFC.`791`.IHL.fromByteLength(24)?.rawValue == 6)
        #expect(IETF.RFC.`791`.IHL.fromByteLength(60)?.rawValue == 15)
    }

    @Test
    func `rejects byte lengths that are out of range or unaligned`() {
        #expect(IETF.RFC.`791`.IHL.fromByteLength(16) == nil)
        #expect(IETF.RFC.`791`.IHL.fromByteLength(64) == nil)
        #expect(IETF.RFC.`791`.IHL.fromByteLength(21) == nil)
    }

    @Test
    func `describes itself`() {
        #expect(IETF.RFC.`791`.IHL(rawValue: 5)?.description == "IHL(5 words, 20 bytes)")
        #expect(IETF.RFC.`791`.IHL(rawValue: 15)?.description == "IHL(15 words, 60 bytes)")
    }

    @Test
    func `orders header lengths numerically`() {
        #expect(IETF.RFC.`791`.IHL.minimum < IETF.RFC.`791`.IHL.maximum)
        #expect(IETF.RFC.`791`.IHL(rawValue: 6)! < IETF.RFC.`791`.IHL(rawValue: 10)!)
    }

    @Test
    func `derives a word count from exactly the aligned lengths of 20 through 60 bytes`() {
        for words in 0...80 {
            for rest in 0..<4 {
                let length = IETF.RFC.`791`.IHL.fromByteLength(Cardinal(UInt(words * 4 + rest)))
                #expect(length?.byteLength == (rest == 0 && (5...15).contains(words) ? words * 4 : nil))
            }
        }
        #expect(IETF.RFC.`791`.IHL.fromByteLength(.max) == nil)
    }
}

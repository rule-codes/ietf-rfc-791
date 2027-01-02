#if Coder
    import Coder
    import IETF_RFC_791
    import Testing

    @Suite struct `IETF.RFC.791.IPv4.Address+Coder.Textual Tests` {

        @Test func `an IPv4 address is coded as its text`() throws {
            #expect(try IETF.RFC.`791`.IPv4.Address(coded: "192.168.1.1").coded == "192.168.1.1")
        }

        @Test func `a text that is no IPv4 address is refused in exact words`() {
            #expect(throws: Coder::Coder.Refusal(expected: "IPv4 address", found: #""8.8.8.256""#)) {
                try IETF.RFC.`791`.IPv4.Address(coded: "8.8.8.256")
            }
        }
    }
#endif

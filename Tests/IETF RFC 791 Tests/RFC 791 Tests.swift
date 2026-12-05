import Byte
import IETF_RFC_791
import Testing

extension IETF.RFC.`791`.IPv4.Address {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension IETF.RFC.`791`.IPv4.Address.Class {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension IETF.RFC.`791`.Version {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension IETF.RFC.`791`.IHL {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension IETF.RFC.`791`.TypeOfService {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension IETF.RFC.`791`.Precedence {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension IETF.RFC.`791`.TotalLength {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension IETF.RFC.`791`.Identification {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension IETF.RFC.`791`.Flags {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension IETF.RFC.`791`.FragmentOffset {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension IETF.RFC.`791`.TTL {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

/// `IETF.RFC.`791`.`Protocol`` cannot hold its suite: the `@Test` macro spells the path
/// `IETF.RFC.`791`.Protocol.Test` without backticks, which does not compile.
@Suite struct `Protocol Tests` {
    @Suite struct Unit {}
}

extension IETF.RFC.`791`.HeaderChecksum {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension IETF.RFC.`791`.IPv4.Address {

    static func octetTuple(_ octet1: UInt8, _ octet2: UInt8, _ octet3: UInt8, _ octet4: UInt8) -> Self {
        IETF.RFC.`791`.IPv4.Address(
            Byte(bitPattern: octet1),
            Byte(bitPattern: octet2),
            Byte(bitPattern: octet3),
            Byte(bitPattern: octet4)
        )
    }
}

func octetTuple(_ octet1: UInt8, _ octet2: UInt8, _ octet3: UInt8, _ octet4: UInt8) -> (Byte, Byte, Byte, Byte) {
    (
        Byte(bitPattern: octet1),
        Byte(bitPattern: octet2),
        Byte(bitPattern: octet3),
        Byte(bitPattern: octet4)
    )
}

func bytes(_ values: UInt8...) -> [Byte] {
    values.map(Byte.init(bitPattern:))
}

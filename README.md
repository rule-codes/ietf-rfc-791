# ietf-rfc-791

An independent implementation of IETF RFC 791. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you need IPv4 addresses or the individual fields of an IPv4 header as checked values, or the header checksum.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-791", branch: "main")`
- `.product(name: "IETF RFC 791", package: "ietf-rfc-791")`
- `.product(name: "IETF RFC 791 Standard Library Integration", package: "ietf-rfc-791")`
- `.product(name: "IETF RFC 791 Foundation Integration", package: "ietf-rfc-791")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 791` (library)
- `IETF RFC 791 Standard Library Integration` (library)
- `IETF RFC 791 Foundation Integration` (library)

## Traits

- `Coder`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_791

- `IETF.RFC.791` (enum)
- `IETF.RFC.791.Flags` (struct)
- `IETF.RFC.791.Flags.Coder` (struct)
- `IETF.RFC.791.Flags.Coder.Failure` (typealias)
- `IETF.RFC.791.Flags.Coder.Output` (typealias)
- `IETF.RFC.791.Flags.Error` (enum)
- `IETF.RFC.791.Flags.Fragment` (enum)
- `IETF.RFC.791.Flags.Fragmentation` (enum)
- `IETF.RFC.791.FragmentOffset` (struct)
- `IETF.RFC.791.FragmentOffset.Coder` (struct)
- `IETF.RFC.791.FragmentOffset.Coder.Failure` (typealias)
- `IETF.RFC.791.FragmentOffset.Coder.Output` (typealias)
- `IETF.RFC.791.FragmentOffset.Error` (enum)
- `IETF.RFC.791.HeaderChecksum` (struct)
- `IETF.RFC.791.HeaderChecksum.Coder` (struct)
- `IETF.RFC.791.HeaderChecksum.Coder.Failure` (typealias)
- `IETF.RFC.791.HeaderChecksum.Coder.Output` (typealias)
- `IETF.RFC.791.HeaderChecksum.Error` (enum)
- `IETF.RFC.791.IHL` (struct)
- `IETF.RFC.791.IHL.Coder` (struct)
- `IETF.RFC.791.IHL.Coder.Failure` (typealias)
- `IETF.RFC.791.IHL.Coder.Output` (typealias)
- `IETF.RFC.791.IHL.Error` (enum)
- `IETF.RFC.791.IPv4` (enum)
- `IETF.RFC.791.IPv4.Address` (struct)
- `IETF.RFC.791.IPv4.Address.Class` (enum)
- `IETF.RFC.791.IPv4.Address.Coder` (struct)
- `IETF.RFC.791.IPv4.Address.Coder.Failure` (typealias)
- `IETF.RFC.791.IPv4.Address.Coder.Output` (typealias)
- `IETF.RFC.791.IPv4.Address.Error` (enum)
- `IETF.RFC.791.IPv4.Address.Is` (struct)
- `IETF.RFC.791.Identification` (struct)
- `IETF.RFC.791.Identification.Coder` (struct)
- `IETF.RFC.791.Identification.Coder.Failure` (typealias)
- `IETF.RFC.791.Identification.Coder.Output` (typealias)
- `IETF.RFC.791.Identification.Error` (enum)
- `IETF.RFC.791.Precedence` (struct)
- `IETF.RFC.791.Precedence.Coder` (struct)
- `IETF.RFC.791.Precedence.Coder.Failure` (typealias)
- `IETF.RFC.791.Precedence.Coder.Output` (typealias)
- `IETF.RFC.791.Precedence.Error` (enum)
- `IETF.RFC.791.Protocol` (struct)
- `IETF.RFC.791.Protocol.Coder` (struct)
- `IETF.RFC.791.Protocol.Coder.Failure` (typealias)
- `IETF.RFC.791.Protocol.Coder.Output` (typealias)
- `IETF.RFC.791.Protocol.Error` (enum)
- `IETF.RFC.791.TTL` (struct)
- `IETF.RFC.791.TTL.Coder` (struct)
- `IETF.RFC.791.TTL.Coder.Failure` (typealias)
- `IETF.RFC.791.TTL.Coder.Output` (typealias)
- `IETF.RFC.791.TTL.Error` (enum)
- `IETF.RFC.791.TotalLength` (struct)
- `IETF.RFC.791.TotalLength.Coder` (struct)
- `IETF.RFC.791.TotalLength.Coder.Failure` (typealias)
- `IETF.RFC.791.TotalLength.Coder.Output` (typealias)
- `IETF.RFC.791.TotalLength.Error` (enum)
- `IETF.RFC.791.TypeOfService` (struct)
- `IETF.RFC.791.TypeOfService.Coder` (struct)
- `IETF.RFC.791.TypeOfService.Coder.Failure` (typealias)
- `IETF.RFC.791.TypeOfService.Coder.Output` (typealias)
- `IETF.RFC.791.TypeOfService.Delay` (enum)
- `IETF.RFC.791.TypeOfService.Error` (enum)
- `IETF.RFC.791.TypeOfService.Reliability` (enum)
- `IETF.RFC.791.TypeOfService.Throughput` (enum)
- `IETF.RFC.791.Version` (struct)
- `IETF.RFC.791.Version.Coder` (struct)
- `IETF.RFC.791.Version.Coder.Failure` (typealias)
- `IETF.RFC.791.Version.Coder.Output` (typealias)
- `IETF.RFC.791.Version.Error` (enum)

## Later documents

- Does not follow RFC 2474: Section 3 of RFC 2474 replaces the type-of-service octet with the DS field; this package keeps the precedence and service bits of RFC 791, and the DS field belongs to its own package.
- Follows RFC 6864: Section 4 of RFC 6864 limits the IPv4 ID field to fragmentation and changes how senders assign it; this package only holds the 16-bit value and assigns none.

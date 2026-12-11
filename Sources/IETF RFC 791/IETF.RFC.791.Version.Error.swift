extension IETF.RFC.`791`.Version {

    @frozen public enum Error: Swift::Error, Sendable, Equatable {

        case empty
    }
}

extension IETF.RFC.`791`.Version.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "Version data cannot be empty"
        }
    }
}

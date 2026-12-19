import Foundation

nonisolated enum ProviderError: Error, Sendable, Equatable {
    case executableNotFound
    case providerNotConfigured
    case authenticationRequired
    case invalidResponse
    case processFailed(Int32)
    case timeout
    case unavailable
    /// The installed tool works but does not report quota.
    case unsupported
}

nonisolated extension ProviderError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .executableNotFound: "Command-line tool not found"
        case .providerNotConfigured: "Not set up yet — see Settings"
        case .authenticationRequired: "Sign-in required"
        case .invalidResponse: "Unexpected response"
        case .processFailed(let code): "Tool exited with code \(code)"
        case .timeout: "Timed out"
        case .unavailable: "Unavailable"
        case .unsupported: "This version does not report usage"
        }
    }
}

//
//  NetworkMonitor.swift
//  MatchMate-iOS
//
//  Created by Nitesh Parihar on 16/05/26.
//

import Foundation
import Network
import Combine

// MARK: - Network Monitor

/// Observes internet connectivity status
/// throughout the application.

final class NetworkMonitor: ObservableObject {
    
    // MARK: - Shared Instance
    
    static let shared = NetworkMonitor()
    
    // MARK: - Published Properties
    
    @Published var isConnected = true
    
    // MARK: - Private Properties
    
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(
        label: "NetworkMonitorQueue"
    )
    
    // MARK: - Initializer
    
    private init() {
        
        monitor.pathUpdateHandler = { [weak self] path in
            
            DispatchQueue.main.async {
                
                self?.isConnected = (
                    path.status == .satisfied
                )
            }
        }
        
        monitor.start(queue: queue)
    }
}

//
//  URLSessionNetworkService.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Foundation

struct URLSessionNetworkService: NetworkService {
    private let session: URLSession
    
    init(session: URLSession) {
        self.session = session
    }
    
    func fetch<T>(from url: URL) async throws -> T where T : Decodable {
        let (data, response) = try await session.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard (200..<300).contains(httpResponse.statusCode) else {
            throw NetworkError.serverError(httpResponse.statusCode)
        }
        
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch is DecodingError {
            throw NetworkError.decodingError
        }
    }
}

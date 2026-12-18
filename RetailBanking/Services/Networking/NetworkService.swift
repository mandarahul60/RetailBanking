//
//  NetworkService.swift
//  RetailBanking
//
//  Created by RAHUL MANDA on 18/12/26.
//

import Foundation

protocol NetworkService {
    func fetch<T: Decodable>(from url: URL) async throws -> T
}

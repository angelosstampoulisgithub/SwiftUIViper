//
//  CounterRouter.swift
//  SwiftUIViper
//
//  Created by Angelos Staboulis on 8/1/26.
//

import Foundation
import SwiftUI

protocol CounterRouterProtocol {
    func navigateToDetails()
}

final class CounterRouter: CounterRouterProtocol, ObservableObject {
    @Published var showDetails = false

    func navigateToDetails() {
        showDetails = true
    }
}

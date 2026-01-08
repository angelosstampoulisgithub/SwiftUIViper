//
//  CounterPresenter.swift
//  SwiftUIViper
//
//  Created by Angelos Staboulis on 8/1/26.
//

import Foundation
import SwiftUI

protocol CounterPresenterProtocol: AnyObject {
    func didUpdateCounter(_ counter: Counter)
}

final class CounterPresenter: ObservableObject, CounterPresenterProtocol {
    @Published var counterText: String = "0"

    private let interactor: CounterInteractorProtocol
    private let router: CounterRouterProtocol

    init(interactor: CounterInteractorProtocol, router: CounterRouterProtocol) {
        self.interactor = interactor
        self.router = router
    }

    func incrementTapped() {
        interactor.increment()
    }

    func didUpdateCounter(_ counter: Counter) {
        counterText = "\(counter.value)"
    }

    func goToDetails() {
        router.navigateToDetails()
    }
}

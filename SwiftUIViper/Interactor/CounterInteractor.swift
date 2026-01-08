//
//  CounterInteractor.swift
//  SwiftUIViper
//
//  Created by Angelos Staboulis on 8/1/26.
//

import Foundation
protocol CounterInteractorProtocol {
    func increment()
}

final class CounterInteractor: CounterInteractorProtocol {
    private var counter = Counter(value: 0)
    weak var presenter: CounterPresenterProtocol?

    func increment() {
        counter.value += 1
        presenter?.didUpdateCounter(counter)
    }
}

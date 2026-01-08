//
//  CounterBuilder.swift
//  SwiftUIViper
//
//  Created by Angelos Staboulis on 8/1/26.
//

import Foundation
import SwiftUI

enum CounterBuilder {
    static func build() -> some View {
        let router = CounterRouter()
        let interactor = CounterInteractor()
        let presenter = CounterPresenter(
            interactor: interactor,
            router: router
        )

        interactor.presenter = presenter

        return ContentView(
            presenter: presenter,
            router: router
        )
    }
}

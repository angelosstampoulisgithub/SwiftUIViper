//
//  ContentView.swift
//  SwiftUIViper
//
//  Created by Angelos Staboulis on 8/1/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var presenter: CounterPresenter
       @ObservedObject var router: CounterRouter

       var body: some View {
           NavigationStack {
               VStack(spacing: 20) {
                   Text(presenter.counterText)
                       .font(.largeTitle)

                   Button("Increment") {
                       presenter.incrementTapped()
                   }

                   Button("Go to Details") {
                       presenter.goToDetails()
                   }
               }
               .navigationDestination(isPresented: $router.showDetails) {
                   Text("Details Screen")
                       .font(.title)
               }
           }
       }
}



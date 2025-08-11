//
//  HomeView.swift
//  Fitness Tracker
//
//  Created by hst on 07/08/2025.
//

import SwiftUI

struct HomeView: View {
    let columns = [GridItem(.flexible())]

    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ActivityCard()
                    // Add more cards like HeartRateCard(), SleepCard() etc.
                }
                .padding()
            }
            .navigationTitle("Dashboard")
            .navigationBarTitleDisplayMode(.inline) // Optional for iOS 14.5
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}

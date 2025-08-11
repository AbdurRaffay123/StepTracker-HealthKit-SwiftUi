//
//  BeActiveTabView.swift
//  Fitness Tracker
//
//  Created by hst on 07/08/2025.
//

import SwiftUI

struct BeActiveTabView: View {
 //   @EnvironmentObject var manager: HealthKitManager
    @State var Selectedtab = "Home"
    
    var body: some View {
        TabView(selection: $Selectedtab){
            HomeView()
                .tag("Home")
                .tabItem { Image(systemName: "house") }
      //          .environmentObject(manager)
            ContentView().tag("Content")
                .tabItem { Image(systemName: "person")
                
            }
        }
    
    }
}

struct BeActiveTabView_Previews: PreviewProvider {
    static var previews: some View {
        BeActiveTabView()
    }
}

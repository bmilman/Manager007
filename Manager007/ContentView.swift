//
//  ContentView.swift
//  Manager007
//
//  Created by bernard milman on 12/30/25.
//

import SwiftUI

struct ContentView: View {
 
    var body: some View {
        HStack {
            LeftView()
                .background(Color.blue)
                .aspectRatio(contentMode: .fit)
            Divider()
            
            RightView()
                .background(Color.red)
                .padding(.horizontal)
                .aspectRatio(contentMode: .fit)
        }
    }
}





#Preview {
    ContentView()
}

//
//  LeftView.swift
//  Manager007
//
//  Created by bernard milman on 12/30/25.
//

import SwiftUI

struct LeftView: View {
   
    @State private var isHighlighted: Bool = false
    
    @State private var emojiLeft: [Emoji] = []
    
    //[ (.init(id: 0, text: "one👨‍👩‍👧‍👦", position: CGPoint(x: 400, y: 400))), (.init(id: 1, text: "👨‍👩‍👧‍👧two", position: CGPoint(x: 300, y: 300))), (.init(id: 2, text: "👨‍👨‍👧‍👦300", position: CGPoint(x: 200, y: 200))), (.init(id: 3, text: "four👨‍👨‍👧‍👧", position: .zero)) ]
    
    var body: some View {
       
        GeometryReader { geometry in
            ZStack {
                Color.yellow
                    .edgesIgnoringSafeArea(.all)

                ForEach(emojiLeft) { emoji in
                    Text(emoji.text)
                        .font(.largeTitle)
                        .position(emoji.position)
                        .draggable(emoji.text)
                }
            }
            .border(Color.black, width: isHighlighted ? 10 : 2)
            //.padding(10)
            
            .dropDestination(for: String.self, action: { items, location in
                // Handle dropped strings here; return true if handled
                if let string = items.first {
                    let emoji: Emoji = .init(id: emojiLeft.count, text: string, position: location)
                    emojiLeft.append(emoji)
                    print ("dropped: \(string), location: \(location)")
                    return true
                } else {
                    return false
                }
                
                

                
            }, isTargeted: { targeted in
                isHighlighted = targeted
            })
            
        }
    }
        
}





#Preview {
    LeftView()
}


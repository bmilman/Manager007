//
//  RightView.swift
//  Manager007
//
//  Created by bernard milman on 12/30/25.
//

import SwiftUI


struct RightView: View {
    
    var emojiRight: [Emoji]  {
        var emojiArray: [Emoji] = []
        var emoji: Emoji
        let stringArray = ["une", "😃", "truis", "😄", "😇", "😈", "👻", "👹", "👺", "👻", "👹", "👺", "👻", "👹", "👺", "👻", "👹", "👺", "👻", "👹", "👺", "👻", "👹", "👺", "👻", "👹", "👺", "👻", "👹", "👺", "👻", "👹", "👺"]
        
        for(index, value) in stringArray.enumerated() {
            emoji = Emoji(id: index, text: value)
            emojiArray.append(emoji)
            }
        return emojiArray
        }
        
    

    
    var body: some View {
        ScrollView (.vertical) {
            ForEach(emojiRight, id: \.id) { emoji in
                Text(emoji.text)
                    .draggable(emoji.text)
            }
        }
        .navigationBarTitle("Right View")
        .font(Font.largeTitle.bold())
    }
}

#Preview {
    RightView()
   
}

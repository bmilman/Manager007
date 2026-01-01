//
//  EmojiModel.swift
//  Manager007
//
//  Created by bernard milman on 12/30/25.
//

import Foundation
import SwiftUI
import UniformTypeIdentifiers

struct Emoji: Identifiable
//, Codable, Transferable
{
    let id:Int     //UUID()
    var text: String
    var position: CGPoint = CGPoint.zero
    
    // Transferable conformance: use Codable to transfer as data
//    static var transferRepresentation: some TransferRepresentation {
//        CodableRepresentation(contentType: .data)
//    }
    
    //var positionX: Int = 0
    // var positionY: Int = 0
    
//    func localPosition(geo: GeometryProxy) -> CGPoint {
//        var c: CGPoint = .zero
//        let minX = geo.frame(in: .local).minX
//        let minY = geo.frame(in: .local).minY
//        
//        let x = position.x //+ minX
//        let y = position.y //+ minY
//        
//        c = CGPoint(x: x, y: y)
//        // Uncomment the following line if you want to debug the computed point
//        //print(c)
//        return c
//    }
    
    
}


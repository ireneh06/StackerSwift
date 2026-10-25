//
//  StackItemView.swift
//  19Oct_UITest
//
//  Created by Irene Hofer on 19.10.26.
//

import SwiftUI

struct StackItemView: View {
    var index: Int = 0
    var number: Int = 0
    
    var body: some View {
        HStack{
            Spacer()
            Image(systemName: "\(index).circle")
            Spacer()
            Text("\(number)")
            Spacer()
        }
    }
}

#Preview {
    StackItemView(index: 3, number: 1234)
}

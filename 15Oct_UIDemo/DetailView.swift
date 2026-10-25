//
//  DetailView.swift
//  19Oct_UITest
//
//  Created by Irene Hofer on 19.10.26.
//

import SwiftUI

struct DetailView: View {
    
    let item: StackEntry
    @Binding var stack: Stack<Int> //binding = speicher/state von wo anders
    @State private var number: Int
    
    init(item: StackEntry, stack: Binding<Stack<Int>>) {
        self.item = item
        self._stack = stack //bei binding state wird code dazugeneriert eig variablen sind mit _
        self._number = State(initialValue: item.value) //int in state
    }
    
 //   let item: String
    var body: some View {
        VStack{
            Text("change the element: \(item.value)")
            TextField("number", value: $number, format: .number).onSubmit {
                stack.setAt(item.index, to: number) //$??
            }
            
        }
        
    }
}

#Preview {
    //DetailView(item: "Detail .. Test")
}

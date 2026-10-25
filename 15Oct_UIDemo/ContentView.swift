//
//  ContentView.swift
//  15Oct_UIDemo
//
//  Created by Irene Hofer on 15.10.26.
//

import SwiftUI

struct StackEntry : Hashable {
    let value: Int
    let index: Int
}

struct ContentView: View {
    
    @State var number: Int = 0
    @State var stack: Stack<Int> = Stack()
    @State var result: Int?
    
    var body: some View {
        VStack {
            Text("Stacker").font(Font.largeTitle)
            Divider()
            
            HStack{
                Button("Push") { //.onclick ->
                    stack.push(number)
                }
                .accessibilityIdentifier("pushButton") //für testfälle
            
                TextField("number", value: $number, format: .number).accessibilityIdentifier("numberTextField")
            }
            HStack{
                Button("Pop"){
                    result = stack.pop()
                }.accessibilityIdentifier("popButton")
                
                if let result {
                    Text(String(result)).accessibilityIdentifier("resultLabel")
                } else {
                    Image(systemName: "exclamationmark.triangle.fill")//aus library
                    //Text("---").accessibilityIdentifier("resultLabel")
                }
                Spacer()
            }
            
            Divider()
            Spacer()
            VStack{
                Text("top")
                // ?? self
                //ForEach(stack.reversed().indices, id: \.self) { entry in
                    //Text("\(entry) -  \(stack[entry])")
                    //eigene view einbinden:
                  //  StackItemView(index: entry, number: stack[entry])
                //}
                //list ist eigenes foreach
                
                NavigationStack { //to navigate
                    List(stack.reversed().indices, id: \.self) { i in
                        HStack {
                            Image(systemName: "\(i).circle")
                            Spacer()
                            Text("\(stack[i])")
                            
                            let itemName = "Item \(i)"
                            let entry = StackEntry(value: stack[i], index: i)
                            
                            
                            NavigationLink(value: entry) { // pfeil //index & wert
                                Text(itemName)
                            }
                        }
                        }.navigationDestination(for: StackEntry.self) { s in
                            DetailView(item: s, stack: $stack)
                            //state weiterreichen mit $
                        
                    }
                }
                
                //Text(stack.description)
                
                Text("bottom")
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
//view show library für sachen die es gibt
//test ui: jedes label dings namen geben mit accessibilityId
// auf iphone - settings appleid,
//xocde open developer tool -device hub
//bei geräte auswählen
//signing capabilitys  team -eigenes team
//iphone -settings -developer- dev mode
//vpn & device mgm settings - freigeben
            

//projekt: slider ui reagiert instant
//settings: usw

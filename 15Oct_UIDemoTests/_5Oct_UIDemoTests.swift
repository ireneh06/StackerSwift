//
//  _5Oct_UIDemoTests.swift
//  15Oct_UIDemoTests
//
//  Created by Irene Hofer on 15.10.26.
//

import Testing
@testable import _5Oct_UIDemo

struct _5Oct_UIDemoTests {

    @Test func pushAndPopIntegers() {
        
        var intStack: Stack<Int> = Stack()
        
        intStack.push(1)
        intStack.push(2)
        intStack.push(3)
        
        #expect(intStack.pop() == 3)
        #expect(intStack.pop() == 2)
        /*
        if let res = intStack.pop() {
            #expect(res == 2)
        }*/
        
        #expect(intStack.pop() == 1)
        
        #expect(intStack.pop() == nil)
    }
    
    @Test func pushAndPopIntegers2(){
        var intStack: Stack<Int> = Stack()
        
        intStack.push(1)
        intStack.push(2)
        
        let string = intStack.description
        #expect(string == "2\n1\n")
    }

}

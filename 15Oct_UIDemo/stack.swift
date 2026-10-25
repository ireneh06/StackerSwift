//
//  stack.swift
//  15Oct_UIDemo
//
//  Created by Irene Hofer on 15.10.26.
//

import Foundation

struct Stack<T> : CustomStringConvertible, RandomAccessCollection{
    private var stack: [T] = []
    
    mutating func push(_ inValue: T) {
        stack.append(inValue)
    }
    mutating func pop() -> T? {
        return stack.popLast()
    }
    
    mutating func setAt(_ index: Int, to value: T) { //to outer param name, value in method
        stack[index] = value
    }
    var description: String{
        var res: String = ""
        for item in self.stack.reversed() {
            res += "\(item)\n"
        }
        return res
    }
    
    var startIndex: Int { stack.startIndex }
    var endIndex: Int { stack.endIndex }
    
    subscript(position: Int) -> T {
        stack[position]
    }
}


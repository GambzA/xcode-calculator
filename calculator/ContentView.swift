//
//  ContentView.swift
//  calculator
//
//  Created by Roi Mark Gamba on 1/4/26.
//

import SwiftUI

struct Stack {
    private var items: [Int] = []
    
    func peek() -> Int {
        guard let topElement = items.first else { fatalError("This stack is empty.") }
        return topElement
    }
    
    mutating func pop() -> Int {
        return items.removeFirst()
    }
  
    mutating func push(_ element: Int) {
        items.insert(element, at: 0)
    }
}

struct ContentView: View {
    @State private var seriesStack = Stack()
    
    var body: some View {
        VStack {
            Label("STUPID ASS CALCULATOR", systemImage: "system.calculator").fontWeight(.bold).font(Font.largeTitle)
            Spacer()
            
            Text(seriesStack.map { String($0) }).font(Font.largeTitle)
            Spacer()
            
            HStack {
                Button("1", action: {
                    getNumberInput(numInput: 1)
                })
                    .padding(15)
                    .background(.gray)
                    .foregroundColor(.white)
                    .font(Font.largeTitle)
                Button("2", action: {
                    getNumberInput(numInput: 2)
                })
                    .padding(15)
                    .background(.gray)
                    .foregroundColor(.white)
                    .font(Font.largeTitle)
                Button("3", action: {
                    getNumberInput(numInput: 3)
                })
                    .padding(15)
                    .background(.gray)
                    .foregroundColor(.white)
                    .font(Font.largeTitle)
            }
            HStack {
                Button("4", action: {
                    getNumberInput(numInput: 4)
                })
                    .padding(15)
                    .background(.gray)
                    .foregroundColor(.white)
                    .font(Font.largeTitle)
                Button("5", action: {
                    getNumberInput(numInput: 5)
                })
                    .padding(15)
                    .background(.gray)
                    .foregroundColor(.white)
                    .font(Font.largeTitle)
                Button("6", action: {
                    getNumberInput(numInput: 6)
                })
                    .padding(15)
                    .background(.gray)
                    .foregroundColor(.white)
                    .font(Font.largeTitle)
            }
            HStack {
                Button("7", action: {
                    getNumberInput(numInput: 7)
                })
                    .padding(15)
                    .background(.gray)
                    .foregroundColor(.white)
                    .font(Font.largeTitle)
                Button("8", action: {
                    getNumberInput(numInput: 8)
                })
                    .padding(15)
                    .background(.gray)
                    .foregroundColor(.white)
                    .font(Font.largeTitle)
                Button("9", action: {
                    getNumberInput(numInput: 9)
                })
                    .padding(15)
                    .background(.gray)
                    .foregroundColor(.white)
                    .font(Font.largeTitle)
            }
            HStack {
                Button("+", action: voidThisShit)
                    .padding(15).background(.gray)
                    .foregroundColor(.white)
                    .font(Font.largeTitle)
                Button("-", action: voidThisShit)
                    .padding(15)
                    .background(.gray)
                    .foregroundColor(.white)
                    .font(Font.largeTitle)
                Button("X", action: voidThisShit)
                    .padding(15)
                    .background(.gray)
                    .foregroundColor(.white)
                    .font(Font.largeTitle)
            }
            Button("CLEAR", action: clearStack)
                .padding(15).background(.gray)
                .foregroundColor(.white)
                .font(Font.largeTitle)
            Spacer()
        }
    }
    
    var voidThisShit: () -> Void = { }
    
    func getNumberInput(numInput: Int) {
        printSeriesToDisplay(numInput: numInput)
    }
    
    func printSeriesToDisplay(numInput: Int) {
        seriesStack.push(numInput)
        print(seriesStack)
    }
    
    func clearStack(){
        // pop from stack
        if seriesStack != nil {
            seriesStack.pop()
            print(seriesStack)
        }
    }
}

#Preview {
    ContentView()
}

I could do a basic concat for it to print the series of inputs.
For example, if I press 1 then:
`1`
Next if I press 5, 1, 4 then:
`1514`

Concat should be able to do this for now, but this is definitely not efficient.
I just realized I could use stacks since it's last in first out... hmmm... need to create stack methods since swift does not have them. 

Got a simple stack implementation here : https://medium.com/devslopes-blog/swift-data-structures-stack-4f301e4fa0dc

```
struct Stack {
    private var items: [String] = []
    
    func peek() -> String {
        guard let topElement = items.first else { fatalError("This stack is empty.") }
        return topElement
    }
    
    mutating func pop() -> String {
        return items.removeFirst()
    }
  
    mutating func push(_ element: String) {
        items.insert(element, at: 0)
    }
}
```

Should be enough for now.

Oh sh!t, just realized the M2 Air can handle this real good (not an ad btw). There's a very very tiny amount of warmth but not so much.

Added new methods for putting input to stack and removing via pop:

```
func printSeriesToDisplay(numInput: Int) {
	seriesStack.push(numInput)
	print(seriesStack)
}

func clearStack(){
	// pop from stack
	seriesStack.pop()
	print(seriesStack)
}
```


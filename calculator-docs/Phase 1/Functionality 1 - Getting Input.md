I want a way to store the inputs from the number clicks first. 

Created function to handle input

```
func getNumberInput(numInput: Int) 
```

error???
`Button("1", action: getNumberInput(numInput: 1))` <- Cannot convert value of type '()' to expected argument type '@MainActor () -> Void'

I see, function call needs to be enclosed in curlies since parameters needed:
```
Button("1", action: {

	getNumberInput(numInput: 1)

})
```

Able to get Inputs now and print them to console:
![[Pasted image 20260104205120.png]]
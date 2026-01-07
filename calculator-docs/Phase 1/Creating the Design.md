1. Mainly used SwiftUI's VStack container for the App Title > Number Fields > Number Buttons vertical flow. 
2. Used 4 HStack for the number and operation buttons. Need to improve this in the future.
3. Can't figure a way to shorten the code first so I have to duplicate each button for the meantime.

```
HStack {

	Button("4", action: voidThisShit)

		.padding(15)

		.background(.gray)

		.foregroundColor(.white)

		.font(Font.largeTitle)

	Button("5", action: voidThisShit)

		.padding(15)

		.background(.gray)

		.foregroundColor(.white)

		.font(Font.largeTitle)

	Button("6", action: voidThisShit)

		.padding(15)

		.background(.gray)

		.foregroundColor(.white)

		.font(Font.largeTitle)

}
```
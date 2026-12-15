## In order to maintain 48x48 touch target
``` dart
ThemeData(
  materialTapTargetSize: MaterialTapTargetSize.padded,
)
```

## Idea for card show details
- When show details is pressed let's have an animation play to change out the dots for the actual card numbers
- A fade-in animation for the CVV to appear on the right-side of the card number with the lab
- Labels appear above each detail using a slide-in animation, e.g. 'Card number', 'Cardholder name', 'Expiry date', they should have caption 2 font style

## Ideas for Flow B
- Make sure to show cancel dialog when a user tries to cancel the verification process

## Guidelines used for adding to Wallet
### Add to Apple Wallet
- Using the official badge from Apple
- In dark mode make sure to apply the border stroke as instructed by the guidelines

## When running the project
- Add to a step to run this
``` dart
dart run build_runner build
```

## Commenting and coding conventions
- I follow pragmatic coding, therefore I try to make sure variables and files are named appropriately so as to reduce comments of explanation
- I rely a lot on code generation, (e.g. json_serializable) to reduce boilerplate code, therefore I try to make sure the code generation is setup properly and working as expected

### Triggering debug mode
- Mention they have to press the debug button in the top-right corner of the screen

### How to handle showing card sensitive card info
- In settingsdao we can have a 
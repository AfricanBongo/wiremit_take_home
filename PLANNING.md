# Planning Doc
The purpose of this document is for me to unconventionally plan out all the tasks that I intend to do as well as document my initial understanding of the requirements.

## Take-Home Requirements
- [] README.md file 
- [] AI_USAGE.md file and note all instances of AI usage in there
- [] DECISIONS.md file with dated entries of each decision, dead end or change of 
mind (keep to one or two lines for each decision)
- [] Atomic commit history
- [] Packages are allowed for low-level primitives only: camera, image and file picking, permissions, local_auth,
secure storage, cryptography, and your choice of state management (Bloc, Riverpod or Provider)
- [] No prebuilt UI kits or component libraries, and no identity verification or liveness SDKs. Build your components
yourself.
- [] Fonts must be bundled with the app. Don't fetch fonts at runtime (for example with the google_fonts package in
its default mode).


## Readme
- [] Link to DECISIONS.md and AI_USAGE.md (You can have them as stylized header)
- [] How to run app from fresh clone
- [] How to run the tests
- [] App Architecture & Patterns
- [] Privacy note
- [] Performance note
- [] Project Management
    - [] List of features completed
    - [] List of features/tasks not completed
- [] Dependency Management
    - [] Entry -> Function, Reason for Selection, and Impact on Removal.
- [] Dashboard
    - [] Add a short note on startup time and one thing you observed and improved using Flutter
DevTools (a screenshot helps).
- [] Add to Wallet:
    - [] Follow each platform's button and wording guidelines, and say in your README which guidelines you used.
- [] Identity Verification
    - [] How were images encrypted and securely stored in storage and deletion process
- [] UX Rationale:
    - [] The UX principles you applied and where, for example Fitts's law, Hick's law, Jakob's law, Gestalt principles, progressive disclosure, Nielsen's heuristics, Apple's Human Interface Guidelines or Material Design
    - [] How you designed for trust in the wallet and identity flows.
    - [] Your palette: why you chose it, and how you checked contrast in light and dark.
    - [] Two or three apps you aspire to match for friendliness and performance, and what specifically you admire in each.
    - [] One deliberate deviation from the wireframes, and why you made it.
    - [] Where you traded form against function, and how you decided.

## Flow A
1. Dashboard, Card details, Add to Apple Wallet or Google Wallet, Confirm, Card added*. The
dashboard then shows the card as in the wallet.

### 1. Dashboard
#### Tasks
- [] Create tests and make sure they initially fail
- [] Generate sample data:
    - [] Sample customer -> Rudo Moyo, balance USD 1,240.50, card Wiremit Visa ending 4417, expiry 08/29
    - [] Activity List -> 1000 Seeded Activity Items
        - Activity Item -> Date, Type of Transaction, Amount, Transaction Status, Sender/Receiver (to/from), Reference (Optional)
- [] Business Logic Setup
- [] Load the dashboard from mock repository, mapping the JSON (DTOs) to domain models. Show loading
skeletons, an error state with retry, and pull to refresh.
- [] Let the customer hide the balance, and save the choice.
- [] Show the identity status (not started, in review, verified) and the card's wallet status (e.g. "In Apple Wallet") on the dashboard, updated by flows A and B.
- [] Add a debug switch for dashboard loading that makes it fail, so show the loading and error states.
- [] Screen completed
- [] Accessibility
    - [] Text scaling works up to 200% without clipped or overlapping text
    - [] Add semantic labels for screen readers.
- [] Tests pass successsfully

#### Ideas
- I would move the verify identity alert into the bank card's container under the card details


### 2. Card Details
#### Tasks
- [] Create tests and make sure they initially fail
- [] Verify identity alert
- [] Screen completed
- [] Accessibility
    - [] Text scaling works up to 200% without clipped or overlapping text
    - [] Add semantic labels for screen readers.
- [] Tests pass successsfully

#### Ideas
- Put the verify identity notification (if not yet verified) under the bank card so that it is also visible there 

### 3. Wallet
### Tasks
- [] Create tests and make sure they initially fail
- [] Mock the Apple Pay and Google Pay provisioning. Don't integrate PassKit or Google Pay. Any 6-digit
code is accepted, except 000000, which fails.
- [] Show the card safely: the number is masked, and "Show details" asks for biometrics (or the device passcode)
and hides the details again after 30 seconds.
- [] Show the platform's own option: Add to Apple Wallet on iOS and Add to Google Wallet on Android.
- [] Show card summary
- [] Show adding to wallet progress indicator
- [] Generate and show the card terms for digital wallets
- [] Card added to wallet dialog
- [] Failure state for wrong code (3 times)
- [] Failure state for card not eligible
- [] Hide the card details if the app is paused, loses focus or is in the background
- [] Accessibility
    - [] Text scaling works up to 200% without clipped or overlapping text
    - [] Add semantic labels for screen readers.
- [] Tests pass successsfully

#### Ideas
- The card added screen can just be a dialog with a success message

## Flow B
- [] When camera unavailable show placeholder as fallback so the flows can be completed.
- [] Encrypt captured images before writing them to storage (for example AES-GCM with the key in secure
storage), and delete them once submitted or abandoned. 

### 1. Verify Identity Document
#### Tasks
- [] Camera permission before starting verification process, with a short explanation first. Handle "denied"
- [] Show denied permission and ask again for permission
- [] Show permanently denied and offer to open the system settings.
- [] Select document type, then capture it with the camera inside a framing guide
- [] Upload a file (JPG, PNG or PDF, up to 5 MB).
- [] Show capture tips and let the customer retake.
- [] Accessibility
    - [] Text scaling works up to 200% without clipped or overlapping text
    - [] Add semantic labels for screen readers.
- [] Tests pass successsfully

Design

### 2. Liveness Check
#### Tasks
- [] A face oval over the front camera preview, with guided checks (for example look straight,
blink, turn left, turn right, smile) in a random order with progress for each check, a timeout.
- [] Liveness failed with clear advice, and retry.
- [] Debug switch for liveness failure
- [] Accessibility:
    - [] Announce each prompt to screen readers
    - [] Use haptics for success, reduced haptics when reduce motion is switched on.
    - [] Text scaling works up to 200% without clipped or overlapping text
    - [] Add semantic labels for screen readers.
- [] Tests pass successsfully

### 3. Review and Submit
#### Tasks
- [] Accessibility
    - [] Text scaling works up to 200% without clipped or overlapping text
    - [] Add semantic labels for screen readers.
- [] Tests pass successsfully

### Liveness Check
- Mock the face checks. No face detection or machine learning is needed; simulate each check passing
after the customer holds the pose, and add a debug option to make a check fail.


## Design
### Tasks
- [x] Create type scale
- [x] Create palette
- [x] Create remaining design tokens
- [] Build a small component library in its own Dart package inside your repository (for example
packages/wm_ui): buttons, wallet button, amount display, status chip, card tile, list row, segmented control,
code input, camera frame and step indicator. All of them must read from your tokens.
- [] Add an in-app component gallery screen that shows every component in each of its states, in light and dark.

### Components
- Put shared logic in one place, for example formatters, validators and the mock repositories, and keep screens
free of business logic.


### Accessibility
- Support text scaling up to 200% without clipped or overlapping text
- Reponsive layouts that work on small phones (360px width) & large phones
- Semantic labels for screen readers

### Design Language
#### Colors
Should have both light and dark variants:
- primary, onPrimary
- primaryPressed, onPrimaryPressed
- background, onBackground
- surface, onSurface
- text primary, 
- text secondary, 
- border,
- success, onSuccess
- warning, onWarning
- error, onError

#### Typography
- Font Family: Poppins
- Font Weights: Regular(400), Medium(500), SemiBold(600)
- See Take-Home Brief for typography scale

#### Iconography
- Outlined
- 24px
- 1.5px stroke

#### Radius
- Inputs -> 8px
- Cards -> 12px
- Buttons & Chips -> 999px

#### Spacing
- 4pt grid system
- Screen Padding -> 20px (Use SafeArea)

#### Animation
- 200ms
- Ease-out
- Respect reduce motion

#### Components
- Touch target sizing -> 48x48 minimum
- Buttons -> Pill-radius, 52 min-height, 48 min-width
    - Primary: Filled
    - Secondary: Outlined
    - Tertiary: Transparent Text Button
    - Wallet: Follow Google & Apple guidelines
- Inputs -> Label above field, error below
- Status chips -> Use icons (because of conflict of some status colors with states)
    - Pending -> Warning (Yellow)
    - Paid/Active -> Success (Green)
    - Failed -> Error (Red)
    - Cancelled -> Text Se



## Git and CI/CD
- Commits should be atomic
- Use config.yaml for automated Codemagic builds

Flows
Dashboard
Requirement:load the customer, balance, card and activity from a JSON file bundled in the app, through a
repository interface with a simulated delay.
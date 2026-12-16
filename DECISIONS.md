# Decisions log

### 11/12/26 2.15PM

- Planning out the requirements and tasks for the take-home brief to better understand what needs to
  be done

### 12/12/26 10.35AM

- Decided to first design the UI in Figma to accelerate development and not make choices on the fly
- Created an extensive palette to cover different component states as well as cover deeper
  information hierarchy
- I extended the typography scale to also accommodate deeper information hierarchy

### 12/12/26 1.03PM

- Intentionally leave out success state from activity list tile so that only non-success states are
  presented, it reduces cognitive overload and makes for a clearer UI.

### 12/12/26 6.27PM

- Automated the completion of Flow B screens in Figma using the screens I designed myself as well as
  the design system I setup as context and guardrails.
- Did this as it is faster since the wireframes where already designed and I myself setup initial
  designs that AI can easily pick up on.

### 13/12/26 11:37AM

- Move the all dimension tokens into one file, since they are not so many no need for separate for
  tokens related to dimensions, e.g. border radii, spacing

### 13/12/26 1:38PM

- Build the components as I build the screens, that way I can see they actually look in the screens
  they are being used for,
  and I can maximise and getting more done instead of focusing on building every possible component
  at one go.

### 13/12/26 3:15PM

- Mock activity uses round cashout-friendly amounts,
  a Pareto recipient distribution (~5 core family at ~50% of transactions, ~15 extended at ~30%, ~80
  occasional at ~20%),
  and only one pending transaction (the most recent) since older ones would have settled.
  The 50 cents in the $1,240.50 balance comes from a single $150.50 deposit, realistic from FX
  conversion or platform fees.

### 13/12/26 10:12PM

- Use SharedPreferences to persistence for variables like 'balance hidden', and 'is card in wallet',
  I chose this because it's a very simple setup and does not complicate things.

### 13/12/26 10:45PM

- Use a stream for the settings, i.e. balance hidden, card in wallet, so that the latest updates
  can be subscribed to without having to do another call. No need to do this for the user and
  activity
  since that data never changes.

### 13/12/26 11:59PM

- Decided to use Equatable mixin for all the models that touch blocs, this makes it easier for
  new values to be compared to old ones and for Blocs to watch for new changes and send out new
  states,
  even if they are the same state.

### 14/12/26 10:28AM

- When building the screens I will commit the UI first before committing the screen/flow.
  So most times my larger common_ui additions will shortly be trailed by screen/flow commits.

### 14/12/26 10:30PM

- Using AI to generate skeleton loading animation as skeletonizer import would be against the
  dependency rule. However, using AI allows me to create a safe implementation
  simpler to that of skeletonizer whilst also making sure I disclose I used AI for this.

### 15/12/26 2:01PM

- Use cubit for show card details feature since there is not a lot of overhead,
  BLoC usage would lead to unnecessary boilerplate code.

### 15/12/26 10:40PM

- Prefer using cubits for business logic used in one screen only, less boilerplate code to deal with
  in the end.

### 15/12/26 11:02PM

- Use dialogs for simulating adding card to wallet (s), this is simpler that simulating the full
  AppleKit
  or Google's similar, made this so that I can complete as much of the application as possible.

### 15/12/26 11:31PM

- Add new softer error colors so that there is visual consistency in terms of the tones with warning
  and success colors.

### 15/12/26 11:40PM

- Automate the creation of some components to follow the design system I created to speed up
  development
  and finish the flows.

### 16/12/26 00:25AM

- Golden test for CommonAmountDisplay caught two overflow bugs at 360px width (the minimum
  phone width from the brief). Fixed by wrapping buttons and label text in Flexible.

### 16/12/26 00:49AM

- Removed golden test images from being pushed to git as there was a 0.62% pixel diff which
  indicates font rendering errors due to OS difference, i.e. Mac (my machine) vs Linux (workflow
  machine), opting to have the images generated in the CI to solve this.

### 16/12/26 01:40AM

- Using Cubits for business logic for each screen in Flow B because if I choose an overarching Bloc
I will end up having a nightmare with managing all the states, and a Bloc for each screen would end
up being overkill.
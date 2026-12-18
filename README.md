# RetailBanking

A SwiftUI retail banking demo for iOS 18.6 and later, built with Xcode 27.3 using Apple frameworks only.

## Assignment coverage

| Required task | Implementation |
| --- | --- |
| 1. Launch | The [launch storyboard](RetailBanking/LaunchScreen.storyboard) displays the RetailBanking brand. The app opens Login without an artificial delay. |
| 2. Login | [LoginView](RetailBanking/Views/LoginView.swift) masks the password and displays validation errors for missing or invalid credentials. Successful mock authentication opens the tab bar. Passwords are never persisted. |
| 3. Home and account summary | [HomeView](RetailBanking/Views/HomeView.swift) greets the customer by name and displays their username and email. It handles loading and request failures. Three local accounts show the account type, masked number and GBP balance. |
| 4. Bottom navigation | [MainTabView](RetailBanking/Views/MainTabView.swift) displays Home, Payments, Cards and Profile after login. The native tab bar indicates the selection. Payments and Cards are placeholders. Profile shows the same customer as Home. |

**Bonus features implemented** include an in-memory login session, logout that clears the session and returns to Login, and retry on failed customer requests in Home and Profile.

## Architecture and key decisions

### UI, state and navigation

- **SwiftUI over UIKit.** The login form and account list map directly to SwiftUI controls. Declaring loading, error and success states in the view keeps screen changes small and avoids manually synchronising UIKit controls with the model.
- **Observation.** SwiftUI tracks the properties each view reads from an `@Observable` model. `MainTabView` owns one [CustomerViewModel](RetailBanking/ViewModels/CustomerViewModel.swift) in `@State`. Home and Profile access it through `@Environment`, so switching tabs reuses the loaded customer.
- **Navigation.** [ContentView](RetailBanking/ContentView.swift) switches between Login and the authenticated `TabView` as the session changes. This keeps Login out of the back stack. Home and Profile each have a `NavigationStack` for navigation within the tab.

### Architecture and dependencies

**MVVM** separates validation and presentation state from SwiftUI views. Services handle authentication and networking, while the repository selects the customer. With one customer lookup and local account data, a separate Clean Architecture use-case layer would mostly forward calls. More complex business rules could justify that layer later.

**Protocol-based initializer injection** makes dependencies explicit. `LoginViewModel` receives an `AuthenticationService`, `CustomerViewModel` receives a `UserRepository`, and `DefaultUserRepository` receives a `NetworkService`. Tests can supply a [mock repository](RetailBankingTests/Mocks/MockUserRepository.swift) to reproduce success and failure offline.

### Networking and concurrency

- **URLSession over Alamofire.** The app needs one GET request. [URLSessionNetworkService](RetailBanking/Services/Networking/URLSessionNetworkService.swift) checks the HTTP status and decodes JSON using Apple frameworks. Keeping third-party code out of the networking layer limits the dependencies that need privacy and security review in a banking context.
- **Swift concurrency.** A customer lookup returns one result or throws an error, so `async/await` expresses the flow directly without a Combine subscription. SwiftUI’s `.task` starts the initial fetch and retry buttons use `Task` to call the same async method.
- **Data sources.** [DefaultUserRepository](RetailBanking/Repositories/DefaultUserRepository.swift) selects the first user from [JSONPlaceholder’s GET /users endpoint](https://jsonplaceholder.typicode.com/users). The endpoint supplies no banking data, so [Account](RetailBanking/Models/Account.swift) defines local samples with `Decimal` balances formatted as GBP in Home.

## Unit test coverage

Swift Testing supports async test functions directly, so the customer tests can await the fetch and check the resulting state with `#expect`. All four tests run without live network calls.

| Suite | Cases |
| --- | --- |
| [LoginViewModelTests](RetailBankingTests/LoginViewModelTests.swift) | Valid credentials succeed without an error. Invalid credentials fail with the expected message. |
| [CustomerViewModelTests](RetailBankingTests/CustomerViewModelTests.swift) | A successful response populates all customer fields. A failed request leaves the customer unset and exposes the error. Both cases verify that loading ends. |

## Assumptions and limitations

The mock credentials (`testuser` / `Password123`) are independent of the API customer. The session ends on logout or app termination. Balances are static and the app does not process transactions.

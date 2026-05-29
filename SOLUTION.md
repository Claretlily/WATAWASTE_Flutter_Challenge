# Solution - Nan Su Yee Yee Htike

## Time spent
~2 hours

## Tasks completed
- A1: Added controller-driven search by title/store name and category filtering that compose together.
- A2: Built the offer details screen with a GetX binding/controller, offer lookup by route id, quantity stepper, details fields, add-to-bag action, snackbar feedback, and cart badge updates through `CartService`.
- A3: Added pull-to-refresh on the Home offer list with `RefreshIndicator`.
- A4: Added a localized empty state using `empty_offers`.tr when no offers match.
- S1: Added a focused `CartService.cartTotal` regression test.

## Bugs fixed
- B1: `OfferModel.fromJson` read `co2_saved_kg`, but the mock API sends `co2_kg`; the model now reads the correct key.
- B2: Favorites were persisted but the Home list never updated its reactive item; `toggleFavorite` now updates the matching offer in the observable list and shows feedback.
- B3: `CartService.cartTotal` multiplied original prices; it now sums each cart item's discounted `lineTotal`.

## AI tools used
Used Codex to inspect the Flutter/GetX structure, implement the challenge tasks, and verify the changes with formatting, tests, and analysis. I checked controller/repo/service data flow manually and added a regression test for the cart total bug.

## If I had more time
I would add widget tests for Home filtering and the offer details add-to-bag flow, plus a favorites-only filter from the optional stretch list.

# PemrogramanMobile-P6-Starter: KasirKita

Starter project for **Praktikum 6: Interaksi QR Code**. KasirKita is a simple point-of-sale app: scan a product's QR code, look the product up in a database, add it to the cart, and compute the total automatically.

The code for steps 1–7 of the module is **already written** in this repo. Your job is to complete the **Praktikum 6 tasks**. Every part you need to change is marked with a `// TODO(...)` comment in the code.

| Technology | Package | Purpose |
|---|---|---|
| Camera scanner | `mobile_scanner` ^7.4.2 | Reads QR codes / barcodes with the camera |
| QR generator | `qr_flutter` ^4.1.0 | Draws QR images in the catalog |
| Currency | `intl` ^0.20.3 | Rupiah formatting (`Rp 12.000`) |

---

## 1. Setup

| Requirement | Notes |
|---|---|
| Flutter SDK | Latest stable release; check with `flutter doctor` |
| Editor | VS Code (Flutter + Dart extensions) or Android Studio |
| Test device | **An Android phone with USB debugging**. Scanning needs a real camera |
| Second device | A friend's phone, a laptop, or a printout, to display the catalog QR codes |
| Git + GitHub account | For submitting your work |

## 2. Getting Started

```bash
# 1. Clone this starter
git clone https://github.com/MuhammadIbnuA/PemrogramanMobile-P6-Starter.git
cd PemrogramanMobile-P6-Starter

# 2. Fetch the packages
flutter pub get

# 3. Run it on your Android phone
flutter run
```

To submit, create a new **public** repository on your own GitHub account and point the remote at it:

```bash
git remote set-url origin https://github.com/<your-username>/<repo-name>.git
git push -u origin main
```

## 3. Project Structure

This starter only includes the **Android** and **Web** platforms. If you need iOS, run `flutter create --platforms=ios .` and then add `NSCameraUsageDescription` to `ios/Runner/Info.plist`.

```
android/app/src/main/AndroidManifest.xml   # Step 2: CAMERA permission (already added)
lib/
|- main.dart                    # Step 7: main menu (Cashier / Catalog)
|- models/
|  `- product_model.dart        # Step 3: Product + dummy database storeProducts
`- pages/
   |- catalog_page.dart         # Step 4: QR code for each product (the source to scan)
   |- scanner_page.dart         # Step 5: camera scanner (MobileScanner)
   `- pos_page.dart             # Step 6: cashier screen: cart & total
test/
`- widget_test.dart             # tests for the catalog & empty cashier screen
```

## 4. App Flow

1. **Masuk ke Mesin Kasir** (Enter the Cashier) → **Scan Produk** opens `ScannerPage`.
2. The camera reads a QR code and `ScannerPage` closes, returning the code (`Navigator.pop(context, value)`).
3. `_processCode` looks the code up in `storeProducts` using `firstOrNull`.
   - Found: the product goes into the cart and the total updates.
   - Not found: a **"Produk Tidak Dikenal"** (Unknown Product) dialog appears.

## 5. Praktikum 6 Tasks

Find every task with your editor's search (`Ctrl+Shift+F`) using the keyword **`TODO(Tugas`**.

### Task 1: Quantity (Qty) (required)

At the moment, scanning the same product twice shows up as **two rows**. Change the cart logic so that:
- if the product is already in the cart, no new row is added; its **quantity** goes up instead;
- each row reads like `2x Roti Coklat ... Rp 24.000`.

| File | What to do |
|---|---|
| `lib/models/product_model.dart` | Create a `CartItem` class (`Product product`, `int quantity`, `subtotal` getter) |
| `lib/pages/pos_page.dart` | `List<CartItem> cart`, `totalTransaction` from subtotals, `_processCode` adds quantity, list row display |

**Done when:** scanning the same QR twice shows **one row** `2x ...` and the total is correct.

### Task 2: Pay button (required)

Add a large **"Bayar Sekarang"** (Pay Now) button at the bottom of the cashier screen. Hint: use `Scaffold`'s `bottomNavigationBar` property so the SnackBar and the Scan button appear above the button instead of covering it.
- When pressed, show the confirmation dialog: **"Total belanja Rp XXX. Proses pembayaran?"** (Total is Rp XXX. Process payment?)
- If **"Ya"** (Yes): empty the cart and show a SnackBar **"Transaksi Berhasil!"** (Transaction Successful!).
- The button is **disabled** while the cart is empty.

**Done when:** the button is disabled for an empty cart, and after payment the cart is empty and the total is `Rp 0`.

### Task 3: Delete individual items (required)

Add **swipe to delete** to the cart list using the `Dismissible` widget.

Hint: `Dismissible(key: ValueKey(item.product.code), onDismissed: (_) => setState(() => cart.removeAt(index)), child: ListTile(...))`.

**Done when:** swiping a row removes it and the total decreases.

### Bonus

- Manage the cart with **Provider** as in Praktikum 4.
- Add a **flashlight** button to the scanner page (`_controller.toggleTorch()`).

### Checklist

- [ ] Task 1: `CartItem` + quantity added, row shows `2x ...` and the subtotal
- [ ] Task 2: "Bayar Sekarang" button + confirmation dialog + "Transaksi Berhasil!"
- [ ] Task 3: swipe to delete with `Dismissible`
- [ ] Bonus (optional)
- [ ] `flutter analyze` with no errors
- [ ] `flutter test` passes

## 6. Running and Testing

1. Run `flutter run` on your Android phone.
2. On the second device, open the **Lihat Katalog** (View Catalog) page, or show a screenshot of it.
3. On your phone, open **Masuk ke Mesin Kasir → Scan Produk**, allow camera access, and point it at one of the QR codes.
4. The product goes into the cart and the total increases.
5. Try scanning a QR code that isn't a product (for example one from the internet): the **"Produk Tidak Dikenal"** dialog appears.

> **Using the emulator?** The Android emulator's camera shows a 3D "virtual scene", not a real camera. To test scanning on the emulator, open **Extended controls (⋯) → Camera → Virtual scene images**, put a QR screenshot from the catalog on the **Wall**, then walk the camera toward the wall (hold **Alt** + the W/A/S/D keys + the mouse).

Check code quality:

```bash
flutter analyze
flutter test
```

## 7. Common Problems

| Symptom | Cause | Fix |
|---|---|---|
| Scanner screen is black | Camera permission denied, or running on an emulator | Allow camera access in the app settings and use a real phone |
| QR is hard to read | Screen too bright/dim, or the QR is too small | Make the QR bigger (`size`) and adjust the screen brightness |
| `intl` version error | Version written by hand and conflicting with Flutter | Remove the `intl` version from `pubspec.yaml`, then run `flutter pub add intl` |
| Build fails with `Could not close incremental caches` | Project is on a different drive from the pub cache (Windows) | Already handled in `android/gradle.properties` (`kotlin.incremental=false`); run `flutter clean` and then `flutter run` |

## 8. Praktikum 6 Report

1. Title and objectives.
2. How the flow works: from the camera reading a QR code to the product landing in the cart.
3. Explanation of the main code: `ScannerPage`, the product lookup, and the total calculation (including `CartItem` from Task 1).
4. Screenshots: the QR catalog page, the scanning process, the cart with Qty, the payment dialog, and the delete feature. Include a **short demo video**.
5. GitHub repository link (**public**).
6. Conclusion.

Submit the report through e-learning.

# 💰 Crypto Tracker - iOS App

Zamonaviy **SwiftUI** va **MVVM** arxitekturasi yordamida yaratilgan, foydalanuvchining kriptovalyuta portfelini kuzatishga mo'ljallangan iOS ilovasi. Loyiha qorong'u rejim (Dark Mode) va eng so'nggi dizayn trendlari (Glassmorphism) asosida ishlab chiqilgan.

## 📱 Loyiha haqida

Ushbu ilova foydalanuvchilarga o'zlarining umumiy balansini va kriptovalyuta aktivlarini (Bitcoin, Ethereum, Solana, Toncoin va boshqalar) kuzatib borish imkonini beradi. Har bir tanga uchun joriy narx va o'zgarish foizlari ko'rsatiladi. 

### ✨ Asosiy imkoniyatlar (Features)
- **Zamonaviy UI:** Apple'ning eng so'nggi qorong'u rejim (Dark Mode) uslubi.
- **Glassmorphism effekti:** Kriptovalyuta kartalarida yarim shaffof (`.ultraThinMaterial`) fonlar qo'llanilgan.
- **MVVM Arxitekturasi:** Mantiq va UI bir-biridan toza ajratilgan, bu kodni o'qish va kengaytirishni osonlashtiradi.
- **Reaktiv dasturlash:** `@StateObject`, `@Published` va `Combine` yordamida ma'lumotlar avtomatik yangilanadi.
- **SF Symbols:** Apple'ning original vektor ikonkalari orqali yuqori sifatli vizual ko'rinish.

---

## 🛠 Texnologiyalar

- **Platforma:** iOS 15.0+
- **Dasturlash tili:** Swift 5.0+
- **UI Framework:** SwiftUI
- **Arxitektura:** MVVM (Model-View-ViewModel)

---

## 📂 Loyiha Tuzilmasi

Loyiha quyidagi asosiy modullarga bo'lingan:

* `CryptoModel.swift` — Kriptovalyutalar ma'lumotlar strukturasi (Model).
* `CryptoViewModel.swift` — Ma'lumotlarni boshqarish va UI'ga yetkazish mantiqi (ViewModel).
* `CoinRowView.swift` — Har bir tanga uchun qayta ishlatiluvchi UI komponenti (View).
* `HomeView.swift` — Ilovaning asosiy ekrani (Dizayn va joylashuv).
* `CryptoApp.swift` — Dasturga kirish nuqtasi (@main).

---

## 🚀 Qanday ishga tushirish kerak?

Loyiha kompyuteringizda ishlashi uchun sizda **macOS** operatsion tizimi va **Xcode** o'rnatilgan bo'lishi kerak.

1. Loyihani kompyuteringizga yuklab oling yoki klonlang.
2. Papka ichidan `CryptoTracker.xcodeproj` faylini ikki marta bosish orqali **Xcode**'da oching.
3. Yuqori qismdagi qurilmalar ro'yxatidan simulyatorni tanlang (masalan, *iPhone 15 Pro*).
4. Dasturni ishga tushirish uchun **Play (▶)** tugmasini bosing yoki klaviaturada `Cmd + R` tugmalarini bosing.

---

## 👤 Muallif

Ushbu loyiha **Sanjarbek Otabekov** tomonidan yaratilgan.
- Dasturlash tili: Swift
- Asosiy yo'nalish: iOS / SwiftUI Mobile Development
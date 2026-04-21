import Foundation

// Kriptovalyuta modeli (Identifiable protokoli ro'yxatda ishlatish uchun kerak)
struct CryptoCoin: Identifiable {
    let id = UUID()
    let name: String
    let symbol: String
    let currentPrice: Double
    let percentageChange: Double
    let imageName: String // SF Symbol ikonkalari uchun
    
    // Tanga narxi oshyaptimi yoki tushyaptimi, shuni aniqlash uchun hisoblanuvchi xususiyat
    var isRising: Bool {
        return percentageChange >= 0
    }
}
import Foundation
import Combine

// ViewModel UI ga o'zgarishlarni darhol yetkazish uchun ObservableObject ishlatiladi
class CryptoViewModel: ObservableObject {
    @Published var totalBalance: Double = 124500.75
    @Published var coins: [CryptoCoin] =[]
    
    init() {
        fetchCoins()
    }
    
    // Aslida bu yerda API (masalan, Binance yoki CoinGecko API) chaqiriladi
    // Hozir esa simulyatsiya (mock data) qilyapmiz
    func fetchCoins() {
        self.coins =[
            CryptoCoin(name: "Bitcoin", symbol: "BTC", currentPrice: 65430.50, percentageChange: 2.34, imageName: "bitcoinsign.circle.fill"),
            CryptoCoin(name: "Ethereum", symbol: "ETH", currentPrice: 3450.00, percentageChange: -1.12, imageName: "drop.circle.fill"), // ETH ga o'xshash belgi
            CryptoCoin(name: "Solana", symbol: "SOL", currentPrice: 145.80, percentageChange: 8.56, imageName: "sun.max.circle.fill"),
            CryptoCoin(name: "Toncoin", symbol: "TON", currentPrice: 7.30, percentageChange: 15.20, imageName: "paperplane.circle.fill")
        ]
    }
}
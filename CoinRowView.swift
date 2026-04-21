import SwiftUI

struct CoinRowView: View {
    let coin: CryptoCoin
    
    var body: some View {
        HStack(spacing: 16) {
            // Tanga logotipi
            Image(systemName: coin.imageName)
                .resizable()
                .frame(width: 45, height: 45)
                .foregroundColor(coin.isRising ? .green : .red)
                .background(Color.white.opacity(0.1))
                .clipShape(Circle())
            
            // Tanga nomi va qisqartmasi
            VStack(alignment: .leading, spacing: 4) {
                Text(coin.name)
                    .font(.headline)
                    .foregroundColor(.white)
                Text(coin.symbol)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            Spacer() // O'rtaga bo'sh joy tashlash
            
            // Tanga narxi va o'zgarish foizi
            VStack(alignment: .trailing, spacing: 4) {
                Text(String(format: "$%.2f", coin.currentPrice))
                    .font(.headline)
                    .foregroundColor(.white)
                
                HStack(spacing: 2) {
                    Image(systemName: coin.isRising ? "arrow.up.right" : "arrow.down.right")
                        .font(.caption)
                    Text(String(format: "%.2f%%", abs(coin.percentageChange)))
                        .font(.subheadline)
                }
                .foregroundColor(coin.isRising ? .green : .red)
            }
        }
        .padding()
        // Shishasimon (Glassmorphism) zamonaviy effekt
        .background(.ultraThinMaterial) 
        .cornerRadius(20)
        // Soyalar
        .shadow(color: Color.black.opacity(0.2), radius: 5, x: 0, y: 5)
    }
}
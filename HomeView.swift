import SwiftUI

struct HomeView: View {
    // ViewModelni ulash (StateObject orqali ViewModelning hayot aylanishi boshqariladi)
    @StateObject private var viewModel = CryptoViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                // To'q va zamonaviy fon (Dark theme)
                LinearGradient(gradient: Gradient(colors:[Color(red: 0.1, green: 0.1, blue: 0.2), Color.black]),
                               startPoint: .topLeading,
                               endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 25) {
                        
                        // Balans qismi
                        VStack(spacing: 8) {
                            Text("Umumiy Balans")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            
                            Text(String(format: "$%.2f", viewModel.totalBalance))
                                .font(.system(size: 42, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                        }
                        .padding(.top, 30)
                        
                        // Kriptovalyutalar ro'yxati
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Aktivlar")
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .padding(.horizontal)
                            
                            // Tsikl orqali tangalarni chiqarish
                            ForEach(viewModel.coins) { coin in
                                CoinRowView(coin: coin)
                                    .padding(.horizontal)
                            }
                        }
                        .padding(.top, 20)
                        
                    }
                }
            }
            .navigationBarHidden(true)
        }
        // Ilova doim qorong'u rejimda turishi uchun
        .preferredColorScheme(.dark)
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
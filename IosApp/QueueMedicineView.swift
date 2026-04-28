import SwiftUI

struct QueueMedicineView: View {
    @State private var queues: [QueueItem] = []
    @State private var isLoading = false
    @State private var errorMessage: String?

    private let columns = [
        GridItem(.adaptive(minimum: 110), spacing: 16)
    ]

    var body: some View {
        NavigationView {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()

                if isLoading {
                    ProgressView("กำลังโหลดคิว...")
                } else if let errorMessage = errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .padding()
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(queues) { item in
                                QueueCardView(qid: item.qid)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("คิวรับยา")
            .toolbar {
                Button("Reload") {
                    Task {
                        await loadQueues()
                    }
                }
            }
            .task {
                await loadQueues()
            }
        }
    }

    func loadQueues() async {
        await MainActor.run {
            isLoading = true
            errorMessage = nil
        }

        guard let url = URL(string: "http://127.0.0.1:5020/api/QueOPD2/GetQonbordOPD2") else {
            await MainActor.run {
                errorMessage = "URL ไม่ถูกต้อง"
                isLoading = false
            }
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = Data()

        do {
            let (data, response) = try await URLSession.shared.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else {
                await MainActor.run {
                    errorMessage = "โหลดข้อมูลไม่สำเร็จ"
                    isLoading = false
                }
                return
            }

            let result = try JSONDecoder().decode([QueueItem].self, from: data)

            await MainActor.run {
                queues = result
                isLoading = false
            }

        } catch {
            await MainActor.run {
                errorMessage = "เกิดข้อผิดพลาด: \(error.localizedDescription)"
                isLoading = false
            }
        }
    }
}

struct QueueCardView: View {
    let qid: Int

    var body: some View {
        VStack(spacing: 8) {
            Text("คิวรับยา")
                .font(.caption)
                .foregroundColor(.secondary)

            Text("\(qid)")
                .font(.system(size: 36, weight: .bold))
                .foregroundColor(.blue)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 110)
        .background(Color.white)
        .cornerRadius(18)
        .shadow(radius: 4)
    }
}

#Preview {
    QueueMedicineView()
}

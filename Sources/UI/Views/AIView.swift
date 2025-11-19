import SwiftUI

#if os(iOS)
struct AIView: View {
    @EnvironmentObject var aiVM: AIViewModel
    
    var body: some View {
        NavigationStack {
            VStack {
                if aiVM.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                } else {
                    VStack(spacing: 0) {
                        // Chat Messages
                        ScrollView {
                            VStack(spacing: 12) {
                                ForEach(aiVM.chatMessages) { message in
                                    ChatMessageView(message: message)
                                }
                            }
                            .padding()
                        }
                        
                        Divider()
                        
                        // Input Area
                        HStack(spacing: 8) {
                            TextField("输入消息...", text: $aiVM.inputText)
                                .textFieldStyle(.roundedBorder)
                            
                            Button(action: { aiVM.sendMessage() }) {
                                Image(systemName: "arrow.up.circle.fill")
                                    .font(.title2)
                                    .foregroundColor(.blue)
                            }
                            .disabled(aiVM.inputText.trimmingCharacters(in: .whitespaces).isEmpty)
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("AI 助手")
            .navigationBarTitleDisplayMode(.inline)
        }
        .onAppear {
            aiVM.loadDashboard()
        }
    }
}

struct ChatMessageView: View {
    let message: AIChatMessage
    
    var body: some View {
        HStack(alignment: .bottom, spacing: 8) {
            if message.role == .user {
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text(message.content)
                        .font(.body)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                }
            } else {
                VStack(alignment: .leading, spacing: 4) {
                    Text(message.content)
                        .font(.body)
                        .foregroundColor(.black)
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(12)
                }
                
                Spacer()
            }
        }
    }
}

#endif

#if DEBUG && os(iOS)
struct AIView_Previews: PreviewProvider {
    static var previews: some View {
        AIView()
            .environmentObject(ServiceContainer.shared.aiViewModel)
    }
}
#endif

//
//  ContentView.swift
//  ExamplePulse
//
//  Created by 황재현 on 11/7/25.
//

import SwiftUI
import Pulse
import PulseUI
import Logging
import Alamofire



// ✅ 예시 데이터 모델
struct Post: Codable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}

struct ContentView: View {
    @State private var showLogs = false
    
    private let logger = Logger(label: "com.example.api")
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("Pulse 로그 테스트")
                    .font(.title)
                
                Button("API 호출") {
                    // MARK: - API 통신
                    fetchData()
                }
                .buttonStyle(.borderedProminent)
                
                Button("로그 콘솔 열기") {
                    showLogs = true
                }
                .buttonStyle(.bordered)
            }
            .padding()
            .sheet(isPresented: $showLogs) {
                // ✅ PulseUI 내장 로그 뷰어
                ConsoleView()
            }
            .navigationTitle("Pulse Example")
        }
    }
    
    
    func fetchData() {
        let url = "https://jsonplaceholder.typicode.com/posts/1"
        
        logger.info("API 호출")
        
        AF.request(url).validate().responseDecodable(of: Post.self) { response in
            switch response.result {
            case .success(let post):
                logger.info("API 성공 = \(post.title)")
            case .failure(let error):
                logger.error("API 에러 = \(error.localizedDescription)")
            }
        }
    }
}

//#Preview {
//    ContentView()
//}

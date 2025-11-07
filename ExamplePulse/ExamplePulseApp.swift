//
//  ExamplePulseApp.swift
//  ExamplePulse
//
//  Created by 황재현 on 11/7/25.
//

import SwiftUI
import Pulse
import Logging
import PulseUI
import PulseLogHandler

@main
struct ExamplePulseApp: App {
    
    init() {
        // 네트워크 자동 캡처 활성화 (DEBUG 빌드에서만 권장)
        #if DEBUG
        print("debug")
        // Pulse 로그 저장 핸들러 등록
        LoggingSystem.bootstrap(PersistentLogHandler.init)
        URLSessionProxyDelegate.enableAutomaticRegistration()
        #else
        print("release")
        // 릴리즈에선 콘솔 로그만 사용
        LoggingSystem.bootstrap(StreamLogHandler.standardOutput)
        #endif
        
        // 샘플 로그 몇 개 출력
        let logger = Logger(label: "com.example.app")
        logger.info("앱이 시작되었습니다.")
//        logger.warning("경고: 네트워크 응답이 느립니다")
//        logger.error("에러 발생: 서버 연결 실패")
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

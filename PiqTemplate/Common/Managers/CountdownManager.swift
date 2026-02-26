//
//  CountdownManager.swift
//  PiqTemplate
//
//  Created by Lucky on 03/12/25.
//

import UIKit
import SwiftUI
import Combine

class TimeManager: ObservableObject {
    // 1. Create the single shared instance
    static let shared = TimeManager()
    
    @Published var timeString: String = "00:00:00"
    @Published var progress: CGFloat = 1.0
    // NEW: Published property for the date
    @Published var currentDateString: String = ""
    
    private var timer: AnyCancellable?
    private var targetTime: Date
    
    // NEW: DateFormatter to handle the "7 DEC" format
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM" // Produces "7 Dec"
        return formatter
    }()
    
    // 2. Make init private so no one can create a "second" timer by mistake
    private init() {
        self.targetTime = TimeManager.getNextMidnight()
        startTimer()
    }
    
    private func startTimer() {
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.updateTime()
            }
    }
    
    private func updateTime() {
        let now = Date()
        
        // NEW: Update the date string every tick (ensures it updates if midnight passes while app is open)
        self.currentDateString = dateFormatter.string(from: now).uppercased()
        
        let remaining = targetTime.timeIntervalSince(now)
        
        if remaining <= 0 {
            self.targetTime = TimeManager.getNextMidnight()
            self.timeString = "00:00:00"
        } else {
            self.timeString = format(seconds: remaining)
            self.progress = remaining / 86400
        }
    }
    
    private func format(seconds: TimeInterval) -> String {
        let intSeconds = Int(seconds)
        let h = intSeconds / 3600
        let m = (intSeconds % 3600) / 60
        let s = intSeconds % 60
        return String(format: "%02d:%02d:%02d", h, m, s)
    }
    
    static func getNextMidnight() -> Date {
        let calendar = Calendar.current
        let now = Date()
        guard let tomorrow = calendar.date(byAdding: .day, value: 1, to: calendar.startOfDay(for: now)) else {
            return now.addingTimeInterval(86400)
        }
        return tomorrow
    }
}

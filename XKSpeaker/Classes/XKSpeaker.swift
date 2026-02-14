//
//  XKSpeaker.swift
//  XKSpeaker
//
//  Created by Kenneth Tse on 2026/2/14.
//

import AVFoundation

public enum XKSpeakerLanguage: String {
    case cn = "zh-CN"
    case enUS = "en-US"
}

open class XKSpeaker {
    public static let shared = XKSpeaker()
    private let synthesizer = AVSpeechSynthesizer()
    private init() {}
}

public extension XKSpeaker {
    
    /// text: 要播报的文字
    /// lang: 语言（中文普通话可用 "zh-CN"，英文美式 "en-US"）
    func speak(_ text: String,
               lang: XKSpeakerLanguage = .cn,
               rate: Float = AVSpeechUtteranceDefaultSpeechRate,
               stopLastOne: Bool = false) {
        guard !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        
        if stopLastOne {
            synthesizer.stopSpeaking(at: .immediate)
        }
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: lang.rawValue)
        utterance.rate = rate               // 语速
        utterance.pitchMultiplier = 1.0     // 音调(0.5~2.0)
        utterance.volume = 1.0              // 音量(0~1)
        synthesizer.speak(utterance)
    }

    func stop(immediate: Bool = true) {
        synthesizer.stopSpeaking(at: immediate ? .immediate : .word)
    }

    func pause() {
        synthesizer.pauseSpeaking(at: .word)
    }

    func resume() {
        synthesizer.continueSpeaking()
    }
}

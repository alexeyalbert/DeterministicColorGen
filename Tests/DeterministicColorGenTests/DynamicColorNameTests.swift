#if os(macOS)
import SwiftUI
import Testing
import DeterministicColorGen

@Test("Dynamic color names retain both roles and the first 12 digest bytes")
func dynamicColorNames() {
    for (topic, token) in [
        ("", "e3b0c44298fc1c149afbf4c8"),
        ("abc", "ba7816bf8f01cfea414140de"),
        ("🎨", "dbb0dbc0aaa2924b77ebea5d")
    ] {
        let pair = DeterministicColor.uiSet(topic)
        #expect(NSColor(pair.fillColor).colorNameComponent == "DeterministicColor.Topic.bg.\(token)")
        #expect(NSColor(pair.textColor).colorNameComponent == "DeterministicColor.Topic.fg.\(token)")
    }
}
#endif

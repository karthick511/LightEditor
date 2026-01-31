import SwiftUI
import AppKit

struct ContentView: View {
    @Binding var document: LightEditorDocument
    @Environment(\.undoManager) var undoManager
    
    var body: some View {
        ZStack {
            TranslucentBackground()
            
            TextEditor(text: $document.text)
                .font(.system(size: 14))
                .scrollContentBackground(.hidden)
                .padding()
                .background(Color.clear)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.clear)
    }
}

struct TranslucentBackground: NSViewRepresentable {
    func makeNSView(context: Context) -> NSVisualEffectView {
        let view = NSVisualEffectView()
        
        // Try different materials for better translucency
        view.material = .hudWindow
        view.blendingMode = .behindWindow
        view.state = .active
        view.wantsLayer = true
        
        // Ensure it's not opaque
        view.layer?.backgroundColor = NSColor.clear.cgColor
        
        return view
    }
    
    func updateNSView(_ nsView: NSVisualEffectView, context: Context) {
        nsView.material = .hudWindow
        nsView.blendingMode = .behindWindow
        nsView.state = .active
    }
}

#Preview {
    ContentView(document: .constant(LightEditorDocument()))
}

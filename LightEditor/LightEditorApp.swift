import SwiftUI
import AppKit

@main
struct LightEditorApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        DocumentGroup(newDocument: LightEditorDocument()) { file in
            ContentView(document: file.$document)
        }
        .commands {
            CommandMenu("File") {
                
            }
        }
        .defaultSize(width: 600, height: 500)
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        // Configure all windows
        for window in NSApplication.shared.windows {
            configureWindow(window)
        }
        
        // Observe new windows
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(windowDidBecomeKey(_:)),
            name: NSWindow.didBecomeKeyNotification,
            object: nil
        )
    }
    
    @objc func windowDidBecomeKey(_ notification: Notification) {
        if let window = notification.object as? NSWindow {
            configureWindow(window)
        }
    }
    
    func configureWindow(_ window: NSWindow) {
        // Center the window
        window.center()
        
        // Make window translucent
        window.isOpaque = false
        window.backgroundColor = NSColor.clear
        
        // Enable tabbing
        window.tabbingMode = .preferred
        
        // Set minimum size
        window.minSize = NSSize(width: 400, height: 300)
        
        // Title bar settings
        window.titlebarAppearsTransparent = true
        window.titleVisibility = .visible
        
        // Important: Set the content view's appearance
        if let contentView = window.contentView {
            contentView.wantsLayer = true
            contentView.layer?.backgroundColor = NSColor.clear.cgColor
        }
        
        // Force window to update
        window.invalidateShadow()
        window.display()
    }
    
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return false
    }
}

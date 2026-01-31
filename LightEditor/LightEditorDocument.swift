import SwiftUI
import UniformTypeIdentifiers

extension UTType {
    static let plainText = UTType.plainText
    static let markdown = UTType(filenameExtension: "md")!
    static let csv = UTType.commaSeparatedText
}

struct LightEditorDocument: FileDocument {
    var text: String
    
    static var readableContentTypes: [UTType] {
        [.plainText, .markdown, .csv]
    }
    
    static var writableContentTypes: [UTType] {
        [.plainText, .markdown, .csv]
    }
    
    init(text: String = "") {
        self.text = text
    }
    
    init(configuration: ReadConfiguration) throws {
        guard let data = configuration.file.regularFileContents,
              let string = String(data: data, encoding: .utf8)
        else {
            throw CocoaError(.fileReadCorruptFile)
        }
        self.text = string
    }
    
    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        let data = text.data(using: .utf8)!
        return FileWrapper(regularFileWithContents: data)
    }
}

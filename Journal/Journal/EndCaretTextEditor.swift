import SwiftUI
import UIKit

/// `UITextView` wrapper so **today** can open with the caret at the **end** of the body (PRD F-5).
struct EndCaretTextEditor: UIViewRepresentable {
    @Binding var text: String
    var moveCaretToEndOnAppear: Bool

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> UITextView {
        let tv = UITextView()
        tv.delegate = context.coordinator
        tv.font = UIFont.preferredFont(forTextStyle: .body)
        tv.adjustsFontForContentSizeCategory = true
        tv.backgroundColor = .clear
        tv.textContainerInset = UIEdgeInsets(top: 6, left: 4, bottom: 6, right: 4)
        tv.keyboardDismissMode = .interactive
        tv.text = text
        return tv
    }

    func updateUIView(_ uiView: UITextView, context: Context) {
        if uiView.text != text {
            let wasFirstResponder = uiView.isFirstResponder
            let end = (text as NSString).length
            uiView.text = text
            if wasFirstResponder {
                uiView.selectedRange = NSRange(location: end, length: 0)
            }
        }
        if moveCaretToEndOnAppear, !context.coordinator.didInitialCaretToEnd {
            context.coordinator.didInitialCaretToEnd = true
            DispatchQueue.main.async {
                let end = (uiView.text as NSString).length
                uiView.selectedRange = NSRange(location: end, length: 0)
                uiView.becomeFirstResponder()
            }
        }
    }

    final class Coordinator: NSObject, UITextViewDelegate {
        var parent: EndCaretTextEditor
        var didInitialCaretToEnd = false

        init(_ parent: EndCaretTextEditor) {
            self.parent = parent
        }

        func textViewDidChange(_ textView: UITextView) {
            parent.text = textView.text
        }
    }
}

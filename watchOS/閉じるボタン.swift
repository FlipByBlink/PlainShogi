import SwiftUI

struct 閉じるボタン: ViewModifier {
    private var dismiss: DismissAction
    func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .close) {
                        self.dismiss()
                        システムフィードバック.軽め()
                    }
                }
            }
    }
    init(_ dismiss: DismissAction) {
        self.dismiss = dismiss
    }
}

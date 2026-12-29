import SwiftUI

struct 全体パディング: ViewModifier {
    func body(content: Content) -> some View {
        GeometryReader { proxy in
            #if os(iOS)
            let 縦パディングサイズ: CGFloat = proxy.size.height > 1000 ? 24 : 16
            let 横パディングサイズ: CGFloat = proxy.size.width > 1000 ? 24 : 16
            
            content
                .modifier(Self.トップパディング(サイズ: 縦パディングサイズ))
                .padding(.bottom, 縦パディングサイズ)
                .padding(.horizontal, 横パディングサイズ)
            #elseif os(visionOS)
            var パディングサイズ: CGFloat {
                switch max(proxy.size.width, proxy.size.height) {
                    case ..<800: 24
                    case 800..<1400: 32
                    case 1400...: 48
                    default: 24
                }
            }
            content.padding(パディングサイズ)
            #endif
        }
    }
}

#if os(iOS)
private extension 全体パディング {
    struct トップパディング: ViewModifier {
        var サイズ: CGFloat
        func body(content: Content) -> some View {
            if #available(iOS 27.1, *) {
                content.modifier(Self.Duo向け(サイズ: self.サイズ))
            } else {
                content.padding(.top, 16)
            }
        }
        @available(iOS 27.1, *)
        struct Duo向け: ViewModifier {
            var サイズ: CGFloat
            @Environment(\.toolbarVerticalEdge) var toolbarVerticalEdge
            func body(content: Content) -> some View {
                content
                    .padding(.top, self.toolbarVerticalEdge != nil ? self.サイズ : 0)
            }
        }
    }
}
#endif

import SwiftUI

struct 旧バージョンのSharePlay不具合についてリンク: View {
    var body: some View {
        NavigationLink {
            List {
                Text("ver1.8以前のアプリでSharePlayが適切に動作しない不具合が発生していました。ver1.9で修正しました。SharePlayする際は全員のアプリを最新バージョンにアップデートしてください。")
            }
            .navigationTitle("ver1.8以前の不具合について")
            .toolbarTitleDisplayMode(.inline)
        } label: {
            Label("ver1.8以前の不具合について", systemImage: "shareplay.slash")
                .grayscale(1)
        }
    }
}

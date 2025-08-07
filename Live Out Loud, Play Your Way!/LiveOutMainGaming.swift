import SwiftUI
import Foundation

struct LiveOutEntryScreen: View {
    @StateObject private var loader: LiveOutWebLoader

    init(loader: LiveOutWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            LiveOutWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                LiveOutProgressIndicator(value: percent)
            case .failure(let err):
                LiveOutErrorIndicator(err: err) // err теперь String
            case .noConnection:
                LiveOutOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct LiveOutProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            LiveOutLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct LiveOutErrorIndicator: View {
    let err: String // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct LiveOutOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}

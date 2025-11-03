import SwiftUI
import Combine

public final class CounterModel: ObservableObject {
    @Published public var count: Int = 0 // BUG: should be @Published
    private var timer: AnyCancellable?

    public init() {}

    public func startAutoIncrement() {
        timer = Timer.publish(every: 0.05, on: .main, in: .common)
            .autoconnect()
            .sink { [unowned self] _ in
                self.count += 1
            }
    }
}

public struct CounterView: View {
    @StateObject var model = CounterModel()

    public init() {}

    public var body: some View {
        VStack {
            Text("Count: \(model.count)")
            Button("Start") { model.startAutoIncrement() }
        }
    }
}

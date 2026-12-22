@main
@MainActor
struct ActivationPolicyTest {
    static func main() {
        for hasWindows in [true, false] {
            func action(_ sender: String?) -> ActivationPolicy.QuitAction {
                ActivationPolicy.quitAction(senderBundleID: sender, hasOpenWindows: hasWindows)
            }

            precondition(action("com.stonerl.Thaw") == .keepRunning)
            precondition(action("com.apple.dock") == (hasWindows ? .closeWindows : .terminate))
            precondition(action(nil) == .terminate)
            precondition(action("com.apple.loginwindow") == .terminate)
        }
    }
}

import AppKit

/// Credits for the Mac App Store edition: original author + publisher.
final class CreditsWindowController: NSWindowController {
    private static let authorURL = URL(string: "https://x.com/intent/follow?screen_name=blankspeaker")!
    private static let originalRepoURL = URL(
        string: "https://github.com/blankspeaker/Grok-Rate-Limit-Display"
    )!

    convenience init() {
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 440, height: 380),
            styleMask: [.titled, .closable],
            backing: .buffered,
            defer: false
        )
        window.title = "Credits"
        window.isReleasedWhenClosed = false
        self.init(window: window)
        buildUI()
        WindowPlacement.centerOnPrimaryScreen(window)
    }

    private func buildUI() {
        guard let content = window?.contentView else { return }

        let stack = NSStackView()
        stack.orientation = .vertical
        stack.alignment = .centerX
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        content.addSubview(stack)

        let title = NSTextField(labelWithString: "Grok Rate Limit Display")
        title.font = .systemFont(ofSize: 18, weight: .semibold)
        title.alignment = .center
        title.isEditable = false
        title.isBordered = false
        title.backgroundColor = .clear

        let body = NSTextField(wrappingLabelWithString: """
        Original app by @blankspeaker, released under the MIT License.

        This Mac App Store edition is signed and published by Pierce Wetter (Twinforces). It is an unofficial third-party tool with no affiliation, support, or endorsement by SpaceXAI, X, or Grok.
        """)
        body.font = .systemFont(ofSize: 13)
        body.textColor = .secondaryLabelColor
        body.alignment = .center
        body.preferredMaxLayoutWidth = 360
        body.isEditable = false
        body.isBordered = false
        body.backgroundColor = .clear

        let follow = NSButton(title: "Follow @blankspeaker on X", target: self, action: #selector(openAuthor))
        follow.bezelStyle = .rounded
        follow.translatesAutoresizingMaskIntoConstraints = false

        let github = NSButton(
            title: "Original project on GitHub",
            target: self,
            action: #selector(openOriginalRepo)
        )
        github.bezelStyle = .rounded
        github.translatesAutoresizingMaskIntoConstraints = false

        let close = NSButton(title: "Close", target: self, action: #selector(closeWindow))
        close.bezelStyle = .rounded
        close.keyEquivalent = "\r"
        close.translatesAutoresizingMaskIntoConstraints = false

        stack.addArrangedSubview(title)
        stack.addArrangedSubview(body)
        stack.setCustomSpacing(18, after: body)
        stack.addArrangedSubview(follow)
        stack.addArrangedSubview(github)
        stack.setCustomSpacing(18, after: github)
        stack.addArrangedSubview(close)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: content.topAnchor, constant: 28),
            stack.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 28),
            stack.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -28),
            stack.bottomAnchor.constraint(lessThanOrEqualTo: content.bottomAnchor, constant: -24),
            follow.widthAnchor.constraint(equalToConstant: 280),
            github.widthAnchor.constraint(equalToConstant: 280)
        ])
    }

    @objc private func openAuthor() {
        NSWorkspace.shared.open(Self.authorURL)
    }

    @objc private func openOriginalRepo() {
        NSWorkspace.shared.open(Self.originalRepoURL)
    }

    @objc private func closeWindow() {
        window?.close()
    }

    func show() {
        NSApp.setActivationPolicy(.regular)
        NSApp.activate(ignoringOtherApps: true)
        showWindow(nil)
        window?.makeKeyAndOrderFront(nil)
    }
}

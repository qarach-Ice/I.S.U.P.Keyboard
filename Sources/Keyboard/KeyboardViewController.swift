
import UIKit

class KeyboardViewController: UIInputViewController {

    let letters: [(String, String)] = [
        ("AH", "א"), ("BA", "ב"), ("GA", "ג"),
        ("DA", "ד"), ("HA", "ה"), ("WA", "ו"),
        ("ZA", "ז"), ("CHAA", "ח"), ("TA", "ט"),
        ("YA", "י"), ("KA", "כ"), ("LA", "ל"),
        ("MA", "מ"), ("NA", "נ"), ("SA", "ס"),
        ("I", "ע"), ("PA", "פ"), ("TAZA", "צ"),
        ("QA", "ק"), ("RA", "ר"), ("SHA", "ש"),
        ("THA", "ת")
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        buildKeyboard()
    }

    func buildKeyboard() {
        let main = UIStackView()
        main.axis = .vertical
        main.spacing = 6
        main.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(main)

        NSLayoutConstraint.activate([
            main.leadingAnchor.constraint(
                equalTo: view.leadingAnchor, constant: 4),
            main.trailingAnchor.constraint(
                equalTo: view.trailingAnchor, constant: -4),
            main.topAnchor.constraint(
                equalTo: view.topAnchor, constant: 8),
            main.bottomAnchor.constraint(
                equalTo: view.bottomAnchor, constant: -8)
        ])

        for start in stride(from: 0, to: letters.count, by: 4) {
            let row = UIStackView()
            row.axis = .horizontal
            row.spacing = 5
            row.distribution = .fillEqually

            for item in letters[start..<min(start + 4, letters.count)] {
                let button = makeButton(item.0 + "\n" + item.1)
                button.addAction(
                    UIAction { [weak self] _ in
                        self?.textDocumentProxy.insertText(item.1)
                    },
                    for: .touchUpInside
                )
                row.addArrangedSubview(button)
            }

            main.addArrangedSubview(row)
        }

        let controls = UIStackView()
        controls.axis = .horizontal
        controls.spacing = 5
        controls.distribution = .fillEqually

        addControl("🌐") {
            self.advanceToNextInputMode()
        }

        let space = makeButton("SPACE")
        space.addAction(UIAction { [weak self] _ in
            self?.textDocumentProxy.insertText(" ")
        }, for: .touchUpInside)
        controls.addArrangedSubview(space)

        let back = makeButton("⌫")
        back.addAction(UIAction { [weak self] _ in
            self?.textDocumentProxy.deleteBackward()
        }, for: .touchUpInside)
        controls.addArrangedSubview(back)

        let enter = makeButton("RETURN")
        enter.addAction(UIAction { [weak self] _ in
            self?.textDocumentProxy.insertText("\n")
        }, for: .touchUpInside)
        controls.addArrangedSubview(enter)

        let globe = makeButton("🌐")
        globe.addAction(UIAction { [weak self] _ in
            self?.advanceToNextInputMode()
        }, for: .touchUpInside)
        controls.addArrangedSubview(globe)

        main.addArrangedSubview(controls)
    }

    func makeButton(_ title: String) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 19)
        button.titleLabel?.numberOfLines = 2
        button.backgroundColor = .secondarySystemBackground
        button.layer.cornerRadius = 7
        button.setTitleColor(.label, for: .normal)
        return button
    }

    func addControl(_ title: String, action: @escaping () -> Void) {
        let button = makeButton(title)
        button.addAction(UIAction { _ in action() },
                         for: .touchUpInside)
    }
}

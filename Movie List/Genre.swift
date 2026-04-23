import Foundation
import UIKit

enum Genre {
    case sciFi
    case action
    case drama
    case comedy
    case thriller
}

extension Genre {
    var title: String {
        switch self {
            case .sciFi:
                return "Sci-Fi"
            case .action:
                return "Action"
            case .drama:
                return "Drama"
            case .comedy:
                return "Comedy"
            case .thriller:
                return "Thriller"
        }
    }
    
    var action: UIAction {
            UIAction(title: title) { _ in
                print("Selected genre:", self.title)
            }
        }

        static var menu: UIMenu {
            UIMenu(title: "Select Genre", children: [
                Genre.sciFi.action,
                Genre.action.action,
                Genre.drama.action,
                Genre.comedy.action,
                Genre.thriller.action
            ])
        }
}

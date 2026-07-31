import Foundation

struct Game: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let description: String
    let imageName: String
    
    static let examples = [
        Game(name: "Truth or Dare", description: "Classic party game of truths and dares.", imageName: "game1"),
        Game(name: "Never Have I Ever", description: "Reveal your secrets and take a drink.", imageName: "game2"),
        Game(name: "Cards Against Humanity", description: "Fill-in-the-blank humor for adults.", imageName: "game3"),
        Game(name: "Charades", description: "Act out words without speaking.", imageName: "game4")
    ]
}

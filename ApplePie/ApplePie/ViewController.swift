//
//  ViewController.swift
//  ApplePie
//
//  Created by mohamed salah on 8/27/25.
//

import UIKit
class ViewController: UIViewController {
    @IBOutlet weak var TreeImageView: UIImageView!
    
    @IBOutlet var LetterButtons: [UIButton]!
    
    @IBOutlet weak var CorectWordLabel: UILabel!
    
    
    @IBOutlet weak var ScoreLabel: UILabel!
    
    var listOfWords = ["buccaneer", "swift", "glorious",
                       "incandescent", "bug", "program"]
    
    
    
    //let cast = ["Vivien", "Marlon", "Kim", "Karl"]
   // let list = cast.joined (separator: ", ")
   // print(list) // "Vivien, Marlon, Kim, Karl"
    
    
    let incorrectMovesAllowed = 7
    var totalWins = 0{
        didSet{
            newRound()
        }
    }
    var totallosses = 0{
        didSet {
            newRound()
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        newRound()
    }
    
    
    
    
    var currentGame: Game!
    func newRound () {
        
    let newWord = listOfWords.removeFirst ()
        currentGame = Game (word:newWord,incorrectMovesRemaining: incorrectMovesAllowed, guessedLetters: [])
        enableLetterButtons(true)
        updateUI()
    }
    
    func enableLetterButtons(_ enable: Bool) {
        for button in LetterButtons {
            button.isEnabled = enable
        }
    }
    func updateUI(){
     var letters = [String]()
        for letter in currentGame.formattedWord {
            letters.append(String(letter))
        }
        let wordWithSpaces = letters.joined(separator: " ")
        CorectWordLabel.text=wordWithSpaces
        ScoreLabel.text = "Wins: \(totalWins),Losses: \(totallosses)"
        TreeImageView.image = UIImage (named:"Tree \(currentGame.incorrectMovesRemaining)")
        
    }
    
    @IBAction func LetterButtonTapped(_ sender: UIButton) {
        sender.isEnabled = false
        let LetterString = sender.configuration!.title!
        let letter = Character(LetterString.lowercased())
        currentGame.playerGuessed(letter : letter)
        updateGameState()
    }
    func updateGameState () {

    if currentGame.incorrectMovesRemaining == 0 {
    totallosses += 1

    } else if currentGame.word == currentGame.formattedWord {
    totalWins += 1

    } else {
    updateUI ( )
    }
    }
}




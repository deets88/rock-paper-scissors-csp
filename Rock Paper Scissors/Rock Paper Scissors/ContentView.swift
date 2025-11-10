import SwiftUI

struct ContentView: View {
    let choices = ["🪨", "📄", "✂️"] // List for default game
    let avatarChoices = ["🔥", "💦", "💨", "🌱", "🪐"] // List for avatar mode
    @State private var useAvatarMode = false // State for Avatar Mode
    @State private var firstToFiveMode = false // State for First to 5 Mode

    // State variables
    @State private var playerScore = 0
    @State private var computerScore = 0
    @State private var roundResult = ""
    @State private var computerChoice = ""
    @State private var gameOver = false // State to track if the game is over
    @State private var showHelpPopup = false // State for showing the help popup

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: useAvatarMode ? [Color.red, Color.yellow] : [Color.purple, Color.blue]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Toggle("Avatar Mode", isOn: $useAvatarMode)
                    .padding()
                    .foregroundColor(.white)
                    .toggleStyle(SwitchToggleStyle(tint: .blue))
                
                Toggle("First to 5", isOn: $firstToFiveMode)
                    .padding()
                    .foregroundColor(.white)
                    .toggleStyle(SwitchToggleStyle(tint: .blue))
                
                HStack {
                    VStack {
                        Text("Player")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Text("\(playerScore)")
                            .font(.title2)
                            .fontWeight(.black)
                            .foregroundColor(.blue)
                    }
                    Spacer()
                    VStack {
                        Text("Computer")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Text("\(computerScore)")
                            .font(.title2)
                            .fontWeight(.black)
                            .foregroundColor(.red)
                    }
                }
                .padding()
                .background(Color.black.opacity(0.5))
                .cornerRadius(15)
                .padding(.horizontal)
                
                Spacer()
                
                Text("Computer chose: \(computerChoice)")
                    .font(.title)
                    .fontWeight(.semibold)
                    .foregroundColor(.yellow)
                    .padding()
                    .background(Color.black.opacity(0.6))
                    .cornerRadius(10)
                
                Text(roundResult)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.green)
                    .padding()
                    .background(Color.black.opacity(0.6))
                    .cornerRadius(10)
                
                Spacer()
                
                if gameOver {
                    VStack(spacing: 20) {
                        Text(playerScore > computerScore ? "🎉 You won the game! 🎉" : "💻 Computer won the game! 💻")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .padding()
                            .background(playerScore > computerScore ? Color.green : Color.red)
                            .cornerRadius(15)
                        
                        Button(action: resetGame) {
                            Text("Play Again")
                                .font(.title)
                                .fontWeight(.bold)
                                .padding()
                                .frame(maxWidth: 250)
                                .background(useAvatarMode ? Color.yellow : Color.blue.opacity(0.9))
                                .foregroundColor(.white)
                                .cornerRadius(15)
                        }
                    }
                } else {
                    Text("Choose your move:")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                    
                    HStack(spacing: 15) { // Reduced spacing
                        let currentChoices = useAvatarMode ? avatarChoices : choices
                        ForEach(currentChoices, id: \.self) { choice in
                            Button(action: {
                                playRound(playerChoice: choice)
                            }) {
                                Text(choice)
                                    .font(useAvatarMode ? .system(size: 30) : .system(size: 50)) // Adjusted font size
                                    .frame(width: useAvatarMode ? 60 : 80, height: useAvatarMode ? 60 : 80) // Conditional frame size
                                    .background(useAvatarMode ? Color.red : Color.purple.opacity(0.9))
                                    .foregroundColor(.white)
                                    .clipShape(Circle())
                                    .shadow(color: .black.opacity(0.5), radius: 5, x: 0, y: 5)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                
                Spacer()
                
                // Question mark button
                Button(action: {
                    showHelpPopup = true
                }) {
                    Text("?")
                        .font(.system(size: 40))
                        .frame(width: 60, height: 60)
                        .background(useAvatarMode ? Color.orange : Color.purple.opacity(0.9))
                        .foregroundColor(.white)
                        .clipShape(Circle())
                        .shadow(color: .black.opacity(0.5), radius: 5, x: 0, y: 5)
                }
                .padding(.bottom, 20) // Add spacing at the bottom
                .alert(isPresented: $showHelpPopup) {
                    Alert(
                        title: Text("Help"),
                        message: Text(useAvatarMode ? "💦 beats 🔥 and 💨 \n 🔥 beats 💨 and 🪐 \n 💨 beats 🪐 and 🌱 \n 🪐 beats 💦 and 🌱 \n 🌱 beats 💦 and 🔥" : "🪨 beats ✂️ \n 📄 beats 🪨 \n ✂️ beats 📄"),
                        dismissButton: .default(Text("Got it!"))
                    )
                }
            }
            .padding()
        }
    }

    // Function to handle a single round
    func playRound(playerChoice: String) {
        let currentChoices = useAvatarMode ? avatarChoices : choices
        // sets currentChoices to the choices list or avatarChoices list, depending on whether or not useAvatarMode is toggled on or off.
        computerChoice = currentChoices.randomElement()!
        // sets computerChoice to a random element from the list currentChoices.
        
        if playerChoice == computerChoice {
            roundResult = "It's a tie!"
        } else if (useAvatarMode && ((playerChoice == "🔥" && computerChoice == "💨") ||
                                     (playerChoice == "🔥" && computerChoice == "🪐") ||
                                     (playerChoice == "💦" && computerChoice == "🔥") ||
                                     (playerChoice == "💦" && computerChoice == "💨") ||
                                     (playerChoice == "💨" && computerChoice == "🪐") ||
                                     (playerChoice == "💨" && computerChoice == "🌱") ||
                                     (playerChoice == "🌱" && computerChoice == "💦") ||
                                     (playerChoice == "🌱" && computerChoice == "🔥") ||
                                     (playerChoice == "🪐" && computerChoice == "💦") ||
                                     (playerChoice == "🪐" && computerChoice == "🌱")))
        {
            roundResult = "You win this round!"
            playerScore += 1
        } else if (!useAvatarMode && ((playerChoice == "🪨" && computerChoice == "✂️") ||
                                      (playerChoice == "📄" && computerChoice == "🪨") ||
                                      (playerChoice == "✂️" && computerChoice == "📄"))) {
            roundResult = "You win this round!"
            playerScore += 1
        } else {
            roundResult = "Computer wins this round!"
            computerScore += 1
        }
        
        // Check winning condition
        let winningScore = firstToFiveMode ? 5 : 2 // First to 5 or Best of 3, depending on whether first to Five Mode is toggled.
        if playerScore == winningScore || computerScore == winningScore {
            gameOver = true
        }
    }

    // Reset the game
    func resetGame() {
        playerScore = 0
        computerScore = 0
        roundResult = ""
        computerChoice = ""
        gameOver = false
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

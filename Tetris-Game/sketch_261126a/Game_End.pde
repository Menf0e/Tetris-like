class Game_End{
  
  // this function activates once the player has gathered
  // 30 tokens, displaying game won text, and prompting
  // them to press space to restart. Once they do,
  // their coins are reset to 0 so it can begin
  int gameWon(){
      background(0);
      
      // large green text for game won
      fill(0,255,0);
      textSize(150);
      text("GAME", 20, 150); 
      text("WON!", 30, 300);
      
      fill(255);
      textSize(37);
      text("Press Space to Restart...", 20, 600);
      
      if (keyCode == ' '){
        return 0;
      }
      return 30;
  }
  
  // this function activates once the player has spent
  // a minute trying to beat the game, which becomes so fast
  // at that point, it is practically unbeatable. It prompts them
  // to restart with a game over text, and resets the gameovertimer to
  // 0 once they do so
    int gameLost(){
      background(0);
      
        // large red text for game lost
        fill(255,0,0);
        textSize(150);
        text("GAME", 20, 150); 
        text("OVER", 30, 300);
      
        fill(255);
        textSize(37);
        text("Press Space to Restart...", 20, 600);
      
        if (keyCode == ' '){
          return 0;
        }
        return 3600;
    }
  
}

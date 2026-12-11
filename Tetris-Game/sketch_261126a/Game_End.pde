class Game_End{
  // when 30 tokens are collected, pause/end game
  // let the player restart by pressing space
  // reset the gameState
  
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

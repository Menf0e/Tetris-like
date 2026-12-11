class Game_End{
  // when 30 tokens are collected, pause/end game
  // let the player restart by pressing space
  // reset the gameState
  
  int gameDone(int tokenReset){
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
        return tokenReset = 0;
      }
      return 30;
  }
}

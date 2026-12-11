class Token{
  // these are all the variables used in the class
  PVector coinPosition = new PVector(random(15,385), random(300,800));
<<<<<<< HEAD
  int tokens;
  int win;
  float w;
  float a;
  float s;
  float d;
  float e;
=======
  int tokens = 0;
  int win = 30;
  float w = 40;
  float a = 40;
  float s = 40;
  float d = 40;
  float e = 40;
>>>>>>> Game-Over-Sequence
  
  // this displays the coins
  void display(){
    fill(0,255,255);
    noStroke();
    rect(coinPosition.x,coinPosition.y,30,30);
  }
  
  // this all calculates the hitbox for the coins against the shapes
  void collect(float shapePosX, float shapePosY, float hitbox){
    
    if (hitbox >= 0 && hitbox <= 1){ // T shape hitbox
      w = dist(coinPosition.x,coinPosition.y,shapePosX+120,shapePosY+50); // left piece hitbox
      a = dist(coinPosition.x,coinPosition.y,shapePosX+160,shapePosY+50); // middle piece hitbox
      s = dist(coinPosition.x,coinPosition.y,shapePosX+160,shapePosY+10); // top middle piece hitbox
      d = dist(coinPosition.x,coinPosition.y,shapePosX+200,shapePosY+50); // right piece hitbox
    }
    if (hitbox > 1 && hitbox <= 2){ // L shape hitbox
      w = dist(coinPosition.x,coinPosition.y,shapePosX+120,shapePosY+50); // left piece hitbox
      a = dist(coinPosition.x,coinPosition.y,shapePosX+160,shapePosY+50); // middle piece hitbox
      s = dist(coinPosition.x,coinPosition.y,shapePosX+200,shapePosY+50); // right piece hitbox
      d = dist(coinPosition.x,coinPosition.y,shapePosX+200,shapePosY+10); // top right piece hitbox
    }
    if (hitbox > 2 && hitbox <= 3){ // Backwards L shape hitbox
      w = dist(coinPosition.x,coinPosition.y,shapePosX+120,shapePosY+50); // left piece hitbox
      a = dist(coinPosition.x,coinPosition.y,shapePosX+160,shapePosY+50); // middle piece hitbox
      s = dist(coinPosition.x,coinPosition.y,shapePosX+200,shapePosY+50); // right piece hitbox
      d = dist(coinPosition.x,coinPosition.y,shapePosX+200,shapePosY+90); // bottom right piece hitbox
    }
    if (hitbox > 3 && hitbox <= 4){ // S shape hitbox
      w = dist(coinPosition.x,coinPosition.y,shapePosX+120,shapePosY+50); // left piece hitbox
      a = dist(coinPosition.x,coinPosition.y,shapePosX+160,shapePosY+50); // bottom middle piece hitbox
      s = dist(coinPosition.x,coinPosition.y,shapePosX+160,shapePosY+10); // top middle piece hitbox
      d = dist(coinPosition.x,coinPosition.y,shapePosX+200,shapePosY+10); // top right piece hitbox
    }
    if (hitbox > 4 && hitbox <= 5){ // Backwards S shape hitbox
      w = dist(coinPosition.x,coinPosition.y,shapePosX+120,shapePosY+10); // top left piece hitbox
      a = dist(coinPosition.x,coinPosition.y,shapePosX+160,shapePosY+50); // bottom middle piece hitbox
      s = dist(coinPosition.x,coinPosition.y,shapePosX+160,shapePosY+10); // top middle piece hitbox
      d = dist(coinPosition.x,coinPosition.y,shapePosX+200,shapePosY+50); // right piece hitbox
    }
    if (hitbox > 5 && hitbox <= 6){ // Backwards S shape hitbox
      w = dist(coinPosition.x,coinPosition.y,shapePosX+80,shapePosY+50); // left piece hitbox
      a = dist(coinPosition.x,coinPosition.y,shapePosX+120,shapePosY+50); // left middle piece hitbox
      s = dist(coinPosition.x,coinPosition.y,shapePosX+160,shapePosY+50); // right middle piece hitbox
      d = dist(coinPosition.x,coinPosition.y,shapePosX+200,shapePosY+50); // right piece hitbox
    }
    if (hitbox > 6 && hitbox <= 7){ // Square shape hitbox
      w = dist(coinPosition.x,coinPosition.y,shapePosX+120,shapePosY+50); // top left piece hitbox
      a = dist(coinPosition.x,coinPosition.y,shapePosX+120,shapePosY+90); // bottom left piece hitbox
      s = dist(coinPosition.x,coinPosition.y,shapePosX+160,shapePosY+50); // top right piece hitbox
      d = dist(coinPosition.x,coinPosition.y,shapePosX+160,shapePosY+90); // bottom right piece hitbox
    }
    
    // if the coin and the shape overlap, then you gain the coin,
    // and a "new" coin appears (it just reappears somewhere else)
    if (w < 30 || a < 30 || s < 30 || d < 30){
      tokens++;
      coinPosition = new PVector(random(15,385), random(300,800));
        println("You got 1 more token! Your total is " + tokens + 
        ", keep going, you can make it to 30!");
    }
  }
}

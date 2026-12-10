class Shape{
  PVector position = new PVector(0,0);
  PVector velocity = new PVector(0,2);
  PVector acceleration = new PVector(0,2);
  
  float go = 40;
  
  boolean landed = false;
  
  // I got this idea from Week 7's Lunar Lander code
  boolean movingRight;
  boolean movingLeft;
  boolean rotatingRight;
  boolean rotatingLeft;
  
  void display(){
    strokeWeight(3);
    stroke(80);
    fill(150);
    
    // T-Piece
    rect(position.x+180,position.y+50,40,40); // middle piece
    rect(position.x+140,position.y+50,40,40); // left piece
    rect(position.x+180,position.y+10,40,40); // top piece
    rect(position.x+220,position.y+50,40,40); // right piece
  } 
  
  void fall(){
    if (landed == true){
      velocity.y = 0;
    }
    
    position.y += velocity.y;
    
    if(position.y >= 760){
      landed = true;
    }
  }
  
  void move(){
    if (landed == true){
      go = 0;
    }
    
    if(movingRight == true){
      position.x += go;
    }
  }
  
}

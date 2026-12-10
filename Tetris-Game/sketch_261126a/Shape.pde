class Shape{
  PVector position = new PVector(0,0);
  PVector velocity = new PVector(0,1);
  PVector acceleration = new PVector(0,2);
  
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
    position.y += velocity.y;
    
    
  }
  
}

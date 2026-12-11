ArrayList<Shape> shapes = new ArrayList<Shape>();
int timeUp = 360;
int timer = 0;
int gameOverTime = 3600;
int timerForGameOver = 0;
nextShape screen;

Token coin = new Token();
Game_End gameState = new Game_End();


void setup(){
  size(400,850);
  background(0);
  shapes.add(new Shape(7));
}

void draw(){
  background(0);
  Shape s = shapes.get(0);
  screen = new nextShape(s.shapeAfter);
  println("The following shape is shape number " + screen.theShape);
  screen.display();
  
  coin.display();
  s.display();
  s.fall();
  coin.collect(s.position.x,s.position.y,s.whatShape);
  
  timer ++;
  
  if(timer == timeUp){
    s.velocity.add(s.acceleration);
    timer = 0;
  }
  
  if(coin.tokens >= 30){
    frameRate(0.5);
    coin.tokens = gameState.gameWon();
    frameRate(60);
    s.velocity.y = 2;
  }
  
  timerForGameOver ++;
  
  if(timerForGameOver >= gameOverTime){
    frameRate(0.5);
    timerForGameOver = gameState.gameLost();
    frameRate(60);
    s.velocity.y = 2;
    coin.tokens = 0;
    s.position.x = 0;
    s.position.y = 0;
  }
}

void keyPressed(){
    if(keyCode == RIGHT){
      shapes.get(0).moveRight();
    }
    if(keyCode == LEFT){
      shapes.get(0).moveLeft();
    }
}

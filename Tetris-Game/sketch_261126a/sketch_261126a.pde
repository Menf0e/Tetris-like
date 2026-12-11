ArrayList<Shape> shapes = new ArrayList<Shape>();
int timeUp = 480;
int timer = 0;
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
    coin.tokens = gameState.gameDone(coin.tokens);
    frameRate(60);
    s.velocity.y = 2;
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

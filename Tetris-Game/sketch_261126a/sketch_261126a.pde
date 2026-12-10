ArrayList<Shape> shapes = new ArrayList<Shape>();
int timeUp = 240;
int timer = 0;
<<<<<<< HEAD
nextShape screen;
=======
Token coin = new Token();
Game_End gameState = new Game_End();
>>>>>>> Collision

void setup(){
  size(400,850);
  background(0);
  shapes.add(new Shape(7));
}

void draw(){
  background(0);
  
  Shape s = shapes.get(0);
  screen = new nextShape(s.shapeAfter);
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
}

void keyPressed(){
    if(keyCode == RIGHT){
      shapes.get(0).moveRight();
    }
    if(keyCode == LEFT){
      shapes.get(0).moveLeft();
    }
    if(keyCode == UP){
      shapes.get(0).rotatingRight = true;
    }
    if(keyCode == DOWN){
      shapes.get(0).rotatingLeft = true;
    }
}

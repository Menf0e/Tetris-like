ArrayList<Shape> shapes = new ArrayList<Shape>();
int timeUp = 240;
int timer = 0;
nextShape screen;

void setup(){
  size(400,850);
  background(0);
  
  shapes.add(new Shape(6));
}

void draw(){
  background(0);
  Shape s = shapes.get(0);
  screen = new nextShape(s.shapeAfter);
  screen.display();
  
  s.display();
  s.fall();
  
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

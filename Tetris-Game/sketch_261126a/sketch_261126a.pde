ArrayList<Shape> shapes = new ArrayList<Shape>();

void setup(){
  size(400,850);
  background(0);
  
  shapes.add(new Shape());
}

void draw(){
  background(0);
  Shape s = shapes.get(0);
  
  s.display();
  s.fall();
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

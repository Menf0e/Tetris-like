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
  s.move();
}

void keyPressed(){
    if(keyCode == RIGHT){
      shapes.get(0).movingRight = true;
    }
    if(keyCode == LEFT){
      shapes.get(0).movingLeft = true;
    }
    if(keyCode == UP){
      shapes.get(0).rotatingRight = true;
    }
    if(keyCode == DOWN){
      shapes.get(0).rotatingLeft = true;
    }
}

  void keyReleased(){
    if(keyCode == RIGHT){
      shapes.get(0).movingRight = false;
    }
    if(keyCode == LEFT){
      shapes.get(0).movingLeft = false;
    }
    if(keyCode == UP){
      shapes.get(0).rotatingRight = false;
    }
    if(keyCode == DOWN){
      shapes.get(0).rotatingLeft = false;
    }
}

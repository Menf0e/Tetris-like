ArrayList<Shape> shapes = new ArrayList<Shape>();

void setup(){
  size(400,850);
  background(0);
  
  shapes.add(new Shape());
}

void draw(){
  background(0);
  Shape s1 = shapes.get(0);
  
  s1.display();
  s1.fall();
}

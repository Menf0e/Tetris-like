class Shape{
  // all of the variables that this class uses
  PVector position = new PVector(0,0);
  PVector velocity = new PVector(0,2);
  PVector acceleration = new PVector(0,1);
  float whatShape;
  float shapeAfter = random(7);
  
  float go = 40;
  
<<<<<<< HEAD
  // tells the shape what type it currently is 
  // so it can display itself correctly
=======
  boolean rotatingRight;
  boolean rotatingLeft;
  
>>>>>>> Game-Over-Sequence
  Shape(float type){
    whatShape = type;
  }
  
  // the class's display function, 
  // displays the various shapes block by block
  void display(){
    strokeWeight(3);
    stroke(80);
    fill(150);
    
    if (whatShape >= 0 && whatShape <= 1){ // T shape
      rect(position.x+120,position.y+50,40,40); // left piece
      rect(position.x+160,position.y+50,40,40); // middle piece
      rect(position.x+160,position.y+10,40,40); // top middle piece
      rect(position.x+200,position.y+50,40,40); // right piece
    }
    if (whatShape > 1 && whatShape <= 2){ // L shape
      rect(position.x+120,position.y+50,40,40); // left piece
      rect(position.x+160,position.y+50,40,40); // middle piece
      rect(position.x+200,position.y+50,40,40); // right piece
      rect(position.x+200,position.y+10,40,40); // top right piece
    }
    if (whatShape > 2 && whatShape <= 3){ // Backwards L shape
      rect(position.x+120,position.y+50,40,40); // left piece
      rect(position.x+160,position.y+50,40,40); // middle piece
      rect(position.x+200,position.y+50,40,40); // right piece
      rect(position.x+200,position.y+90,40,40); // bottom right piece
    }
    if (whatShape > 3 && whatShape <= 4){ // S shape
      rect(position.x+120,position.y+50,40,40); // left piece
      rect(position.x+160,position.y+50,40,40); // middle piece
      rect(position.x+160,position.y+10,40,40); // top middle piece
      rect(position.x+200,position.y+10,40,40); // top right piece
    }
    if (whatShape > 4 && whatShape <= 5){ // Backwards S shape
      rect(position.x+120,position.y+10,40,40); // top left piece
      rect(position.x+160,position.y+50,40,40); // middle piece
      rect(position.x+160,position.y+10,40,40); // top middle piece
      rect(position.x+200,position.y+50,40,40); // right piece
    }
    if (whatShape > 5 && whatShape <= 6){ // Line shape
      rect(position.x+80,position.y+50,40,40); // left piece
      rect(position.x+120,position.y+50,40,40); // left middle piece
      rect(position.x+160,position.y+50,40,40); // right middle piece
      rect(position.x+200,position.y+50,40,40); // right piece
    }
    if (whatShape > 6 && whatShape <= 7){ // Square shape
      rect(position.x+120,position.y+50,40,40); // top left piece
      rect(position.x+120,position.y+90,40,40); // bottom left piece
      rect(position.x+160,position.y+50,40,40); // top right piece
      rect(position.x+160,position.y+90,40,40); // bottom right piece
    }
    
  } 
  
  // this fall function keeps velocity consistent over shapes,
  // and makes sure the shape keeps falling until it reaches the bottom
  // before deleting it
  void fall(){
    position.y += velocity.y;
    
    if(position.y >= 850){
      float x = velocity.y;
      shapes.remove(0);
      shapes.add(new Shape(shapeAfter));
      shapes.get(0).velocity.y = x;
    }
  }
  
  //this function is called whenever the right arrow key
  // is pressed, and moves it 40 pixels to the right
  void moveRight(){
    // this if statement detects if the current shape is anything
    // other than the square, otherwise it changes up the parameters
    // that the square can move it, so it becomes flush with the 
    // side of the screen
    if (whatShape <= 6){
      if (position.x+240 < width){ // everything else
        position.x += go;
      }
    }else if (position.x+200 < width){ // the square portion
      position.x += go;
    }
  }
  
  void moveLeft(){
    // this if statement detects if the current shape is anything
    // other than the square or the line. If it is the square 
    // or the line, it tidies up the parameters so both can become flush
    // with the wall
    if (whatShape <= 5){
      if (position.x+120 > 0){ // everything else
        position.x -= go;
      }
    }else if(whatShape > 6 || whatShape <= 7) { // square portion
      if (position.x+120 > 0){
        position.x -= go;
      }
    }else{
      if (position.x+80 > 0){ // line portion
        position.x -= go;
      }
    }
  }
}

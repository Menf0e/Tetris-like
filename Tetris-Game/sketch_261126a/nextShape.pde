class nextShape{
  
  float theShape; // this will hold what shape is coming next in the code
  
  // the constructor takes the next shape in line and feeds it to the variable in this class
  nextShape(float whatDisplay){
    theShape = whatDisplay;
  }
  
  void display(){
    noFill();
    strokeWeight(4);
    stroke(255);
    rect(316,0,80,80);
    
    if(theShape >= 0 && theShape < 1){
      fill(255);
      noStroke();
      rect(327,45,60,20);
      rect(347,25,20,20);
    }
    if(theShape > 1 && theShape < 2){
      fill(255);
      noStroke();
      rect(327,25,60,20);
    }
  }
}

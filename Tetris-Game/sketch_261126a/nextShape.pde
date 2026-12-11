class nextShape{
  
  float theShape; // this will hold what shape is coming next in the code
  
  // the constructor takes the next shape in line and feeds it to the variable in this class
  nextShape(float whatDisplay){
    theShape = whatDisplay;
  }
  
  // creates both the box that the shapes appear in, 
  // as well as the shapes themselves
  void display(){
    // this is the box the shapes appear in
    noFill();
    strokeWeight(4);
    stroke(255);
    rect(290,0,110,80);
    
    if(theShape >= 0 && theShape < 1){ // display for the t shape
      fill(255);
      noStroke();
      rect(327,45,60,20); // bottom of t
      rect(347,25,20,20); // top block of t
    }
    if(theShape > 1 && theShape < 2){ // display for the l shape
      fill(255);
      noStroke();
      rect(327,45,60,20); // bottom of l
      rect(367,25,20,20); // top lip of l
    }
    if(theShape > 2 && theShape < 3){ // display for the backwards l shape
      fill(255);
      noStroke();
      rect(327,25,60,20); // top of l
      rect(367,45,20,20); // bottom lip of l
    }
    if(theShape > 3 && theShape < 4){ // display for the s shape
      fill(255);
      noStroke();
      rect(327,45,40,20); // bottom of s
      rect(347,25,40,20); // top of s
    }
    if(theShape > 4 && theShape < 5){ // display for the backwards s shape
      fill(255);
      noStroke();
      rect(327,25,40,20); // top of s
      rect(347,45,40,20); // bottom of s
    }
    if(theShape > 5 && theShape < 6){ // display for the line shape
      fill(255);
      noStroke();
      rect(311,45,80,20); // the line
    }
    if(theShape > 6 && theShape < 7){ // display for the squareshape
      fill(255);
      noStroke();
      rect(330,25,40,40); // the square
    }
  }
}

// global variables here at the top, including my arraylist for the shapes,
// the timer's variables, the display screen object, the token object, 
// as well as the game end object

ArrayList<Shape> shapes = new ArrayList<Shape>();
int timeUp = 360;
int timer = 0;
int gameOverTime = 3600;
int timerForGameOver = 0;
nextShape screen;

Token coin = new Token();
Game_End gameState = new Game_End();

// sets the screen size to 400 by 850 pixels, and adds in a random shape from 0-7
void setup(){
  size(400,850);
  background(0);
  shapes.add(new Shape(7));
}

// draws indefinitely
void draw(){
  background(0); // makes the bg black
  
  // declares and initializes an object named s that is 
  // equal to the position 0 in the shapes arraylist
  Shape s = shapes.get(0);
  
  // takes the variable which decides which shape comes 
  // after the initial shape in the shape class,
  // and passes it to the nextShape constructor
  screen = new nextShape(s.shapeAfter);
  screen.display(); // calls the screen object's display function
  
  // calls the coin object's display function
  coin.display();
  
  // calls the s object's display and fall function
  s.display();
  s.fall();
  
  // calls the coin object's collect function to detect if a shape hits a coin
  coin.collect(s.position.x,s.position.y,s.whatShape);
  
  // a timer that every 5 seconds increases the 
  // velocity of the s object by the acceleration
  timer ++;
  
  if(timer == timeUp){
    s.velocity.add(s.acceleration);
    timer = 0;
  }
  
  if(coin.tokens >= 30){
    timerForGameOver = 0;
    frameRate(0.5);
    coin.tokens = gameState.gameWon();
    frameRate(60);
    s.velocity.y = 2;
    s.position.x = 0;
    s.position.y = 0;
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

// keyPressed function that detects when the left and right arrow keys
// are pressed so the current shape either moves left or right
void keyPressed(){
    if(keyCode == RIGHT){
      shapes.get(0).moveRight();
    }
    if(keyCode == LEFT){
      shapes.get(0).moveLeft();
    }
}

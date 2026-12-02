class Bullet extends Floater {
  protected double rotSpeed;
  public Bullet(Spaceship bob) {
    rotSpeed = 1;
    myCenterX = bob.getXposition();
    myCenterY = bob.getYposition();
    myXspeed = bob.getXspeed();
    myYspeed = bob.getYspeed();
    myPointDirection = bob.getDirection();
    accelerate(6);
  }
  
  
  public void move() {
    turn(rotSpeed);
    super.move();
  }
  
  public void setY(int y) {
    myCenterY = y;
  }
  
  public void setDirection(double d) {
    myPointDirection = d;
  }
  
 public double getXposition() { return myCenterX; }
public double getYposition() { return myCenterY; }
  
  
  public void show ()  //Draws the floater at the current position  
  {             
    fill(0,255,0);   
    stroke(0,255,0);    
    
    //translate the (x,y) center of the ship to the correct position
    //translate((float)myCenterX, (float)myCenterY);

    //convert degrees to radians for rotate()     
   // float dRadians = (float)(myPointDirection*(Math.PI/180));
    
    //rotate so that the polygon will be drawn in the correct direction
  //  rotate(dRadians);
    
    //draw the polygon
    ellipse((float)getXposition(), (float)getYposition(), 3, 3);

    //"unrotate" and "untranslate" in reverse order
  //  rotate(-1*dRadians);
   // translate(-1*(float)myCenterX, -1*(float)myCenterY);
  }
}


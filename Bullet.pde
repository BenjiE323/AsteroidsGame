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
    myCenterX += myXspeed;    
    myCenterY += myYspeed; 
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
    ellipse((float)getXposition(), (float)getYposition(), 3, 3);
  }
}


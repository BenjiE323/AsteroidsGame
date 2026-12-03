//your variable declarations here
int Score = 0;
int Health = 120;
Spaceship bob = new Spaceship();
Star [] night = new Star[1200];
ArrayList <Asteroid> jim = new ArrayList <Asteroid>();
ArrayList <AsteroidA> keith = new ArrayList <AsteroidA>();
ArrayList <Asteroid3> ben = new ArrayList <Asteroid3>();
ArrayList <Asteroid4> body = new ArrayList <Asteroid4>();
ArrayList <AsteroidB> robin = new ArrayList <AsteroidB>();
ArrayList <AsteroidGold> goldy = new ArrayList <AsteroidGold>();
ArrayList <Bullet> shots = new ArrayList <Bullet>();

public void setup() 
{
  size(1500,800);
  for ( int i=0; i < night.length; i ++ ) {
    night[i] = new Star();
  }
 for ( int a = 0; a < 2; a++ ) {
    jim.add(new Asteroid());
}
 for ( int a = 0; a < 1; a ++ ) {
   goldy.add(new AsteroidGold());
 }
 for ( int i =0; i < 2; i ++ ) {
   keith.add(new AsteroidA());
 }
  for ( int i =0; i < 3; i ++) {
    ben.add(new Asteroid3());
  }
  for ( int i =0; i < 3; i ++) {
    body.add(new Asteroid4());
  }
  for ( int i =0; i < 6; i ++ ) {
    robin.add(new AsteroidB());
  }
}
public void draw() 
{
  background(0);
  for ( int i=0; i < night.length; i ++ ) {  
  night[i].show();
  }
  
 for ( int i = 0; i < goldy.size(); i ++) {
   goldy.get(i).show();
   goldy.get(i).move();
   
   if (dist((float)bob.getXposition(), (float)bob.getYposition(), (float)goldy.get(i).getXposition(), (float)goldy.get(i).getYposition()) < 30) {
    goldy.remove(i);
    goldy.add(new AsteroidGold());
    i--;
    Score += 100;
    Health += 20;
    continue;
    
 }
 
 for ( int s = 0; s < shots.size(); s ++ ) {
   if ( dist((float)shots.get(s).getXposition(), (float)shots.get(s).getYposition(), (float)goldy.get(i).getXposition(), (float)goldy.get(i).getYposition()) < 30) {
     shots.remove(s);
     goldy.set(i, new AsteroidGold());
     Score += 100;
     break;
   }
 }
 }//end goldy def
 
for ( int a = 0; a < jim.size(); a ++) {
  jim.get(a).show();
  jim.get(a).move();
  
  if (dist((float)bob.getXposition(), (float)bob.getYposition(), (float)jim.get(a).getXposition(), (float)jim.get(a).getYposition()) < 30) {
    jim.remove(a);
    jim.add(new Asteroid());
    a--;
    Score = Score -20;
    Health -= 40;
    continue;
  }
  
  for ( int s = 0; s < shots.size(); s ++ ) {
    if ( dist((float)shots.get(s).getXposition(), (float)shots.get(s).getYposition(), (float)jim.get(a).getXposition(), (float)jim.get(a).getYposition()) < 30) {
     shots.remove(s);
     jim.set(a, new Asteroid());
     break;
   }
  }
}//end jim def

for ( int i = 0; i < keith.size(); i ++ ) {
  keith.get(i).show();
  keith.get(i).move();
  
  if (dist((float)bob.getXposition(), (float)bob.getYposition(), (float)keith.get(i).getXposition(), (float)keith.get(i).getYposition()) < 30) {
    keith.remove(i);
    keith.add(new AsteroidA());
    i--;
    Score = Score - 20;
    Health -= 40;
    continue;
  }
  
  for ( int s = 0; s < shots.size(); s ++ ) {
    if ( dist((float)shots.get(s).getXposition(), (float)shots.get(s).getYposition(), (float)keith.get(i).getXposition(), (float)keith.get(i).getYposition()) < 30) {
     shots.remove(s);
     keith.set(i, new AsteroidA());
     Score += 100;
     break;
   }
  }
  }//end keith def

  for ( int i =0; i < ben.size(); i ++) {
 ben.get(i).show();
  ben.get(i).move();  
  
   if (dist((float)bob.getXposition(), (float)bob.getYposition(), (float)ben.get(i).getXposition(), (float)ben.get(i).getYposition()) < 30) {
    ben.remove(i);
    ben.add(new Asteroid3());
    i--;
    Score = Score - 20;
    Health -= 40;
    continue;
  }
  
  for ( int s = 0; s < shots.size(); s ++ ) {
    if ( dist((float)shots.get(s).getXposition(), (float)shots.get(s).getYposition(), (float)ben.get(i).getXposition(), (float)ben.get(i).getYposition()) < 30) {
     shots.remove(s);
     ben.set(i, new Asteroid3());
     break;
   }
  }
  }//end ben def
  
  for ( int i = 0; i < body.size(); i ++) {
 body.get(i).show();
  body.get(i).move();
  
   if (dist((float)bob.getXposition(), (float)bob.getYposition(), (float)body.get(i).getXposition(), (float)body.get(i).getYposition()) < 30) {
    body.remove(i);
    body.add(new Asteroid4());
    i--;
    Score = Score - 20;
    Health -= 40;
    continue;
  }
  
  for ( int s = 0; s < shots.size(); s ++ ) {
    if ( dist((float)shots.get(s).getXposition(), (float)shots.get(s).getYposition(), (float)body.get(i).getXposition(), (float)body.get(i).getYposition()) < 30) {
     shots.remove(s);
     body.set(i, new Asteroid4());
     break;
   }
  }
  }//end body def
  
  for ( int i = 0; i < robin.size(); i ++) {
    robin.get(i).show();
    robin.get(i).move(); 
    
     if (dist((float)bob.getXposition(), (float)bob.getYposition(), (float)robin.get(i).getXposition(), (float)robin.get(i).getYposition()) < 30) {
    robin.remove(i);
    robin.add(new AsteroidB());
    i--;
    Score = Score - 20;
    Health -= 40;
    continue;
  }
  
  for ( int s = 0; s < shots.size(); s ++ ) {
    if ( dist((float)shots.get(s).getXposition(), (float)shots.get(s).getYposition(), (float)robin.get(i).getXposition(), (float)robin.get(i).getYposition()) < 30) {
     shots.remove(s);
     robin.set(i, new AsteroidB());
     break;
   }
  }
  }//end robin def 




for ( int i = 0; i < shots.size(); i ++ ) {
  shots.get(i).move();
  shots.get(i).show();
}

bob.move();
  bob.show();
  
  fill(255);
  rect(550, 30, 370, 30);
  fill(0);
  textSize(20);
  text("Your Score  = ", 580, 52);
  text(Score, 695, 52);
  text("Health  = ", 770, 52);
  text(Health, 850, 52);
  
   if(accelerating){bob.accelerate(.125);}
  if(turningLeft){bob.turn(-5);}
  if(turningRight){bob.turn(5);}
  if(shooting){ shots.add(new Bullet(bob));}
  if(breaking){bob.accelerate(-.125);}
  //        
  
  if ( Health <= 0 ) {
    textSize(300);
    fill(255,0,0);
    text("GAME OVER", 10, 450);
  noLoop();
}

  if ( Score >= 1000 ) {
    fill(0,255,0);
    textSize(300);
    text("YOU WIN", 200, 450);
  noLoop();
  }

}//end draw

public boolean accelerating,turningLeft,turningRight, shooting, breaking;
public void keyPressed() {
  if (key == 'w' || key == 'W') { accelerating = true; }
  if (key == 'a' || key == 'A') { turningLeft = true; }
  if (key == 'd' || key == 'D') { turningRight = true; }
  if (key == ' '){shooting = true;}
  if (key == 's' || key == 'S') { breaking = true; }
  if (key == 'h' || key == 'H') {
    accelerating = false;
    turningLeft = false;
    turningRight = false;
    bob.myCenterX=(float)Math.random()*width;
    bob.myCenterY=(float)Math.random()*height;
    bob.myXspeed = 0;
    bob.myYspeed = 0;
    bob.myPointDirection = Math.random()*360;
  }
}

public void keyReleased() {
  if (key == 'w' || key == 'W') { accelerating = false; }
  if (key == 'a' || key == 'A') { turningLeft = false; }
  if (key == 'd' || key == 'D') { turningRight = false; }
  if (key == 's' || key == 'S') { breaking = false; }
  if (key == ' '){shooting = false;}
}

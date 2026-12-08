class Bullet extends Floater {
  Bullet(Spaceship Spaceship) {
    myCenterX = Spaceship.getX();
    myCenterY = Spaceship.getY();
    myXspeed = Spaceship.getSpeedX();
    myYspeed = Spaceship.getSpeedY();
    myPointDirection = Spaceship.getmyPointDirection();
    accelerate(6.0);  
  }
  
   public double getX(){
    return myCenterX;
  }
  public double getY(){
    return myCenterY;
  }

  public void show() {
    fill(255, 0, 0);
    noStroke();
    ellipse((float)myCenterX, (float)myCenterY, 6, 6);
  }
}

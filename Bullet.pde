class Bullet extends Floater {
  Bullet(Spaceship) {
    myCenterX = Spaceship.getX();
    myCenterY = Spaceship.getY();
    myXspeed = Spaceship.getXspeed();
    myYspeed = Spaceship.getYspeed();
    myPointDirection = Spaceship.getPointDirection();
    accelerate(6.0);  
  }

  public void show() {
    fill(255, 255, 0);
    noStroke();
    ellipse((float)myCenterX, (float)myCenterY, 6, 6);
  }
}


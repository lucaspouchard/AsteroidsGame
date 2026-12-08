class Bullet extends Floater {
  Bullet(Spaceship theShip) {
    myCenterX = theShip.getX();
    myCenterY = theShip.getY();
    myXspeed = theShip.getXspeed();
    myYspeed = theShip.getYspeed();
    myPointDirection = theShip.getPointDirection();
    accelerate(6.0);   // push so it moves faster than the ship
  }

  public void show() {
    fill(255, 255, 0);
    noStroke();
    ellipse((float)myCenterX, (float)myCenterY, 6, 6);
  }
}


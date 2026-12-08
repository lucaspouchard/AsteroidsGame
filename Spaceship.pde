class Spaceship extends Floater
{
  public Spaceship()
  {
    corners = 3;

    xCorners = new int[3];
    yCorners = new int[3];

    xCorners[0] = 15;
    xCorners[1] = -10;
    xCorners[2] = -10;

    yCorners[0] = 0;
    yCorners[1] = -10;
    yCorners[2] = 10;

    myColor = color(255);

    myCenterX = width / 2;
    myCenterY = height / 2;

    myXspeed = 0;
    myYspeed = 0;

    myPointDirection = 0;
  }

  public void hyperspace()
  {
    myCenterX = (int)(Math.random() * width);
    myCenterY = (int)(Math.random() * height);

    myXspeed = 0;
    myYspeed = 0;

    myPointDirection = Math.random() * 360;
  }
  public double getX(){
    return myCenterX;
  }
  public double getY(){
    return myCenterY;
  }
    public double getSpeedX(){
    return myXspeed;
  
  }
   public double getSpeedY(){
    return myYspeed;
  
  }
   public double getmyPointDirection(){
    return myPointDirection;
  
  }
}

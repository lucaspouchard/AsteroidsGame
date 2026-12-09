class Asteroid extends Floater
{
  private double myTurnSpeed;

  public Asteroid()
  {
    corners = 10;

    xCorners = new int[corners];
    yCorners = new int[corners];

    for (int i = 0; i < corners; i++)
    {
      xCorners[i] = (int)random(-25, 25);
      yCorners[i] = (int)random(-25, 25);
    }

    myColor = color(255);

    myCenterX = random(width);
    myCenterY = random(height);

    myXspeed = random(-2, 2);
    myYspeed = random(-2, 2);

    myPointDirection = random(360);

    myTurnSpeed = random(0.5, 2);

    if (random(1) < 0.5)
    {
      myTurnSpeed = -myTurnSpeed;
    }
  }

  public void move()
  {
    turn(myTurnSpeed);

    myCenterX += myXspeed;
    myCenterY += myYspeed;

    if (myCenterX > width)
    {
      myCenterX = 0;
    }

    if (myCenterX < 0)
    {
      myCenterX = width;
    }

    if (myCenterY > height)
    {
      myCenterY = 0;
    }

    if (myCenterY < 0)
    {
      myCenterY = height;
    }
  }

  public double getCenterX()
  {
    return myCenterX;
  }

  public double getCenterY()
  {
    return myCenterY;
  }
}



 void createAsteroids()
{
  for (int i = 0; i < 5; i++)
  {
    asteroids.add(new Asteroid());
  }
}



void updateAsteroids()
{
  for (int i = asteroids.size() - 1; i >= 0; i--)
  {
    Asteroid a = asteroids.get(i);

    float distance = dist(
      (float)myShip.myCenterX, 
      (float)myShip.myCenterY, 
      (float)a.getCenterX(), 
      (float)a.getCenterY()
      );


    if (distance < 20)
    {
      asteroids.remove(i);
    } else
    {
      a.move();
      a.show();
    }

    for (int j = bullets.size()-1; j>-1; j-- ) {
      distance = dist(
        (float)bullets.get(j).getX(), 
        (float)bullets.get(j).getY(), 
        (float)a.getCenterX(), 
        (float)a.getCenterY()
        );

      if (distance < 20)
      {
        asteroids.remove(i);
      }
    }
  }
}

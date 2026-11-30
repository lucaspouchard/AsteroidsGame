Spaceship myShip;
Star[] stars;
ArrayList<Asteroid> asteroids = new ArrayList<Asteroid>();

void setup()
{
  size(800, 600);

  myShip = new Spaceship();

  createAsteroids();

  stars = new Star[100];

  for (int i = 0; i < stars.length; i++)
  {
    stars[i] = new Star();
  }
}

void draw()
{
  background(0);

  for (int i = 0; i < stars.length; i++)
  {
    stars[i].show();
  }

  myShip.show();
  myShip.move();

  updateAsteroids();
}

void keyPressed()
{
  if (keyCode == LEFT)
  {
    myShip.turn(-5);
  }
  else if (keyCode == RIGHT)
  {
    myShip.turn(5);
  }

  if (keyCode == UP)
  {
    myShip.accelerate(0.2);
  }

  if (key == ' ')
  {
    myShip.hyperspace();
  }
}


// ASTEROID CLASS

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


// CREATE AND UPDATE ASTEROIDS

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
    }
    else
    {
      a.move();
      a.show();
    }
  }
}

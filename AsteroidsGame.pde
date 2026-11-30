
Spaceship myShip;
Star[] stars;
ArrayList <Asteroid> asteroids = new ArrayList<>();
public void setup()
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

public void draw()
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
public void createAsteroids()
{
  for (int i = 0; i < 5; i++)
  {
    asteroids.add(new Asteroid());
  }
}


public void updateAsteroids()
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

public void keyPressed()
{
  if (keyCode == LEFT)
  {
    myShip.turn(-5);
  }
  else if (keyCode == RIGHT)
  {
    myShip.turn(5);
  }
  else if (keyCode == UP)
  {
    myShip.accelerate(0.2);
  }
  else if (key == ' ')
  {
    myShip.hyperspace();
  }
}

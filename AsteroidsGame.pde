
Spaceship myShip;
Star[] stars;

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

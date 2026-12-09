Spaceship myShip;
Star[] stars;
ArrayList<Asteroid> asteroids = new ArrayList<Asteroid>();
ArrayList <Bullet> bullets = new ArrayList <Bullet>();
void setup()
{
  size(800, 600);

  myShip = new Spaceship();

 void createAsteroids()
{
  for (int i = 0; i < 5; i++)
  {
    asteroids.add(new Asteroid());
  }
}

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
  
  for (int i = 0; i < bullets.size(); i++) {
    bullets.get(i).move();
    bullets.get(i).show();
  }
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
 
  if (key == 'e') {               
    bullets.add(new Bullet(myShip));  
  }

}




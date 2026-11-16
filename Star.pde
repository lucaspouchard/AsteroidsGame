
class Star
{

  private int x;
  private int y;


  public Star()
  {
    x = (int)(Math.random() * width);
    y = (int)(Math.random() * height);
  }

 
  public void show()
  {
    stroke(255);
    strokeWeight(2);
    point(x, y);
  }
}

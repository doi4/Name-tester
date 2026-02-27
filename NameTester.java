/* NameTester.java is a 'driver' to test class Name.
 * Begun by: Prof. Adams, for CS 214 at Calvin College.
 * Student:
 * Date:
 ************************************************************/

public class NameTester  
{
  public static void main(String[] args)
  {
    Name aName = new Name("John", "Paul", "Jones");

    assert aName.getFirst().equals("John") ;
    assert aName.getMiddle().equals("Paul") ;
    assert aName.getLast().equals("Jones") ;

    System.out.println(aName);
    assert aName.toString().equals("John Paul Jones");

    aName.setFirst("George");
    assert aName.getFirst().equals("George");

    aName.setMiddle("Harold");
    assert aName.getMiddle().equals("Harold");

    aName.setLast("Harrison");
    assert aName.getLast().equals("Harrison");

    Name aName2 = new Name("John", "Paul", "Jones");
    assert aName2.lmfi().equals("Jones, John Paul.");

    System.out.println("All tests passed!");
  }
}

class Name{
  private String myFirst,
                  myMiddle,
                  myLast;
  public Name(String first, String middle, String last){
      myFirst = first;
      myMiddle = middle;
      myLast = last;
  }

  public String getFirst(){
      return myFirst;
  }

  public String getMiddle(){
      return myMiddle;
  }

  public String getLast(){
      return myLast;
  }

  public String lmfi(){
    return myLast + ", " + myFirst + " " + myMiddle + ".";
  }
  public String toString(){
    return myFirst + ' ' + myMiddle + ' ' + myLast;
  }

  public void print() {
    System.out.println(toString());
  }

  // mutator functions

  public void read(Scanner in) {
    myFirst = in.next();
    myMiddle = in.next();
    myLast = in.next();
  }

  public void read() {
    read(new Scanner(System.in));
  }

  public void setFirst(String aFirst) {
    myFirst = aFirst;
  }

  public void setMiddle(String aMiddle) {
    myMiddle = aMiddle;
  }

  public void setLast(String aLast) {
    myLast = aLast;
  }
}

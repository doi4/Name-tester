-- namer.adb "test-drives" the Name type.
-- Begun by: Prof. Adams, CS 214 at Calvin College.
-- Completed by:
-- Date:
----------------------------------------------

with Ada.Text_IO; use Ada.Text_IO;

procedure name_tester is

NAME_SIZE : constant Integer := 8;

   type Name is
      record
         MyFirst  : String (1 .. NAME_SIZE);
         MyMiddle : String (1 .. NAME_SIZE);
         MyLast   : String (1 .. NAME_SIZE);
      end record;

   aName : Name;


  ----------------------------------------------
  -- Init initializes a Name variable          -
  -- Receive: theName, the Name variable;      -
  --          First, the first name;           -
  --          Middle, the middle name;         -
  --          Last, the last name.             -
  -- Return: theName, its fields set to First, -
  --               Middle, and Last.           -
  ----------------------------------------------

   procedure Init (TheName : out Name; First, Middle, Last : in String) is
      begin
         TheName.MyFirst  := First;
         TheName.MyMiddle := Middle;
         TheName.MyLast   := Last;
      end Init;


  ----------------------------------------------
  -- getFirst(Name) retrieves Name.myFirst        -
  -- Receive: theName, a Name.                 -
  -- PRE: theName has been initialized.        -
  -- Return: theName.myFirst.                  -
  ----------------------------------------------

   function getFirst(TheName : in Name) return String is
   begin
      return TheName.MyFirst;
   end getFirst;

   function getMiddle(TheName : in Name) return String is
   begin
      return TheName.MyMiddle;
   end getMiddle;

   function getLast(TheName : in Name) return String is
   begin
      return TheName.MyLast;
   end getLast;

   ----------------------------------------------
   -- Read() Functions
   ----------------------------------------------

   procedure Read(TheName : out Name) is 
   begin
      Ada.Text_IO.Get(TheName.MyFirst);
      Ada.Text_IO.Get(TheName.MyMiddle);
      Ada.Text_IO.Get(TheName.MyLast);
   end Read;



  ----------------------------------------------
  -- setFirst(Name) sets Name.myFirst        -
  -- Receive: theName, a Name.                 -
  --          First, the first name.           -
  -- PRE: theName has been initialized.        -
  -- Return: theName, with myFirst set to First.-
  ----------------------------------------------

  function setFirst(TheName : in Name; First : in String) return Name is
      updated : Name := TheName;
  begin
      updated.MyFirst := First;
      return updated;
  end setFirst;

    function setMiddle(TheName : in Name; Middle : in String) return Name is
      updated : Name := TheName;
  begin
      updated.MyMiddle := Middle;
      return updated;
  end setMiddle;

    function setLast(TheName : in Name; Last : in String) return Name is
      updated : Name := TheName;
  begin
      Updated.MyLast := Last;
      return updated;
  end setlast;

  -----------------------------------------------
  -- getFullName(Name) retrieves Name as a String  -
  -- Receive: theName, a Name.                  -
  -- PRE: theName has been initialized.         -
  -- Return: a String representation of theName -
  -----------------------------------------------

  function getFullName (TheName : in Name) return String is
   begin
      return TheName.MyFirst & " " & TheName.MyMiddle & " " & TheName.MyLast;
   end getFullName;

  ----------------------------------------------
  -- Put(Name) displays a Name value.          -
  -- PRE: theName has been initialized.        -
  -- Receive: theName, a Name.                 -
  -- Output: theName, to the screen.           -
  ----------------------------------------------

   procedure Put (TheName : in Name) is
   begin
      Put(getFullName (TheName));
   end Put;


   function lfmi(TheName : in Name) return String is
      begin
      return TheName.Mylast & ", " & TheName.MyFirst & " " & TheName.MyMiddle & ".";
   end lfmi;


begin
   Init(aName, "John    ", "Paul    ", "Jones   ");

   pragma Assert( getFirst(aName) = "John    ", "getFirst() failed");
   pragma Assert( getMiddle(aName) = "Paul    ", "getMiddle() failed");
   pragma Assert( getLast(aName) = "Jones   ", "getLast() failed");
   pragma Assert( getFullName(aName) = "John     Paul     Jones   ", 
                   "getFullName() failed");

   aName := setFirst(aName, "George  ");
   pragma Assert( getFirst(aName) = "George  ", "setFirst() failed");

   aName := setMiddle(aName, "Harold  ");
   pragma Assert( getMiddle(aName) = "Harold  ", "setMiddle() failed");

   aName := setLast(aName, "Harrison");
   pragma Assert( getLast(aName) = "Harrison", "setLast() failed");

   Init(aName, "John    ", "Paul    ", "Jones   ");
   pragma Assert( lfmi(aName) = "Jones   , John     Paul    .", "lfmi() failed");

   Put(aName); New_line;
   Put("All tests passed!"); New_line;

end name_tester;
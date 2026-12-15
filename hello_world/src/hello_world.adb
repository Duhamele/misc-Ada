with Ada.Text_Io;
with Ada.Command_Line;
procedure Hello_World is
   IArg : Natural:=1;
   TextHelp : constant String:="Hello_World:";
   Personne : String(1..100):=(others => ' ');
   Longueur : Natural :=0;
begin
   while IArg<=Ada.Command_Line.Argument_Count loop
      if Ada.Command_Line.Argument(IArg)="--help" then
         Ada.Text_IO.Put_Line (TextHelp);   
         return;
      end if;
      if Ada.Command_Line.Argument(IArg)="--personne" then
         IArg:=IArg+1;
         if IArg<=Ada.Command_Line.Argument_Count then
            declare
               Nom : constant String :=
                  Ada.Command_Line.Argument(IArg);
            begin
               Longueur := Natural'Min(Nom'Length, Personne'Length);
               Personne(1..Longueur) := Nom(1..Longueur);
            end;
            else 
               Ada.Text_IO.Put_Line (TextHelp);
               null;        
         end if;
      end if;
      IArg:=IArg+1;
   end loop;
   if Longueur=0 then
      Ada.Text_Io.Put_Line("Hello World");
      else
      Ada.Text_IO.Put ("Hello ");   
      Ada.Text_IO.Put_Line ( Personne);
   end if;
   null;
end Hello_World;

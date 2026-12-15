

with lib_count_voyelle;
with Lib_Display; 
with Ada.Text_Io ;
with Ada.Command_Line;
procedure Count_Voyelle is
   package IO renames Ada.Text_IO;
   package CL renames Ada.Command_Line;
   
   TextHelp: constant String :="";
   ArgVersion: constant String :="--version";
   ArgHelp: constant String :="--help";
   Sum:Natural:=0;
begin
   if CL.Argument_Count=0 then
      Lib_Display.PrintNoneArgument;
      return;
   end if;
   if CL.Argument (1)=ArgHelp then
      Lib_Display.PrintHelp;
      return;
      end if;
   if CL.Argument (1)=ArgVersion then
      Lib_Display.PrintVersion;
      return;
      end if;
   for I in Integer range 1..CL.Argument_Count loop
      Sum:=Sum+lib_count_voyelle.Count_Voyelle(CL.Argument(I));
   end loop;
   IO.Put_Line (Natural'Image(Sum));

   null;
end Count_Voyelle;

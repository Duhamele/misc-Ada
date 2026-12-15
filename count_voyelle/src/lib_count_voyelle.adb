package body Lib_Count_Voyelle is
   
   function Is_Voyelle (Lettre: in Character) return Boolean is
   begin
      if Lettre='a' or Lettre='A' or Lettre='e' or Lettre='E' or Lettre='i' or Lettre='I' or Lettre='o' or Lettre='O' or Lettre='u' or Lettre='U' or Lettre='y' or Lettre='Y' then
         return True;
      end if;
      return False;
      
   end Is_Voyelle;

   function Count_Voyelle(Val: in String) return Natural is
      Sum: Natural :=0;
   begin
      for Lettre in Val'Range loop
         if Is_Voyelle(Val(Lettre)) then
            Sum:=Sum+1;
         end if;
         end loop;
   return Sum;
   end Count_Voyelle;
   
   
end Lib_Count_Voyelle;
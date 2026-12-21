Package log_pkg is

function log2 (x : positive) return natural;
end package log_pkg;



Package body log_pkg is

-- this would round down, e.g. log2(10) = 3, but we need rounding up!
function log2_round_down (x : positive) return natural is 
       begin
         if x <= 1 then
           return 0;
         else
           return log2_round_down (x / 2) + 1;
         end if;
       end function log2_round_down;


function log2 (x : positive) return natural is
 begin
   if x=0 then 
    return 0; 
   else
    return log2_round_down(x-1) +1; 
   end if; 
end function log2;



end package body log_pkg;



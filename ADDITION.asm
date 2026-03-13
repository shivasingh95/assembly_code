data segment 
    
  A DW 1234H
  
  B DW 5678H 
  SUM DW ?
  CARRY DB 00H
  
  
  
 data ends  

CODE SEGMENT 
    
    ASSUME DS : DATA    , CS : CODE 
    
    START :
    MOV AX , DATA 
    MOV DS , AX   
    MOV SI , 0000H 
    
    MOV AX , A 
    ADD AX , B 
    JNC  SKIP
    INC CARRY  
   SKIP :  MOV SUM , AX 
   INT 03H 
     
   
   CODE ENDS
     END START 
     
   HLT 
    
  
    
        
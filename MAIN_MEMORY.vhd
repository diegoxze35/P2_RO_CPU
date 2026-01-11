LIBRARY ieee;
LIBRARY work;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;
USE work.instructions.ALL;

ENTITY MAIN_MEMORY IS
  PORT (
    clk : IN std_logic;
    addr : IN INTEGER RANGE 0 TO 255;
    dout : OUT std_logic_vector(15 DOWNTO 0)
  );
END ENTITY MAIN_MEMORY;

ARCHITECTURE Behavioral OF MAIN_MEMORY IS
  CONSTANT AX : std_logic_vector(7 downto 0) := x"00";
  CONSTANT BX : std_logic_vector(7 downto 0) := x"01";
  CONSTANT CX : std_logic_vector(7 downto 0) := x"02";
  CONSTANT DX : std_logic_vector(7 downto 0) := x"03";

  TYPE MEM IS ARRAY (0 TO 255) OF std_logic_vector(15 DOWNTO 0);
  
  CONSTANT main_memory : MEM := (
  	 0 => CAR_INM  & x"02", -- AX = 2
	 1 => MOV_REG  & BX,    -- BX = 2
    2 => CAR_INM  & std_logic_vector(to_unsigned(200, 8)),
	 3 => MOV_REG  & CX,
	 -- LOOP
	 4 => CAR_MEM  & CX,
	 5 => MOSTRAR  & "00000000",
	 6 => PAUSA    & std_logic_vector(to_unsigned(5, 8)),
	 ---------------------- ALU ----------------------------
	 7 => SUM      & BX, -- AX = AX + 2
	 8 => MOSTRAR  & "00000000",
	 9 => PAUSA    & std_logic_vector(to_unsigned(2, 8)),
	 10 => RES     & BX, -- AX = AX - 2
	 11 => MOSTRAR & "00000000",
	 12 => PAUSA   & std_logic_vector(to_unsigned(2, 8)),
	 13 => MUL     & BX, -- AX = AX * 2
	 14 => MOSTRAR & "00000000",
	 15 => PAUSA   & std_logic_vector(to_unsigned(2, 8)),
	 16 => DIV     & BX, -- AX = AX / 2
	 17 => MOSTRAR & "00000000",
	 18 => PAUSA   & std_logic_vector(to_unsigned(2, 8)),
	 ---------------------- ALU --------------------------
	 21 => MOV_ACU & CX,
	 22 => SUM_INM & x"01",
	 23 => MOV_REG & CX,
	 24 => CMP_INM & std_logic_vector(to_unsigned(208, 8)),
	 25 => SI_MNI  & std_logic_vector(to_unsigned(4, 8)) ,
	 26 => PARAR   & x"FF",

	 -- Variables
	 200 => std_logic_vector(to_unsigned(120, 16)), -- W = 120
	 201 => std_logic_vector(to_signed(-12, 16)), -- X = -12
    202 => std_logic_vector(to_unsigned(6, 16)),   -- Y = 6
	 203 => std_logic_vector(to_unsigned(200, 16)), -- Z = 200
	 204 => std_logic_vector(to_signed(-10, 16)),  -- M = -10
	 205 => std_logic_vector(to_unsigned(2, 16)),   -- N = 2
	 206 => std_logic_vector(to_unsigned(40, 16)),  -- O = 40
	 207 => std_logic_vector(to_unsigned(90, 16)),  -- P = 90
	 208 => std_logic_vector(to_signed(-8, 16)),  -- Q = -8


    OTHERS => PARAR & x"FF"
  );

BEGIN
  PROCESS (clk)
  BEGIN
    IF rising_edge(clk) THEN
      dout <= main_memory(addr);
    END IF;
  END PROCESS;
END ARCHITECTURE Behavioral;
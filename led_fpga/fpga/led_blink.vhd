----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    18:59:52 11/27/2026 
-- Design Name: 
-- Module Name:    led_blink - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity led_blink is
    Port (
        clk : in STD_LOGIC;
        led : out STD_LOGIC
    );
end led_blink;

architecture Behavioral of led_blink is

signal count : unsigned(25 downto 0) := (others => '0');
signal led_state : STD_LOGIC := '0';

begin

process(clk)
begin
    if rising_edge(clk) then
        if count = 49999999 then
            count <= (others => '0');
            led_state <= not led_state;
        else
            count <= count + 1;
        end if;
    end if;
end process;

led <= led_state;

end Behavioral;
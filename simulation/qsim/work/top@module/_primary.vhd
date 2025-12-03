library verilog;
use verilog.vl_types.all;
entity topModule is
    port(
        S               : out    vl_logic_vector(5 downto 0);
        A               : in     vl_logic_vector(2 downto 0)
    );
end topModule;

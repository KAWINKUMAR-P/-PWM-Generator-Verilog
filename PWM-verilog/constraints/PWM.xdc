##---------------------------------------------------------------------------
## Clock (100 MHz)
##---------------------------------------------------------------------------
set_property PACKAGE_PIN E3 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -add -name sys_clk_pin -period 10.000 -waveform {0 5} [get_ports clk]

##---------------------------------------------------------------------------
## Reset Button (BTNC)
##---------------------------------------------------------------------------
set_property PACKAGE_PIN U18 [get_ports rst]
set_property IOSTANDARD LVCMOS33 [get_ports rst]

##---------------------------------------------------------------------------
## Slide Switches
## SW0 -> switch[0]
## SW1 -> switch[1]
##---------------------------------------------------------------------------
set_property PACKAGE_PIN A8 [get_ports {switch[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {switch[0]}]

set_property PACKAGE_PIN C11 [get_ports {switch[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {switch[1]}]

##---------------------------------------------------------------------------
## LED Output
## LED0
##---------------------------------------------------------------------------
set_property PACKAGE_PIN H17 [get_ports led]
set_property IOSTANDARD LVCMOS33 [get_ports led]
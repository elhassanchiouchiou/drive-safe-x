set root [file dirname [file normalize [info script]]]
create_project DRIVE_SAFE_X [file join $root Vivado] -part xc7a100tcsg324-1
add_files [glob [file join $root FPGA *.v]]
add_files -fileset constrs_1 [file join $root FPGA contrainte.xdc]
set_property top drive_safe_top [current_fileset]
update_compile_order -fileset sources_1
puts "Project created. Run Generate Bitstream."

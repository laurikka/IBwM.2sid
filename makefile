all: ibwm.prg

ibwm.prg: main.s sid_header.s player.s musicdata.s scroller.txt screen.bin
		vasm6502_oldstyle -Fbin -cbm-prg -DSTANDALONE=1 -DCOMPRESSED=1 main.s -o ibwm.prg
#		vasm6502_oldstyle -Fbin -cbm-prg -DSTANDALONE=1 -DCOMPRESSED=0 main.s -o ibwm.prg
		vasm6502_oldstyle -Fbin -DSTANDALONE=0 -DCOMPRESSED=0 main.s -o ibwm.2sid
		bash exomizer.sh
#		sidplayfp ibwm.2sid
		denise ibwm_c.prg
#		retrodebugger ibwm.prg

screen.bin: screen.s
		vasm6502_oldstyle -Fbin screen.s -o screen.bin
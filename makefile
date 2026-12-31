all: ibwm.prg

ibwm.prg: main.s sid_header.s player.s musicdata.s scroller.txt screen.bin
		vasm6502_oldstyle -Fbin -cbm-prg -DSTANDALONE=1 -DCOMPRESSED=1 main.s -o ibwm.prg
#		vasm6502_oldstyle -Fbin -cbm-prg -DSTANDALONE=1 -DCOMPRESSED=0 main.s -o ibwm.prg
		vasm6502_oldstyle -Fbin sid_header.s -o IBwM_2SID.sid
		vasm6502_oldstyle -Fbin -cbm-prg -DSTANDALONE=0 -DCOMPRESSED=0 main.s -o ibwm_music.prg
		cat ibwm_music.prg >> IBwM_2SID.sid
		bash exomizer.sh
#		sidplayfp IBwM_2SID.sid
#		denise ibwm.prg
#		retrodebugger ibwm.prg

screen.bin: screen.s
		vasm6502_oldstyle -Fbin screen.s -o screen.bin
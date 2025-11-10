; Disassembly of /home/tator/wow.bin
; Disassembled Mon Nov 10 14:32:55 2025
; Using DiStella v3.02-SNAPSHOT
;
; Command Line: distella -pafs /home/tator/wow.bin 
;

      processor 6502
VSYNC   =  $00
VBLANK  =  $01
WSYNC   =  $02
NUSIZ0  =  $04
NUSIZ1  =  $05
COLUP0  =  $06
COLUP1  =  $07
COLUPF  =  $08
COLUBK  =  $09
CTRLPF  =  $0A
REFP0   =  $0B
REFP1   =  $0C
PF0     =  $0D
PF1     =  $0E
PF2     =  $0F
RESP0   =  $10
RESP1   =  $11
RESM0   =  $12
RESM1   =  $13
AUDC0   =  $15
AUDC1   =  $16
AUDF0   =  $17
AUDF1   =  $18
AUDV0   =  $19
AUDV1   =  $1A
GRP0    =  $1B
GRP1    =  $1C
ENAM0   =  $1D
ENAM1   =  $1E
HMP0    =  $20
HMP1    =  $21
HMM0    =  $22
HMM1    =  $23
HMOVE   =  $2A
HMCLR   =  $2B
CXCLR   =  $2C
CXM1P   =  $31
CXM0FB  =  $34
CXM1FB  =  $35
INPT4   =  $3C
SWCHA   =  $0280
SWCHB   =  $0282
INTIM   =  $0284
TIM8T   =  $0295
TIM64T  =  $0296

       ORG $F000

START:
LF000: CLD            ;2
       SEI            ;2
       LDX    #$00    ;2
       TXA            ;2
LF005: STA    VSYNC,X ;4
       INX            ;2
       BNE    LF005   ;2
       DEX            ;2
       TXS            ;2
LF00C: LDA    #$02    ;2
       STA    WSYNC   ;3
       STA    VBLANK  ;3
       LDA    #$2E    ;2
       STA    TIM64T  ;4
       INC    $80     ;5
       BNE    LF01D   ;2
       INC    $8E     ;5
LF01D: LDX    #$04    ;2
       LDA    #$80    ;2
LF021: STA    $E2,X   ;4
       DEX            ;2
       BPL    LF021   ;2
       LDA    $93     ;3
       BMI    LF030   ;2
       BEQ    LF030   ;2
       LDY    #$46    ;2
       BNE    LF03A   ;2
LF030: LDA    $8B     ;3
       BEQ    LF038   ;2
       LDY    #$2A    ;2
       BNE    LF03A   ;2
LF038: LDY    #$A8    ;2
LF03A: LDA    $8C     ;3
       ORA    $8D     ;3
       ORA    $D6     ;3
       ORA    $D7     ;3
       BNE    LF05A   ;2
       STA    $89     ;3
       NOP            ;2
       NOP            ;2
       TYA            ;2
       EOR    $8E     ;3
       AND    #$F6    ;2
       STA    $EE     ;3
       TAY            ;2
       LDA    $8E     ;3
       AND    #$F6    ;2
       STA    COLUBK  ;3
       LDA    #$01    ;2
       STA    $83     ;3
LF05A: STY    COLUPF  ;3
       LDA    #$00    ;2
       STA    $FA     ;3
       STA    $FB     ;3
       LDA    SWCHB   ;4
       TAY            ;2
       AND    #$01    ;2
       BNE    LF071   ;2
LF06A: STA    COLUBK  ;3
       STA    $83     ;3
       JMP    LF170   ;3
LF071: TYA            ;2
       AND    #$02    ;2
       BEQ    LF07E   ;2
       LDA    $82     ;3
       BEQ    LF08F   ;2
       DEC    $82     ;5
       BEQ    LF084   ;2
LF07E: LDA    #$01    ;2
       STA    $82     ;3
       BNE    LF08F   ;2
LF084: INC    $81     ;5
       LDA    $81     ;3
       AND    #$01    ;2
       STA    $81     ;3
       LSR            ;2
       BPL    LF06A   ;2
LF08F: LDA    $89     ;3
       BEQ    LF107   ;2
       LDX    #$80    ;2
       STX    $E7     ;3
       CMP    #$01    ;2
       BNE    LF09E   ;2
LF09B: JMP    LF183   ;3
LF09E: CMP    #$02    ;2
       BNE    LF0A5   ;2
       JMP    LF1D2   ;3
LF0A5: LDA    $CD     ;3
       CMP    $80     ;3
       BNE    LF0C7   ;2
       LDA    #$01    ;2
       STA    $89     ;3
       INC    $84     ;5
       STA    $E0     ;3
       STA    COLUBK  ;3
       LDA    $D6     ;3
       CMP    #$01    ;2
       BNE    LF0BD   ;2
       INC    $8C     ;5
LF0BD: LDA    $D7     ;3
       CMP    #$01    ;2
       BNE    LF09B   ;2
       INC    $8D     ;5
       BNE    LF09B   ;2
LF0C7: LDA    $94     ;3
       BEQ    LF0D4   ;2
       LDA    $80     ;3
       LSR            ;2
       STA    AUDF1   ;3
       LDA    #$0C    ;2
       BNE    LF0F6   ;2
LF0D4: LDA    $95     ;3
       BEQ    LF0E2   ;2
       LDA    $80     ;3
       STA    COLUBK  ;3
       STA    AUDF1   ;3
       LDA    #$01    ;2
       BNE    LF0F6   ;2
LF0E2: LDA    $93     ;3
       BEQ    LF0FE   ;2
       LDA    $80     ;3
       AND    #$01    ;2
       BNE    LF101   ;2
       LDA    $91     ;3
       BMI    LF0FE   ;2
       STA    AUDF1   ;3
       DEC    $91     ;5
       LDA    #$03    ;2
LF0F6: STA    AUDC1   ;3
       LDA    #$08    ;2
       STA    AUDV1   ;3
       BNE    LF101   ;2
LF0FE: JSR    LFCB6   ;6
LF101: JMP    LF32A   ;3
LF104: JMP    LF810   ;3
LF107: LDA    $8A     ;3
       BEQ    LF104   ;2
       LDX    #$05    ;2
       LDY    #$00    ;2
LF10F: LDA    $D0,X   ;4
       BMI    LF114   ;2
       INY            ;2
LF114: DEX            ;2
       BPL    LF10F   ;2
       CPY    $8A     ;3
       BCS    LF16D   ;2
       LDA    $96     ;3
       CMP    $97     ;3
       BEQ    LF123   ;2
       BCS    LF12D   ;2
LF123: CMP    $8A     ;3
       BEQ    LF133   ;2
       INC    $96     ;5
       LDA    #$02    ;2
       BNE    LF157   ;2
LF12D: INC    $97     ;5
       LDA    #$03    ;2
       BNE    LF157   ;2
LF133: LDA    $8A     ;3
       CMP    #$01    ;2
       BEQ    LF16D   ;2
       LDA    $93     ;3
       BMI    LF16D   ;2
       LDX    #$05    ;2
LF13F: LDA    $D0,X   ;4
       BPL    LF16D   ;2
       DEX            ;2
       BPL    LF13F   ;2
       LDA    #$01    ;2
       STA    $93     ;3
       LDA    #$08    ;2
       STA    $91     ;3
       LDX    $80     ;3
       BMI    LF153   ;2
       LSR            ;2
LF153: STA    $CC     ;3
       LDA    #$04    ;2
LF157: STA    $9A     ;3
       LDX    #$00    ;2
LF15B: LDA    $D0,X   ;4
       BMI    LF164   ;2
       INX            ;2
       CPX    #$06    ;2
       BNE    LF15B   ;2
LF164: LDA    $80     ;3
       JSR    LFD62   ;6
       LDA    $9A     ;3
       STA    $D0,X   ;4
LF16D: JMP    LF1F4   ;3
LF170: LDX    #$7C    ;2
LF172: STA    $83,X   ;4
       DEX            ;2
       BPL    LF172   ;2
       LDA    #$03    ;2
       STA    $8D     ;3
       LDX    $81     ;3
       BEQ    LF181   ;2
       STA    $8C     ;3
LF181: INC    $89     ;5
LF183: LDX    #$03    ;2
       LDA    $E0     ;3
       CMP    #$AD    ;2
       BEQ    LF1AB   ;2
LF18B: CMP    LFDEC,X ;4
       BCC    LF193   ;2
       DEX            ;2
       BPL    LF18B   ;2
LF193: LDA    LFDF0,X ;4
       INC    $E0     ;5
       STA    AUDF0   ;3
       STA    AUDF1   ;3
       LDA    #$0C    ;2
       STA    AUDC0   ;3
       LDA    #$04    ;2
       STA    AUDC1   ;3
       ASL            ;2
       STA    AUDV0   ;3
       STA    AUDV1   ;3
       BNE    LF1CF   ;2
LF1AB: JSR    LFCB6   ;6
       LDX    #$71    ;2
       LDA    #$00    ;2
LF1B2: STA    $8E,X   ;4
       DEX            ;2
       BPL    LF1B2   ;2
       LDA    $84     ;3
       LSR            ;2
       CMP    #$04    ;2
       BCC    LF1C0   ;2
       LDA    #$04    ;2
LF1C0: TAX            ;2
       LDA    LFFE4,X ;4
       STA    $8E     ;3
       LDA    LFFE9,X ;4
       STA    $90     ;3
       LDA    #$02    ;2
LF1CD: STA    $89     ;3
LF1CF: JMP    LF810   ;3
LF1D2: LDX    #$05    ;2
       LDA    #$F0    ;2
       STA    $E1     ;3
LF1D8: LDY    $80     ;3
       LDA    ($E0),Y ;5
       AND    #$3F    ;2
       JSR    LFD74   ;6
       INC    $D0,X   ;6
       INC    $E1     ;5
       DEX            ;2
       BPL    LF1D8   ;2
       LDA    $8A     ;3
       CMP    #$06    ;2
       BEQ    LF1F0   ;2
       INC    $8A     ;5
LF1F0: LDA    #$00    ;2
       BEQ    LF1CD   ;2
LF1F4: LDA    $80     ;3
       AND    #$01    ;2
       TAX            ;2
       LDA    CXM0FB  ;3
       BPL    LF200   ;2
       JSR    LFC99   ;6
LF200: LDA    CXM1FB  ;3
       BMI    LF20E   ;2
       LDA    $A7     ;3
       CMP    #$10    ;2
       BCC    LF20E   ;2
       CMP    #$94    ;2
       BCC    LF211   ;2
LF20E: JSR    LFCC0   ;6
LF211: LDA    #$00    ;2
       STA    $9A     ;3
       LDA    $9E,X   ;4
       BNE    LF21C   ;2
       JMP    LF2C1   ;3
LF21C: LDY    #$05    ;2
LF21E: LDA.wy $00D0,Y ;4
       BEQ    LF276   ;2
       LDA.wy $00C0,Y ;4
       BMI    LF276   ;2
       LDA.wy $00A8,Y ;4
       CMP    $A2,X   ;4
       BCC    LF276   ;2
       SBC    $A2,X   ;4
       CMP    #$10    ;2
       BCS    LF276   ;2
       LDA    $A0,X   ;4
       CMP.wy $00B0,Y ;4
       BEQ    LF23E   ;2
       BCC    LF276   ;2
LF23E: SBC.wy $00B0,Y ;4
       CMP    #$09    ;2
       BCS    LF276   ;2
       LDA    #$FF    ;2
       STA.wy $00C0,Y ;5
       STA.wy $00D8,Y ;5
       LDA    #$00    ;2
       STA.wy $00B8,Y ;5
       INC    $9A     ;5
       LDA    $A6     ;3
       BEQ    LF25F   ;2
       CPY    $A5     ;3
       BNE    LF25F   ;2
       JSR    LFCC0   ;6
LF25F: TYA            ;2
       PHA            ;3
       LDA.wy $00D0,Y ;4
       TAY            ;2
       LDA    $8B     ;3
       BEQ    LF26E   ;2
       LDA    LFF54,Y ;4
       BNE    LF271   ;2
LF26E: LDA    LFF4F,Y ;4
LF271: JSR    LFD9C   ;6
       PLA            ;4
       TAY            ;2
LF276: DEY            ;2
       BPL    LF21E   ;2
       LDA    $9A     ;3
       BEQ    LF280   ;2
       JSR    LFC99   ;6
LF280: TXA            ;2
       EOR    #$01    ;2
       TAY            ;2
       LDA.wy $00D6,Y ;4
       BEQ    LF2C1   ;2
       BMI    LF2C1   ;2
       LDA.wy $00AE,Y ;4
       CMP    $A2,X   ;4
       BCC    LF2C1   ;2
       SBC    $A2,X   ;4
       CMP    #$10    ;2
       BCS    LF2C1   ;2
       LDA    $A0,X   ;4
       CMP.wy $00B6,Y ;4
       BEQ    LF2A8   ;2
       BCC    LF2C1   ;2
       SBC.wy $00B6,Y ;4
       CMP    #$09    ;2
       BCS    LF2C1   ;2
LF2A8: LDA    $8B     ;3
       BEQ    LF2B0   ;2
       LDA    #$20    ;2
       BNE    LF2B2   ;2
LF2B0: LDA    #$10    ;2
LF2B2: JSR    LFD9C   ;6
       LDX    #$00    ;2
       JSR    LFC99   ;6
       INX            ;2
       JSR    LFC99   ;6
       JMP    LF30F   ;3
LF2C1: LDA    CXM1P   ;3
       BPL    LF2CF   ;2
       JSR    LFCC0   ;6
       LDA    $80     ;3
       AND    #$01    ;2
       TAY            ;2
       BPL    LF30F   ;2
LF2CF: LDA    $80     ;3
       AND    #$01    ;2
       TAY            ;2
       LDX    #$05    ;2
LF2D6: LDA    $D0,X   ;4
       BEQ    LF2F5   ;2
       BMI    LF2F5   ;2
       LDA    $C0,X   ;4
       BMI    LF2F5   ;2
       LDA.wy $00B6,Y ;4
       CMP    $B0,X   ;4
       BCS    LF2EF   ;2
       SEC            ;2
       LDA    $B0,X   ;4
       SBC.wy $00B6,Y ;4
       BNE    LF2F1   ;2
LF2EF: SBC    $B0,X   ;4
LF2F1: CMP    #$04    ;2
       BCC    LF2FA   ;2
LF2F5: DEX            ;2
       BPL    LF2D6   ;2
       BMI    LF32A   ;2
LF2FA: LDA.wy $00AE,Y ;4
       CMP    $A8,X   ;4
       BCS    LF309   ;2
       SEC            ;2
       LDA    $A8,X   ;4
       SBC.wy $00AE,Y ;4
       BNE    LF30B   ;2
LF309: SBC    $A8,X   ;4
LF30B: CMP    #$04    ;2
       BCS    LF2F5   ;2
LF30F: TYA            ;2
       TAX            ;2
       LDA    $D6,X   ;4
       BMI    LF32A   ;2
       LDA    #$80    ;2
       STA    $D6,X   ;4
       LDA    #$00    ;2
       STA    $A4     ;3
       STA    $C6,X   ;4
       STA    $BE,X   ;4
       STA    $CE,X   ;4
       LDA    #$0F    ;2
       STA    $F2     ;3
       JSR    LFC99   ;6
LF32A: STA    CXCLR   ;3
       LDA    $80     ;3
       AND    #$01    ;2
       TAY            ;2
       EOR    #$01    ;2
       TAX            ;2
       LSR            ;2
       LDA    LFF70,Y ;4
       STA    $EE     ;3
       LDA    SWCHA   ;4
       JSR    LFD2B   ;6
       EOR    #$0F    ;2
       TAY            ;2
       AND    #$03    ;2
       BNE    LF348   ;2
       TYA            ;2
LF348: STA    $9B     ;3
       LDA    $89     ;3
       BEQ    LF354   ;2
       LDA    $D6,X   ;4
       BMI    LF392   ;2
       BPL    LF38D   ;2
LF354: LDA    $D6,X   ;4
       BNE    LF390   ;2
       LDA    $9B     ;3
       BNE    LF36C   ;2
       LDA    $9C,X   ;4
       CMP    #$05    ;2
       BEQ    LF36C   ;2
       LDA    $80     ;3
       LSR            ;2
       BNE    LF369   ;2
       INC    $9C,X   ;6
LF369: JMP    LF54F   ;3
LF36C: LDA    $8C,X   ;4
       BEQ    LF369   ;2
       INC    $D6,X   ;6
       LDA    #$12    ;2
       STA    $AE,X   ;4
       LDA    LFFD7,X ;4
       STA    $B6,X   ;4
       LDA    LFFD9,X ;4
       STA    $BE,X   ;4
       LDA    #$00    ;2
       STA    $CE,X   ;4
       STA    $C6,X   ;4
       LDA    LFFD5,X ;4
       STA    $9C,X   ;4
       DEC    $8C,X   ;6
LF38D: JMP    LF46A   ;3
LF390: BPL    LF3F2   ;2
LF392: LDA    $BE,X   ;4
       CMP    #$03    ;2
       BNE    LF39E   ;2
       LDA    #$00    ;2
       STA    $BE,X   ;4
       INC    $C6,X   ;6
LF39E: INC    $BE,X   ;6
       LDA    $C6,X   ;4
       CMP    #$0B    ;2
       BEQ    LF3C5   ;2
       TAY            ;2
       AND    #$01    ;2
       BEQ    LF3AF   ;2
       INC    $F2     ;5
       BNE    LF3B1   ;2
LF3AF: DEC    $F2     ;5
LF3B1: LDA    #$14    ;2
       STA    AUDC0   ;3
       LDA    $F2     ;3
       STA    AUDF0   ;3
       LDA    #$08    ;2
       STA    AUDV0   ;3
       LDA    LFF68,Y ;4
       STA    $EE     ;3
       JMP    LF46A   ;3
LF3C5: JSR    LFCAD   ;6
       STA    $BE,X   ;4
       STA    $C6,X   ;4
       STA    $AE,X   ;4
       STA    $B6,X   ;4
       STA    $D6,X   ;4
       STA    $9C,X   ;4
       STA    $A4     ;3
       STA    $F2     ;3
       LDA    $93     ;3
       CMP    #$02    ;2
       BNE    LF369   ;2
       LDA    $95     ;3
       ORA    $94     ;3
       STA    $8B     ;3
       LDY    #$FF    ;2
       STY    $93     ;3
       STY    $D0     ;3
       INY            ;2
       STY    $94     ;3
       STY    $95     ;3
       JMP    LF758   ;3
LF3F2: TXA            ;2
       ORA    #$06    ;2
       TAX            ;2
       JSR    LFCC8   ;6
       LDA    $9A     ;3
       BMI    LF41E   ;2
       LDA    $9B     ;3
       BEQ    LF418   ;2
       JSR    LFD38   ;6
       PHP            ;3
       TXA            ;2
       AND    #$01    ;2
       TAX            ;2
       PLP            ;4
       BCS    LF418   ;2
       LDA    $9B     ;3
       BIT    $9A     ;3
       BEQ    LF418   ;2
       STA    $9C,X   ;4
       STA    $C6,X   ;4
       BNE    LF43C   ;2
LF418: TXA            ;2
       AND    #$01    ;2
       TAX            ;2
       BPL    LF46A   ;2
LF41E: TXA            ;2
       AND    #$01    ;2
       TAX            ;2
       LDA    $9B     ;3
       BEQ    LF418   ;2
       CMP    $9C,X   ;4
       BEQ    LF43C   ;2
       LDA    $9C,X   ;4
       TAY            ;2
       LDA    LFF5A,Y ;4
       ORA    $9B     ;3
       CMP    #$0F    ;2
       BNE    LF43C   ;2
       LDA    $9B     ;3
       STA    $9C,X   ;4
       BNE    LF46A   ;2
LF43C: LDA    $C6,X   ;4
       STA    $9A     ;3
       LDA    $9C,X   ;4
       BIT    $9A     ;3
       BNE    LF44A   ;2
       DEC    $CE,X   ;6
       BPL    LF44C   ;2
LF44A: INC    $CE,X   ;6
LF44C: CMP    #$01    ;2
       BNE    LF456   ;2
       INC    $AE,X   ;6
       INC    $AE,X   ;6
       BNE    LF46A   ;2
LF456: CMP    #$02    ;2
       BNE    LF460   ;2
       DEC    $AE,X   ;6
       DEC    $AE,X   ;6
       BNE    LF46A   ;2
LF460: CMP    #$04    ;2
       BNE    LF468   ;2
       DEC    $B6,X   ;6
       BNE    LF46A   ;2
LF468: INC    $B6,X   ;6
LF46A: LDA    $B6,X   ;4
       STA    $E8     ;3
       LDA    $AE,X   ;4
       STA    $E2     ;3
       LDA    $D6,X   ;4
       BPL    LF482   ;2
       LDA    $C6,X   ;4
       CMP    #$08    ;2
       BCC    LF482   ;2
       CMP    #$09    ;2
       LDY    #$48    ;2
       BNE    LF4A1   ;2
LF482: LDA    $9C,X   ;4
       CMP    #$01    ;2
       BNE    LF48C   ;2
       LDY    #$24    ;2
       BNE    LF49D   ;2
LF48C: CMP    #$02    ;2
       BNE    LF494   ;2
       LDY    #$36    ;2
       BNE    LF49D   ;2
LF494: CMP    #$04    ;2
       BNE    LF49B   ;2
       ASL            ;2
       STA    $FA     ;3
LF49B: LDY    #$12    ;2
LF49D: LDA    $CE,X   ;4
       LSR            ;2
       LSR            ;2
LF4A1: BCC    LF4A4   ;2
       INY            ;2
LF4A4: TYA            ;2
       SEC            ;2
       SBC    $E2     ;3
       STA    $DE     ;3
       LDA    #$FE    ;2
       SBC    #$00    ;2
       STA    $DF     ;3
       LDA    $87,X   ;4
       BEQ    LF4BE   ;2
       BMI    LF4BE   ;2
       INC    $8C,X   ;6
       LDA    #$80    ;2
       ORA    $87,X   ;4
       STA    $87,X   ;4
LF4BE: LDA    $89     ;3
       BEQ    LF4C5   ;2
       JMP    LF810   ;3
LF4C5: LDA    $D6     ;3
       ORA    $D7     ;3
       BMI    LF4E0   ;2
       LDA    $A4     ;3
       BEQ    LF4E0   ;2
       CMP    #$1F    ;2
       BEQ    LF4DB   ;2
       INC    $A4     ;5
       LDA    $A4     ;3
       STA    AUDF0   ;3
       BNE    LF4E0   ;2
LF4DB: JSR    LFCAD   ;6
       STA    $A4     ;3
LF4E0: LDA    $D6,X   ;4
       BMI    LF54F   ;2
       LDA    $9E,X   ;4
       BNE    LF50D   ;2
       LDA    INPT4,X ;4
       BMI    LF54F   ;2
       CLC            ;2
       LDA    $B6,X   ;4
       ADC    #$05    ;2
       STA    $A0,X   ;4
       STA    $EA     ;3
       SEC            ;2
       LDA    $AE,X   ;4
       SBC    #$0B    ;2
       STA    $A2,X   ;4
       STA    $E6     ;3
       LDA    #$04    ;2
       STA    AUDC0   ;3
       ASL            ;2
       STA    AUDV0   ;3
       LDA    #$05    ;2
       STA    $A4     ;3
       LDA    $9C,X   ;4
       STA    $9E,X   ;4
LF50D: CMP    #$01    ;2
       BNE    LF515   ;2
       LDA    #$03    ;2
       BNE    LF51B   ;2
LF515: CMP    #$02    ;2
       BNE    LF529   ;2
       LDA    #$FB    ;2
LF51B: ADC    $A2,X   ;4
       BMI    LF54C   ;2
       STA    $A2,X   ;4
       STA    $E6     ;3
       LDA    $A0,X   ;4
       STA    $EA     ;3
       BNE    LF54F   ;2
LF529: CMP    #$04    ;2
       BNE    LF531   ;2
       LDA    #$FE    ;2
       BNE    LF537   ;2
LF531: CMP    #$08    ;2
       BNE    LF54F   ;2
       LDA    #$02    ;2
LF537: CLC            ;2
       ADC    $A0,X   ;4
       STA    $A0,X   ;4
       CMP    #$10    ;2
       BCC    LF54C   ;2
       CMP    #$94    ;2
       BCS    LF54C   ;2
       STA    $EA     ;3
       LDA    $A2,X   ;4
       STA    $E6     ;3
       BCC    LF54F   ;2
LF54C: JSR    LFC99   ;6
LF54F: LDA    $83     ;3
       BNE    LF5CE   ;2
       LDA    $93     ;3
       BEQ    LF581   ;2
       LDA    $80     ;3
       AND    #$07    ;2
       BNE    LF579   ;2
       LDA    $91     ;3
       CMP    #$18    ;2
       BNE    LF567   ;2
       LDA    #$10    ;2
       STA    $91     ;3
LF567: STA    AUDF1   ;3
       LDA    #$08    ;2
       STA    AUDV1   ;3
       LDA    #$01    ;2
       STA    AUDC1   ;3
       INC    $91     ;5
       LDA    $93     ;3
       CMP    #$02    ;2
       BEQ    LF5D1   ;2
LF579: LDA    $80     ;3
       AND    #$03    ;2
       BNE    LF5CE   ;2
       BEQ    LF5D1   ;2
LF581: LDA    $8F     ;3
       CMP    $90     ;3
       BNE    LF5CA   ;2
       LDA    $90     ;3
       CMP    #$03    ;2
       BEQ    LF5A0   ;2
       LDA    $8E     ;3
       LDX    #$04    ;2
LF591: CMP    LFFE4,X ;4
       BEQ    LF59B   ;2
       DEX            ;2
       BPL    LF591   ;2
       BMI    LF5A0   ;2
LF59B: LDA    LFFE9,X ;4
       STA    $90     ;3
LF5A0: LDA    #$00    ;2
       STA    $8F     ;3
       LDA    $92     ;3
       BNE    LF5BA   ;2
       LDA    $91     ;3
       CMP    #$07    ;2
       BNE    LF5B2   ;2
       LDA    #$09    ;2
       BNE    LF5B4   ;2
LF5B2: LDA    #$07    ;2
LF5B4: STA    $91     ;3
       LDA    #$05    ;2
       STA    $92     ;3
LF5BA: DEC    $92     ;5
       LDA    #$03    ;2
       STA    AUDC1   ;3
       LDA    $91     ;3
       STA    AUDF1   ;3
       LDA    $92     ;3
       STA    AUDV1   ;3
       LDA    $8F     ;3
LF5CA: CMP    #$03    ;2
       BCC    LF5D1   ;2
LF5CE: JMP    LF6F4   ;3
LF5D1: TAX            ;2
       CLC            ;2
       ADC    #$06    ;2
       STA    $9B     ;3
LF5D7: LDA    $D0,X   ;4
       BNE    LF5DE   ;2
LF5DB: JMP    LF6EA   ;3
LF5DE: LDA    $C0,X   ;4
       BMI    LF5DB   ;2
       LDA    $A6     ;3
       BEQ    LF5E9   ;2
       JMP    LF66A   ;3
LF5E9: LDA    #$80    ;2
       STA    $E7     ;3
       LDA    $D0,X   ;4
       BMI    LF639   ;2
       CMP    #$04    ;2
       BEQ    LF639   ;2
       CMP    #$05    ;2
       BNE    LF5FF   ;2
       LDA    $C8,X   ;4
       CMP    #$07    ;2
       BCS    LF66A   ;2
LF5FF: LDA    $B0,X   ;4
       LDY    #$00    ;2
       CMP.wy $00B6,Y ;4
       BEQ    LF60E   ;2
       INY            ;2
       CMP.wy $00B6,Y ;4
       BNE    LF61D   ;2
LF60E: LDA    $A8,X   ;4
       CMP.wy $00AE,Y ;4
       BCC    LF619   ;2
       LDA    #$02    ;2
       BNE    LF654   ;2
LF619: LDA    #$01    ;2
       BNE    LF654   ;2
LF61D: LDA    $A8,X   ;4
       CMP.wy $00AE,Y ;4
       BEQ    LF62A   ;2
       DEY            ;2
       CMP.wy $00AE,Y ;4
       BNE    LF639   ;2
LF62A: LDA    $B0,X   ;4
       CMP.wy $00B6,Y ;4
       BCC    LF635   ;2
       LDA    #$04    ;2
       BNE    LF654   ;2
LF635: LDA    #$08    ;2
       BNE    LF654   ;2
LF639: LDA    $D0,X   ;4
       CMP    #$05    ;2
       BNE    LF66A   ;2
       LDA    $C0,X   ;4
       AND    #$03    ;2
       BEQ    LF649   ;2
       LDA    #$02    ;2
       BNE    LF64B   ;2
LF649: LDA    #$08    ;2
LF64B: CMP    $CB     ;3
       BNE    LF650   ;2
       LSR            ;2
LF650: STA    $CB     ;3
       BNE    LF658   ;2
LF654: CMP    $C0,X   ;4
       BNE    LF639   ;2
LF658: STA    $A6     ;3
       STX    $A5     ;3
       CLC            ;2
       LDA    $B0,X   ;4
       ADC    #$05    ;2
       STA    $A7     ;3
       SEC            ;2
       LDA    $A8,X   ;4
       SBC    #$0B    ;2
       STA    $E7     ;3
LF66A: JSR    LFCC8   ;6
       LDA    $9A     ;3
       BMI    LF6C2   ;2
       LDA    $C0,X   ;4
       JSR    LFD38   ;6
       BCC    LF68E   ;2
       STA    $C0,X   ;4
       LDA    $D0,X   ;4
       CMP    #$04    ;2
       BCC    LF6EA   ;2
       LDY    #$00    ;2
       STY    $8B     ;3
       DEY            ;2
       STY    $93     ;3
       STY    $A8,X   ;4
       STY    $D0,X   ;4
       JMP    LF77A   ;3
LF68E: LDA    $C0,X   ;4
       TAY            ;2
       LDA    LFF5A,Y ;4
       AND    $9A     ;3
       STA    $9A     ;3
       LDA    $93     ;3
       CMP    #$01    ;2
       BNE    LF6A4   ;2
       LDA    $CC     ;3
       BIT    $9A     ;3
       BNE    LF6AF   ;2
LF6A4: LDY    $80     ;3
       LDA    LF000,Y ;4
       AND    $9A     ;3
       BNE    LF6AF   ;2
       LDA    $9A     ;3
LF6AF: LDY    #$00    ;2
LF6B1: LSR            ;2
       BCS    LF6B9   ;2
       INY            ;2
       CPY    #$04    ;2
       BNE    LF6B1   ;2
LF6B9: LDA    LFFDB,Y ;4
       STA    $C0,X   ;4
       LDA    #$00    ;2
       STA    $C8,X   ;4
LF6C2: INC    $C8,X   ;6
       INC    $C8,X   ;6
       LDA    $A8,X   ;4
       LDY    $C0,X   ;4
       CPY    #$01    ;2
       BNE    LF6D2   ;2
       ADC    #$03    ;2
       BNE    LF6D8   ;2
LF6D2: CPY    #$02    ;2
       BNE    LF6DC   ;2
       SBC    #$04    ;2
LF6D8: STA    $A8,X   ;4
       BNE    LF6EA   ;2
LF6DC: CPY    #$04    ;2
       BNE    LF6E6   ;2
       DEC    $B0,X   ;6
       DEC    $B0,X   ;6
       BNE    LF6EA   ;2
LF6E6: INC    $B0,X   ;6
       INC    $B0,X   ;6
LF6EA: INX            ;2
       INX            ;2
       INX            ;2
       CPX    $9B     ;3
       BEQ    LF6F4   ;2
       JMP    LF5D7   ;3
LF6F4: LDA    $A6     ;3
       BEQ    LF71D   ;2
       LDA    $A6     ;3
       CMP    #$01    ;2
       BNE    LF704   ;2
       INC    $E7     ;5
       INC    $E7     ;5
       BNE    LF719   ;2
LF704: CMP    #$02    ;2
       BNE    LF70F   ;2
       DEC    $E7     ;5
       DEC    $E7     ;5
       JMP    LF719   ;3
LF70F: CMP    #$04    ;2
       BNE    LF717   ;2
       DEC    $A7     ;5
       BNE    LF719   ;2
LF717: INC    $A7     ;5
LF719: LDA    $A7     ;3
       STA    $EB     ;3
LF71D: INC    $8F     ;5
       LDX    $98     ;3
       CPX    #$05    ;2
       BNE    LF727   ;2
       LDX    #$FF    ;2
LF727: INX            ;2
       CPX    $98     ;3
       BEQ    LF746   ;2
       LDA    $D0,X   ;4
       BMI    LF73E   ;2
       BEQ    LF73E   ;2
       CMP    #$02    ;2
       BEQ    LF73A   ;2
       CMP    #$03    ;2
       BNE    LF78D   ;2
LF73A: LDA    $D8,X   ;4
       BNE    LF78D   ;2
LF73E: CPX    #$05    ;2
       BNE    LF727   ;2
       LDX    #$FF    ;2
       BNE    LF727   ;2
LF746: LDA    $D0,X   ;4
       BEQ    LF758   ;2
       BMI    LF758   ;2
       CMP    #$02    ;2
       BEQ    LF754   ;2
       CMP    #$03    ;2
       BNE    LF78D   ;2
LF754: LDA    $D8,X   ;4
       BNE    LF78D   ;2
LF758: LDX    #$05    ;2
LF75A: LDA    $D0,X   ;4
       BPL    LF777   ;2
       DEX            ;2
       BPL    LF75A   ;2
       LDA    $80     ;3
       LDX    $93     ;3
       BMI    LF76B   ;2
       LDX    $84     ;3
       BNE    LF76E   ;2
LF76B: CLC            ;2
       ADC    #$60    ;2
LF76E: STA    $CD     ;3
       LDA    #$03    ;2
       STA    $89     ;3
       JSR    LFCB6   ;6
LF777: JMP    LF810   ;3
LF77A: LDA    $80     ;3
       ASL            ;2
       BMI    LF758   ;2
       LSR            ;2
       JSR    LFD62   ;6
       LDA    #$05    ;2
       STA    $D0,X   ;4
       LDA    #$02    ;2
       STA    $93     ;3
       BNE    LF777   ;2
LF78D: STX    $98     ;3
       LDA    $B0,X   ;4
       STA    $E9     ;3
       LDA    $A8,X   ;4
       STA    $E3     ;3
       LDY    $D0,X   ;4
       LDA    LFF62,Y ;4
       STA    $EF     ;3
       LDA    LFEFA,Y ;4
       TAY            ;2
       LDA    $C0,X   ;4
       BPL    LF7AA   ;2
       LDY    #$0C    ;2
       BNE    LF7BD   ;2
LF7AA: CMP    #$01    ;2
       BEQ    LF7B3   ;2
       CMP    #$02    ;2
       BNE    LF7B6   ;2
       INY            ;2
LF7B3: INY            ;2
       BNE    LF7BD   ;2
LF7B6: CMP    #$04    ;2
       BNE    LF7BD   ;2
       ASL            ;2
       STA    $FB     ;3
LF7BD: LDA    LFFEE,Y ;4
       STA    $E0     ;3
       LDA    #$FE    ;2
       STA    $E1     ;3
       LDA    $C0,X   ;4
       BPL    LF7FB   ;2
       LDA    $B8,X   ;4
       CMP    #$03    ;2
       BNE    LF7F1   ;2
       LDA    $D0,X   ;4
       CMP    #$04    ;2
       BCC    LF7E9   ;2
       LDY    #$FF    ;2
       STY    $D0,X   ;4
       INC    $8B     ;5
       CMP    #$05    ;2
       BEQ    LF7E4   ;2
       INC    $95     ;5
       BNE    LF77A   ;2
LF7E4: INC    $94     ;5
       JMP    LF758   ;3
LF7E9: LDA    #$80    ;2
       STA    $D0,X   ;4
       STA    $E3     ;3
       BNE    LF810   ;2
LF7F1: INC    $B8,X   ;6
       LDA    $B8,X   ;4
       CMP    #$02    ;2
       BCS    LF801   ;2
       BCC    LF803   ;2
LF7FB: LDA    $C8,X   ;4
       LSR            ;2
       LSR            ;2
       BCC    LF803   ;2
LF801: INC    $E0     ;5
LF803: SEC            ;2
       LDA    $E0     ;3
       SBC    $E3     ;3
       STA    $E0     ;3
       LDA    $E1     ;3
       SBC    #$00    ;2
       STA    $E1     ;3
LF810: LDA    INTIM   ;4
       BPL    LF810   ;2
       LDA    #$02    ;2
       STA    VSYNC   ;3
       LDA    #$2A    ;2
       STA    TIM8T   ;4
       LDX    #$05    ;2
LF820: LDA    $D8,X   ;4
       BNE    LF838   ;2
       LDA    $A8,X   ;4
       CMP    $AE     ;3
       BEQ    LF838   ;2
       CMP    $AF     ;3
       BEQ    LF838   ;2
       LDA    $B0,X   ;4
       CMP    $B6     ;3
       BEQ    LF838   ;2
       CMP    $B7     ;3
       BNE    LF83A   ;2
LF838: DEC    $D8,X   ;6
LF83A: DEX            ;2
       BPL    LF820   ;2
LF83D: LDA    INTIM   ;4
       BNE    LF83D   ;2
       STA    WSYNC   ;3
       STA    VSYNC   ;3
       LDA    #$54    ;2
       STA    TIM64T  ;4
       LDA    $83     ;3
       BEQ    LF85F   ;2
       LDA    $D6     ;3
       ORA    $D7     ;3
       BNE    LF85F   ;2
       JSR    LFCB6   ;6
       LDX    #$62    ;2
LF85A: STA    $8F,X   ;4
       DEX            ;2
       BPL    LF85A   ;2
LF85F: LDX    $99     ;3
       LDY    #$00    ;2
LF863: STY    $9A     ;3
       LDA    $C0,X   ;4
       BMI    LF86F   ;2
       LDA    $D0,X   ;4
       BEQ    LF86F   ;2
       BPL    LF879   ;2
LF86F: LDA    #$00    ;2
       STA.wy $00F0,Y ;5
       STA.wy $00EC,Y ;5
       BEQ    LF8A7   ;2
LF879: TAY            ;2
       LDA    LFF62,Y ;4
       LDY    $9A     ;3
       STA.wy $00F0,Y ;5
       LDA    $B8,X   ;4
       LDY    #$06    ;2
LF886: SEC            ;2
       SBC    #$0B    ;2
       BMI    LF88E   ;2
       DEY            ;2
       BPL    LF886   ;2
LF88E: TYA            ;2
       LDY    $9A     ;3
       STA.wy $00E4,Y ;5
       LDA    $B8,X   ;4
LF896: CMP    #$0B    ;2
       BCC    LF89E   ;2
       SBC    #$0B    ;2
       BPL    LF896   ;2
LF89E: TAY            ;2
       LDA    LFF73,Y ;4
       LDY    $9A     ;3
       STA.wy $00EC,Y ;5
LF8A7: INX            ;2
       INX            ;2
       INX            ;2
       INY            ;2
       CPY    #$02    ;2
       BNE    LF863   ;2
       LDA    $99     ;3
       CMP    #$02    ;2
       BNE    LF8B9   ;2
       LDA    #$FF    ;2
       STA    $99     ;3
LF8B9: INC    $99     ;5
       LDA    $81     ;3
       BEQ    LF8C3   ;2
       LDA    $80     ;3
       AND    #$01    ;2
LF8C3: EOR    #$01    ;2
       TAX            ;2
       LDA    #$00    ;2
       STA    $F3     ;3
       STA    $F4     ;3
       LDA    $85,X   ;4
       LSR            ;2
       LSR            ;2
       LSR            ;2
       LSR            ;2
       STA    $F6     ;3
       LDA    $85,X   ;4
       AND    #$0F    ;2
       STA    $F5     ;3
       LDA    $87,X   ;4
       AND    #$0F    ;2
       STA    $F7     ;3
       LDX    #$05    ;2
LF8E2: LDA    $E8,X   ;4
       BEQ    LF90B   ;2
       CLC            ;2
       ADC    #$2E    ;2
       TAY            ;2
       AND    #$0F    ;2
       STA    $9A     ;3
       TYA            ;2
       LSR            ;2
       LSR            ;2
       LSR            ;2
       LSR            ;2
       TAY            ;2
       CLC            ;2
       ADC    $9A     ;3
       CMP    #$0F    ;2
       BCC    LF8FE   ;2
       SBC    #$0F    ;2
       INY            ;2
LF8FE: EOR    #$07    ;2
       ASL            ;2
       ASL            ;2
       ASL            ;2
       ASL            ;2
       STA    $E8,X   ;4
       TYA            ;2
       ORA    $E8,X   ;4
       STA    $E8,X   ;4
LF90B: DEX            ;2
       BPL    LF8E2   ;2
LF90E: LDA    INTIM   ;4
       BNE    LF90E   ;2
       STA    WSYNC   ;3
       STA    VBLANK  ;3
       STA    PF0     ;3
       STA    PF1     ;3
       LDY    #$FE    ;2
       LDA    #$46    ;2
       STA    $F8     ;3
       LDA    #$FF    ;2
       STA    $F9     ;3
       LDA    $80     ;3
       PHA            ;3
       LDX    $81     ;3
       BNE    LF930   ;2
       AND    #$FE    ;2
       STA    $80     ;3
LF930: STA    WSYNC   ;3
       LDA    #$10    ;2
       STA    HMP0    ;3
       LDA    #$20    ;2
       STA    HMP1    ;3
       LDA    $80     ;3
       LSR            ;2
       BCC    LF942   ;2
       NOP            ;2
       BCS    LF947   ;2
LF942: LDX    #$07    ;2
LF944: DEX            ;2
       BNE    LF944   ;2
LF947: STA    RESP0   ;3
       STA    RESP1   ;3
       LDA    #$01    ;2
       STA    NUSIZ1  ;3
       LDA    #$03    ;2
       STA    NUSIZ0  ;3
       LDA    $80     ;3
       LDX    $94     ;3
       BEQ    LF962   ;2
       LSR            ;2
       AND    #$0F    ;2
       STA    COLUPF  ;3
       STA    $EE     ;3
       BPL    LF96E   ;2
LF962: AND    #$01    ;2
       TAX            ;2
       LDA    LFF70,X ;4
       LDX    $83     ;3
       BEQ    LF96E   ;2
       EOR    $8E     ;3
LF96E: STA    COLUP0  ;3
       STA    COLUP1  ;3
       STA    WSYNC   ;3
       STA    HMOVE   ;3
       BCC    LF97F   ;2
       NOP            ;2
       LDX    #$08    ;2
LF97B: DEX            ;2
       BNE    LF97B   ;2
       NOP            ;2
LF97F: LDY    $F7     ;3
       LDA    ($F8),Y ;5
       STA    GRP0    ;3
       LDY    $F6     ;3
       LDA    ($F8),Y ;5
       STA    GRP1    ;3
       LDY    $F5     ;3
       LDA    ($F8),Y ;5
       TAX            ;2
       LDY    $F4     ;3
       LDA    ($F8),Y ;5
       STA    $9A     ;3
       LDY    $F3     ;3
       LDA    ($F8),Y ;5
       LDY    $9A     ;3
       STX    GRP0    ;3
       STY    GRP1    ;3
       STA    GRP0    ;3
       LDA    $F8     ;3
       SEC            ;2
       SBC    #$0A    ;2
       STA    $F8     ;3
       BNE    LF97F   ;2
       STA    GRP0    ;3
       STA    GRP1    ;3
       PLA            ;4
       STA    $80     ;3
       LDX    #$05    ;2
LF9B4: DEX            ;2
       BNE    LF9B4   ;2
       STA    WSYNC   ;3
       LDA    $FA     ;3
       STA    REFP0   ;3
       LDA    $FB     ;3
       STA    REFP1   ;3
       STA    WSYNC   ;3
       STA    HMCLR   ;3
       LDX    #$03    ;2
LF9C7: LDA    $E8,X   ;4
       AND    #$F0    ;2
       STA    HMP0,X  ;4
       LDA    $E8,X   ;4
       AND    #$0F    ;2
       STA    $E8,X   ;4
       DEX            ;2
       BPL    LF9C7   ;2
       LDA    $E8     ;3
       AND    #$0F    ;2
       TAY            ;2
       STA    WSYNC   ;3
LF9DD: DEY            ;2
       BPL    LF9DD   ;2
       STA    RESP0   ;3
       LDY    $E9     ;3
       STA    WSYNC   ;3
LF9E6: DEY            ;2
       BPL    LF9E6   ;2
       STA    RESP1   ;3
       LDY    $EA     ;3
       STA    WSYNC   ;3
LF9EF: DEY            ;2
       BPL    LF9EF   ;2
       STA    RESM0   ;3
       LDY    $EB     ;3
       STA    WSYNC   ;3
LF9F8: DEY            ;2
       BPL    LF9F8   ;2
       STA    RESM1   ;3
       STA    WSYNC   ;3
       STA    HMOVE   ;3
       STA    WSYNC   ;3
       LDA    #$01    ;2
       STA    CTRLPF  ;3
       LDY    #$77    ;2
       LDA    #$0A    ;2
       STA    $E9     ;3
       LDA    $80     ;3
       BPL    LFA17   ;2
       LDX    #$8F    ;2
       LDA    #$FF    ;2
       BNE    LFA1C   ;2
LFA17: LDX    #$9A    ;2
       LDA    #$FF    ;2
       NOP            ;2
LFA1C: STX    $F7     ;3
       STA    $F8     ;3
       LDX    #$FF    ;2
       LDA    $EE     ;3
       STA    COLUP0  ;3
       LDA    $EF     ;3
       STA    COLUP1  ;3
       LDA    #$00    ;2
       STA    NUSIZ0  ;3
       STA    NUSIZ1  ;3
       STA    $F5     ;3
       STA    $F6     ;3
       STA    $F3     ;3
       STA    $F4     ;3
       LDA    #$80    ;2
       STX    PF2     ;3
       STX    PF1     ;3
LFA3E: STA    WSYNC   ;3
       STA    PF0     ;3
       JSR    LFC58   ;6
       CPY    $E7     ;3
       PHP            ;3
       PLA            ;4
       STA    ENAM1   ;3
       LDA    #$07    ;2
       STA    $9B     ;3
       LDA    $84     ;3
       AND    #$01    ;2
       TAX            ;2
       LDA    LFFD1,X ;4
       STA    $F9     ;3
       LDA    LFFD3,X ;4
       STA    $FB     ;3
       LDA    #$FF    ;2
       STA    $FA     ;3
       STA    $FC     ;3
       STA    WSYNC   ;3
       JSR    LFC58   ;6
       NOP            ;2
       NOP            ;2
       NOP            ;2
       STY    $E8     ;3
       LDY    $E9     ;3
       LDA    ($F7),Y ;5
       STA    $9A     ;3
       LDA    ($F9),Y ;5
       TAX            ;2
       LDA    ($FB),Y ;5
       DEC    $E9     ;5
       LDY    $E8     ;3
       STA    PF2     ;3
       LDA    $9A     ;3
       STX    PF1     ;3
       STA    PF0     ;3
LFA85: STA    WSYNC   ;3
       JSR    LFC58   ;6
       CPY    $E7     ;3
       PHP            ;3
       PLA            ;4
       STA    ENAM1   ;3
       DEC    $9B     ;5
       BNE    LFA85   ;2
       STA    WSYNC   ;3
       JSR    LFC58   ;6
       NOP            ;2
       TYA            ;2
       BMI    LFAB7   ;2
       STA    $E8     ;3
       LDY    $E9     ;3
       LDA    ($F7),Y ;5
       STA    $9A     ;3
       LDA    ($F9),Y ;5
       TAX            ;2
       LDA    ($FB),Y ;5
       DEC    $E9     ;5
       LDY    $E8     ;3
       STA    PF2     ;3
       LDA    $9A     ;3
       STX    PF1     ;3
       JMP    LFA3E   ;3
LFAB7: NOP            ;2
       NOP            ;2
       NOP            ;2
       NOP            ;2
       LDA    #$00    ;2
       LDX    #$03    ;2
LFABF: STA    GRP0,X  ;4
       DEX            ;2
       BPL    LFABF   ;2
       STA    WSYNC   ;3
       STA    HMCLR   ;3
       LDA    #$80    ;2
       STA    PF0     ;3
       STX    PF1     ;3
       STX    PF2     ;3
       LDA    $94     ;3
       BEQ    LFADC   ;2
       LDA    $80     ;3
       AND    #$1F    ;2
       LSR            ;2
       TAX            ;2
       BPL    LFAE0   ;2
LFADC: LDX    #$A8    ;2
       LDA    #$2A    ;2
LFAE0: STX    COLUP0  ;3
       STA    COLUP1  ;3
       LDX    $8C     ;3
       BNE    LFAEC   ;2
       STX    COLUP0  ;3
       BEQ    LFAF1   ;2
LFAEC: CPX    #$03    ;2
       BEQ    LFAF1   ;2
       DEX            ;2
LFAF1: STX    NUSIZ0  ;3
       LDA    #$20    ;2
       STA    HMP0    ;3
       LDY    #$04    ;2
       STA    WSYNC   ;3
LFAFB: DEY            ;2
       BPL    LFAFB   ;2
       STA    RESP0   ;3
       LDX    $8D     ;3
       BNE    LFB08   ;2
       STX    COLUP1  ;3
       BEQ    LFB0D   ;2
LFB08: CPX    #$03    ;2
       BEQ    LFB0D   ;2
       DEX            ;2
LFB0D: STX    NUSIZ1  ;3
       LDA    LFFE0,X ;4
       PHA            ;3
       AND    #$0F    ;2
       TAY            ;2
       PLA            ;4
       AND    #$F0    ;2
       STA    HMP1    ;3
       STA    WSYNC   ;3
LFB1D: DEY            ;2
       BNE    LFB1D   ;2
       STA    RESP1   ;3
       STA    WSYNC   ;3
       STA    HMOVE   ;3
       LDA    #$00    ;2
       STA    REFP0   ;3
       LDA    #$08    ;2
       STA    REFP1   ;3
       LDA    $83     ;3
       BEQ    LFB3A   ;2
       LDA    $8E     ;3
       AND    #$F6    ;2
       STA    COLUP0  ;3
       STA    COLUP1  ;3
LFB3A: STA    WSYNC   ;3
       LDA    #$70    ;2
       STA    GRP0    ;3
       STA    GRP1    ;3
       LDA    #$80    ;2
       STA    PF0     ;3
       LDA    #$20    ;2
       STA    PF1     ;3
       LDA    #$00    ;2
       STA    PF2     ;3
       LDX    #$0C    ;2
       STA    WSYNC   ;3
       LDA    $EC     ;3
       AND    #$F0    ;2
       STA    HMM0    ;3
       LDA    $EC     ;3
       AND    #$0F    ;2
       TAY            ;2
       STA    WSYNC   ;3
       LDA    #$60    ;2
       STA    GRP0    ;3
       STA    GRP1    ;3
       STA    WSYNC   ;3
LFB67: DEY            ;2
       BPL    LFB67   ;2
       STA    RESM0   ;3
       STA    WSYNC   ;3
       LDA    #$F0    ;2
       STA    GRP0    ;3
       STA    GRP1    ;3
       LDA    $ED     ;3
       AND    #$F0    ;2
       STA    HMM1    ;3
       LDA    $ED     ;3
       AND    #$0F    ;2
       TAY            ;2
       STA    WSYNC   ;3
LFB81: DEY            ;2
       BPL    LFB81   ;2
       STA    RESM1   ;3
       LDY    #$0A    ;2
LFB88: STA    WSYNC   ;3
       LDA    LFE00,Y ;4
       STA    GRP0    ;3
       STA    GRP1    ;3
       STA    WSYNC   ;3
       DEY            ;2
       DEY            ;2
       BNE    LFB88   ;2
       STA    WSYNC   ;3
       STA    HMOVE   ;3
       STY    CTRLPF  ;3
       STY    REFP1   ;3
       STY    GRP0    ;3
       STY    GRP1    ;3
       LDA    #$E0    ;2
       STA    PF1     ;3
       LDA    #$20    ;2
       STA    NUSIZ0  ;3
       STA    NUSIZ1  ;3
       LDA    #$FC    ;2
       STA    PF2     ;3
       LDA    #$F0    ;2
       STA    PF0     ;3
       LDA    $F0     ;3
       STA    COLUP0  ;3
       LDA    $F1     ;3
       STA    COLUP1  ;3
       LDA    #$1E    ;2
       STA    PF2     ;3
       LDX    #$02    ;2
LFBC3: STA    WSYNC   ;3
       LDA    #$80    ;2
       STA    PF0     ;3
       LDA    #$E0    ;2
       STA    PF1     ;3
       LDA    #$FC    ;2
       STA    PF2     ;3
       LDY    #$02    ;2
LFBD3: DEY            ;2
       BPL    LFBD3   ;2
       LDA    #$F0    ;2
       STA    PF0     ;3
       LDA    #$E0    ;2
       STA    PF1     ;3
       NOP            ;2
       LDA    #$1E    ;2
       STA    PF2     ;3
       DEX            ;2
       BPL    LFBC3   ;2
       LDY    #$06    ;2
       LDA    #$00    ;2
       STA    PF0     ;3
       NOP            ;2
       NOP            ;2
       STA    PF1     ;3
       LDA    #$01    ;2
       STA    CTRLPF  ;3
LFBF4: STA    WSYNC   ;3
       LDA    #$04    ;2
       STA    PF2     ;3
       CPY    $E4     ;3
       PHP            ;3
       PLA            ;4
       STA    ENAM0   ;3
       CPY    $E5     ;3
       PHP            ;3
       PLA            ;4
       STA    ENAM1   ;3
       NOP            ;2
       NOP            ;2
       NOP            ;2
       LDA    #$02    ;2
       STA    PF2     ;3
       STY    $E8     ;3
       LDY    #$02    ;2
LFC11: STA    WSYNC   ;3
       LDA    #$04    ;2
       STA    PF2     ;3
       LDX    #$06    ;2
LFC19: DEX            ;2
       BPL    LFC19   ;2
       LDA    #$02    ;2
       STA    PF2     ;3
       DEY            ;2
       BPL    LFC11   ;2
       LDY    $E8     ;3
       DEY            ;2
       BNE    LFBF4   ;2
       NOP            ;2
       NOP            ;2
       NOP            ;2
       LDY    #$03    ;2
       LDA    #$00    ;2
       STA    CTRLPF  ;3
LFC31: STA    WSYNC   ;3
       LDA    #$00    ;2
       STA    PF0     ;3
       STA    PF1     ;3
       STA    ENAM0   ;3
       STA    ENAM1   ;3
       LDA    #$FC    ;2
       STA    PF2     ;3
       LDX    #$03    ;2
LFC43: DEX            ;2
       BPL    LFC43   ;2
       LDA    #$F0    ;2
       STA    PF0     ;3
       LDA    #$E0    ;2
       STA    PF1     ;3
       LDA    #$00    ;2
       STA    PF2     ;3
       DEY            ;2
       BPL    LFC31   ;2
       JMP    LF00C   ;3
LFC58: DEY            ;2
       LDA    $F5     ;3
       STA    GRP0    ;3
       LDA    $F6     ;3
       STA    GRP1    ;3
       LDA    $F3     ;3
       BEQ    LFC6E   ;2
       INC    $F3     ;5
       LDA    ($DE),Y ;5
       STA    $F5     ;3
       JMP    LFC78   ;3
LFC6E: STA    $F5     ;3
       CPY    $E2     ;3
       BNE    LFC78   ;2
       LDA    #$F8    ;2
       STA    $F3     ;3
LFC78: LDA    $F4     ;3
       BEQ    LFC85   ;2
       INC    $F4     ;5
       LDA    ($E0),Y ;5
       STA    $F6     ;3
       JMP    LFC8F   ;3
LFC85: STA    $F6     ;3
       CPY    $E3     ;3
       BNE    LFC8F   ;2
       LDA    #$F8    ;2
       STA    $F4     ;3
LFC8F: STA    WSYNC   ;3
       DEY            ;2
       CPY    $E6     ;3
       PHP            ;3
       PLA            ;4
       STA    ENAM0   ;3
LFC98: RTS            ;6

LFC99: LDA    #$00    ;2
       STA    $9E,X   ;4
       STA    $A2,X   ;4
       STA    $A0,X   ;4
       LDA    $9E     ;3
       ORA    $9F     ;3
       BNE    LFC98   ;2
       LDA    #$FF    ;2
       STA    $EA     ;3
       STA    $E6     ;3
LFCAD: LDA    #$00    ;2
       STA    AUDC0   ;3
       STA    AUDF0   ;3
       STA    AUDV0   ;3
       RTS            ;6

LFCB6: LDA    #$00    ;2
       STA    AUDC1   ;3
       STA    AUDF1   ;3
       STA    AUDV1   ;3
       BEQ    LFCAD   ;2
LFCC0: LDA    #$80    ;2
       STA    $E7     ;3
       ASL            ;2
       STA    $A6     ;3
       RTS            ;6

LFCC8: LDY    $C8,X   ;4
       BEQ    LFD19   ;2
       LDA    $C0,X   ;4
       AND    #$03    ;2
       BEQ    LFCD8   ;2
       CPY    #$0A    ;2
       BEQ    LFCE0   ;2
       BNE    LFCDC   ;2
LFCD8: CPY    #$0C    ;2
       BEQ    LFCE0   ;2
LFCDC: LDA    #$FF    ;2
       BMI    LFD35   ;2
LFCE0: LDA    $D0,X   ;4
       CMP    #$05    ;2
       BNE    LFCF0   ;2
       LDA    $80     ;3
       ADC    $B8,X   ;4
       JSR    LFD62   ;6
       JMP    LFD19   ;3
LFCF0: LDA    #$00    ;2
       STA    $C8,X   ;4
       LDA    $C0,X   ;4
       CMP    #$08    ;2
       BNE    LFCFE   ;2
       INC    $B8,X   ;6
       BPL    LFD19   ;2
LFCFE: CMP    #$04    ;2
       BNE    LFD06   ;2
       DEC    $B8,X   ;6
       BPL    LFD19   ;2
LFD06: CMP    #$02    ;2
       BNE    LFD12   ;2
       LDA    $B8,X   ;4
       ADC    #$0A    ;2
       STA    $B8,X   ;4
       BPL    LFD19   ;2
LFD12: SEC            ;2
       LDA    $B8,X   ;4
       SBC    #$0B    ;2
       STA    $B8,X   ;4
LFD19: LDA    $B8,X   ;4
       LSR            ;2
       TAY            ;2
       LDA    $84     ;3
       AND    #$01    ;2
       BEQ    LFD28   ;2
       LDA    LFDCB,Y ;4
       BNE    LFD2B   ;2
LFD28: LDA    LFDAA,Y ;4
LFD2B: BCS    LFD33   ;2
       LSR            ;2
       LSR            ;2
       LSR            ;2
       LSR            ;2
       BNE    LFD35   ;2
LFD33: AND    #$0F    ;2
LFD35: STA    $9A     ;3
       RTS            ;6

LFD38: LDY    $80     ;3
       BPL    LFD60   ;2
       LDY    $B8,X   ;4
       CPY    #$16    ;2
       BNE    LFD4E   ;2
       CMP    #$04    ;2
       BNE    LFD60   ;2
       LDY    #$20    ;2
       STY    $B8,X   ;4
       LDY    #$8B    ;2
       BNE    LFD5C   ;2
LFD4E: CPY    #$20    ;2
       BNE    LFD60   ;2
       CMP    #$08    ;2
       BNE    LFD60   ;2
       LDY    #$16    ;2
       STY    $B8,X   ;4
       LDY    #$13    ;2
LFD5C: STY    $B0,X   ;4
       SEC            ;2
       RTS            ;6

LFD60: CLC            ;2
       RTS            ;6

LFD62: AND    #$3F    ;2
       CMP    $BE     ;3
       BEQ    LFD70   ;2
       CMP    $BF     ;3
       BEQ    LFD70   ;2
       CMP    $B8     ;3
       BNE    LFD74   ;2
LFD70: ADC    #$00    ;2
       BPL    LFD62   ;2
LFD74: STA    $B8,X   ;4
       LDY    #$00    ;2
LFD78: SEC            ;2
       SBC    #$0B    ;2
       BMI    LFD80   ;2
       INY            ;2
       BNE    LFD78   ;2
LFD80: LDA    LFF7E,Y ;4
       STA    $A8,X   ;4
       LDA    $B8,X   ;4
LFD87: CMP    #$0B    ;2
       BCC    LFD8F   ;2
       SBC    #$0B    ;2
       BPL    LFD87   ;2
LFD8F: TAY            ;2
       LDA    LFF84,Y ;4
       STA    $B0,X   ;4
       LDA    #$00    ;2
       STA    $C0,X   ;4
       STA    $C8,X   ;4
       RTS            ;6

LFD9C: SED            ;2
       CLC            ;2
       ADC    $85,X   ;4
       STA    $85,X   ;4
       LDA    $87,X   ;4
       ADC    #$00    ;2
       STA    $87,X   ;4
       CLD            ;2
       RTS            ;6

LFDAA: .byte $AC,$CE,$EC,$EE,$CC,$6B,$CE,$5B,$C7,$9E,$C7,$9E,$7A,$DE,$D6,$BE
       .byte $5A,$5B,$7A,$F6,$B7,$96,$3A,$5B,$73,$B7,$96,$39,$DC,$59,$D5,$9C
       .byte $D5
LFDCB: .byte $AC,$6A,$CE,$C6,$AC,$63,$AD,$FC,$FC,$FD,$63,$97,$AF,$63,$AF,$6B
       .byte $5A,$D7,$33,$33,$3B,$D6,$BC,$F5,$BF,$79,$FC,$79,$CD,$C5,$19,$CD
       .byte $C5
LFDEC: .byte $AD,$78,$42,$35
LFDF0: .byte $1D,$18,$19,$1D,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LFE00: .byte $00,$00,$C6,$70,$6C,$60,$78,$78,$FF,$FF,$F8,$F8,$F0,$F0,$60,$60
       .byte $70,$70,$00,$00,$39,$38,$FF,$FF,$FE,$FF,$BC,$BD,$1E,$1C,$0B,$08
       .byte $09,$08,$08,$08,$00,$00,$08,$08,$09,$08,$0B,$08,$1E,$1C,$BC,$BD
       .byte $FE,$FF,$FF,$FF,$39,$38,$00,$00,$00,$28,$12,$82,$40,$10,$08,$84
       .byte $01,$21,$24,$88,$00,$22,$00,$08,$00,$00,$C6,$6C,$6C,$38,$78,$78
       .byte $7F,$7C,$B8,$BF,$9F,$9F,$56,$96,$9C,$5C,$00,$00,$B1,$E0,$4F,$8D
       .byte $1E,$1F,$FC,$FE,$BE,$BF,$EB,$F9,$69,$70,$28,$30,$00,$00,$28,$30
       .byte $69,$70,$EB,$F9,$BE,$BF,$FC,$FE,$1E,$1F,$4F,$8D,$B1,$E0,$00,$00
       .byte $28,$14,$2A,$14,$3F,$3E,$7C,$7F,$FF,$FF,$9B,$9B,$4E,$8E,$84,$44
       .byte $00,$00,$B0,$70,$58,$98,$1F,$1C,$3C,$3F,$7F,$7C,$DC,$DF,$76,$7C
       .byte $34,$38,$00,$00,$34,$38,$76,$7C,$DC,$DF,$7F,$7C,$3C,$3F,$1F,$1C
       .byte $58,$98,$B0,$70,$00,$00,$C3,$66,$3C,$BD,$18,$99,$5A,$DB,$FF,$FF
       .byte $DB,$5A,$99,$18,$81,$00,$00,$00,$FC,$3F,$3C,$1E,$30,$18,$38,$38
       .byte $1F,$1F,$1C,$1C,$18,$18,$0C,$0C,$00,$00,$01,$00,$03,$00,$0F,$09
       .byte $7F,$7B,$FB,$FF,$B1,$B7,$10,$13,$10,$11,$00,$00,$10,$11,$10,$13
       .byte $B1,$B7,$FB,$FF,$7F,$7B,$0F,$09,$03,$00
LFEFA: .byte $01,$00,$00,$03,$06,$09,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
       .byte $3E,$7E,$7F,$3E,$06,$3E,$3E,$18,$3E,$3E,$63,$18,$70,$63,$06,$63
       .byte $63,$18,$63,$06,$73,$18,$3C,$03,$7E,$03,$63,$18,$63,$03,$6B,$18
       .byte $1E,$1E,$66,$03,$7E,$0C,$3E,$3F,$67,$18,$07,$0C,$36,$7E,$60,$06
       .byte $63,$63,$63,$38,$63,$06,$1E,$60,$30,$63,$63,$63,$3E,$18,$3E,$3F
       .byte $0E,$7E,$1E,$7E,$3E
LFF4F: .byte $3E,$01,$02,$05,$0A
LFF54: .byte $14,$02,$04,$0A,$14,$28
LFF5A: .byte $0F,$0D,$0E,$00,$07,$00,$00,$00
LFF62: .byte $0B,$A8,$2A,$46,$2A,$0F
LFF68: .byte $2A,$00,$A8,$00,$2A,$00,$A8,$00
LFF70: .byte $2A,$A8,$00
LFF73: .byte $40,$44,$48,$4C,$50,$54,$58,$5C,$60,$64,$68
LFF7E: .byte $76,$62,$4E,$3A,$26,$12
LFF84: .byte $13,$1F,$2B,$37,$43,$4F,$5B,$67,$73,$7F,$8B,$80,$80,$80,$80,$80
       .byte $E0,$00,$E0,$80,$80,$80,$80,$80,$80,$80,$80,$E0,$80,$E0,$80,$80
       .byte $80,$00,$27,$20,$3C,$04,$E4,$00,$3C,$00,$3F,$00,$00,$3C,$00,$3C
       .byte $00,$E4,$04,$27,$20,$3C,$00,$08,$49,$41,$49,$08,$79,$01,$CF,$08
       .byte $C9,$00,$40,$4F,$08,$49,$49,$49,$40,$79,$00,$79,$01
LFFD1: .byte $A5,$B0
LFFD3: .byte $BB,$C6
LFFD5: .byte $08,$04
LFFD7: .byte $13,$8B
LFFD9: .byte $37,$41
LFFDB: .byte $01,$02,$04,$08,$01
LFFE0: .byte $2D,$3C,$00,$4B
LFFE4: .byte $03,$06,$09,$0C,$0F
LFFE9: .byte $18,$12,$0C,$06,$03
LFFEE: .byte $5A,$6C,$7E,$90,$A2,$B4,$C6,$C6,$C6,$D8,$EA,$FC,$48,$00,$00,$F0
       .byte $00,$F0

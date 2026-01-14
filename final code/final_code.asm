
_Custom_Delay_10us:

;final_code.c,6 :: 		void Custom_Delay_10us() {
;final_code.c,8 :: 		for(i = 0; i < 3; i++);
	CLRF       R1+0
L_Custom_Delay_10us0:
	MOVLW      3
	SUBWF      R1+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_Custom_Delay_10us1
	INCF       R1+0, 1
	GOTO       L_Custom_Delay_10us0
L_Custom_Delay_10us1:
;final_code.c,9 :: 		}
L_end_Custom_Delay_10us:
	RETURN
; end of _Custom_Delay_10us

_Custom_Delay_ms:

;final_code.c,11 :: 		void Custom_Delay_ms(unsigned int ms) {
;final_code.c,13 :: 		for(i = 0; i < ms; i++) {
	CLRF       R1+0
	CLRF       R1+1
L_Custom_Delay_ms3:
	MOVF       FARG_Custom_Delay_ms_ms+1, 0
	SUBWF      R1+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__Custom_Delay_ms99
	MOVF       FARG_Custom_Delay_ms_ms+0, 0
	SUBWF      R1+0, 0
L__Custom_Delay_ms99:
	BTFSC      STATUS+0, 0
	GOTO       L_Custom_Delay_ms4
;final_code.c,14 :: 		for(j = 0; j < 220; j++);
	CLRF       R3+0
	CLRF       R3+1
L_Custom_Delay_ms6:
	MOVLW      0
	SUBWF      R3+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__Custom_Delay_ms100
	MOVLW      220
	SUBWF      R3+0, 0
L__Custom_Delay_ms100:
	BTFSC      STATUS+0, 0
	GOTO       L_Custom_Delay_ms7
	INCF       R3+0, 1
	BTFSC      STATUS+0, 2
	INCF       R3+1, 1
	GOTO       L_Custom_Delay_ms6
L_Custom_Delay_ms7:
;final_code.c,13 :: 		for(i = 0; i < ms; i++) {
	INCF       R1+0, 1
	BTFSC      STATUS+0, 2
	INCF       R1+1, 1
;final_code.c,15 :: 		}
	GOTO       L_Custom_Delay_ms3
L_Custom_Delay_ms4:
;final_code.c,16 :: 		}
L_end_Custom_Delay_ms:
	RETURN
; end of _Custom_Delay_ms

_delay_3s:

;final_code.c,18 :: 		void delay_3s() {
;final_code.c,20 :: 		for(i = 0; i < 1650; i++) {
	CLRF       R1+0
	CLRF       R1+1
L_delay_3s9:
	MOVLW      6
	SUBWF      R1+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__delay_3s102
	MOVLW      114
	SUBWF      R1+0, 0
L__delay_3s102:
	BTFSC      STATUS+0, 0
	GOTO       L_delay_3s10
;final_code.c,21 :: 		for(j = 0; j < 333; j++);
	CLRF       R3+0
	CLRF       R3+1
L_delay_3s12:
	MOVLW      1
	SUBWF      R3+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__delay_3s103
	MOVLW      77
	SUBWF      R3+0, 0
L__delay_3s103:
	BTFSC      STATUS+0, 0
	GOTO       L_delay_3s13
	INCF       R3+0, 1
	BTFSC      STATUS+0, 2
	INCF       R3+1, 1
	GOTO       L_delay_3s12
L_delay_3s13:
;final_code.c,20 :: 		for(i = 0; i < 1650; i++) {
	INCF       R1+0, 1
	BTFSC      STATUS+0, 2
	INCF       R1+1, 1
;final_code.c,22 :: 		}
	GOTO       L_delay_3s9
L_delay_3s10:
;final_code.c,23 :: 		}
L_end_delay_3s:
	RETURN
; end of _delay_3s

_PWM_Init_HW:

;final_code.c,25 :: 		void PWM_Init_HW() {
;final_code.c,26 :: 		TRISC &= 0xFD;
	MOVLW      253
	ANDWF      TRISC+0, 1
;final_code.c,27 :: 		TRISC &= 0xFB;
	MOVLW      251
	ANDWF      TRISC+0, 1
;final_code.c,28 :: 		T2CON = 0x07;
	MOVLW      7
	MOVWF      T2CON+0
;final_code.c,29 :: 		PR2 = 255;
	MOVLW      255
	MOVWF      PR2+0
;final_code.c,30 :: 		CCP1CON = 0x0C;
	MOVLW      12
	MOVWF      CCP1CON+0
;final_code.c,31 :: 		CCP2CON = 0x0C;
	MOVLW      12
	MOVWF      CCP2CON+0
;final_code.c,32 :: 		CCPR1L = 0;
	CLRF       CCPR1L+0
;final_code.c,33 :: 		CCPR2L = 0;
	CLRF       CCPR2L+0
;final_code.c,34 :: 		Custom_Delay_ms(5);
	MOVLW      5
	MOVWF      FARG_Custom_Delay_ms_ms+0
	MOVLW      0
	MOVWF      FARG_Custom_Delay_ms_ms+1
	CALL       _Custom_Delay_ms+0
;final_code.c,35 :: 		}
L_end_PWM_Init_HW:
	RETURN
; end of _PWM_Init_HW

_Stop_Car:

;final_code.c,37 :: 		void Stop_Car() {
;final_code.c,38 :: 		CCPR1L = 0;
	CLRF       CCPR1L+0
;final_code.c,39 :: 		CCPR2L = 0;
	CLRF       CCPR2L+0
;final_code.c,40 :: 		}
L_end_Stop_Car:
	RETURN
; end of _Stop_Car

_Move_Straight_Fast:

;final_code.c,42 :: 		void Move_Straight_Fast() {
;final_code.c,43 :: 		PORTA = 0x05;
	MOVLW      5
	MOVWF      PORTA+0
;final_code.c,44 :: 		CCPR1L = 65;
	MOVLW      65
	MOVWF      CCPR1L+0
;final_code.c,45 :: 		CCPR2L = 80;
	MOVLW      80
	MOVWF      CCPR2L+0
;final_code.c,46 :: 		}
L_end_Move_Straight_Fast:
	RETURN
; end of _Move_Straight_Fast

_Move_Straight_Slow:

;final_code.c,48 :: 		void Move_Straight_Slow() {
;final_code.c,49 :: 		PORTA = 0x05;
	MOVLW      5
	MOVWF      PORTA+0
;final_code.c,50 :: 		CCPR1L = 80;
	MOVLW      80
	MOVWF      CCPR1L+0
;final_code.c,51 :: 		CCPR2L = 110;
	MOVLW      110
	MOVWF      CCPR2L+0
;final_code.c,52 :: 		}
L_end_Move_Straight_Slow:
	RETURN
; end of _Move_Straight_Slow

_Turn_Right_Soft:

;final_code.c,54 :: 		void Turn_Right_Soft() {
;final_code.c,55 :: 		PORTA = 0x04;
	MOVLW      4
	MOVWF      PORTA+0
;final_code.c,56 :: 		CCPR1L = 82;
	MOVLW      82
	MOVWF      CCPR1L+0
;final_code.c,57 :: 		CCPR2L = 82;
	MOVLW      82
	MOVWF      CCPR2L+0
;final_code.c,58 :: 		}
L_end_Turn_Right_Soft:
	RETURN
; end of _Turn_Right_Soft

_Turn_Left_Soft:

;final_code.c,60 :: 		void Turn_Left_Soft() {
;final_code.c,61 :: 		PORTA = 0x01;
	MOVLW      1
	MOVWF      PORTA+0
;final_code.c,62 :: 		CCPR1L = 82;
	MOVLW      82
	MOVWF      CCPR1L+0
;final_code.c,63 :: 		CCPR2L = 82;
	MOVLW      82
	MOVWF      CCPR2L+0
;final_code.c,64 :: 		}
L_end_Turn_Left_Soft:
	RETURN
; end of _Turn_Left_Soft

_Move_T_Junction:

;final_code.c,66 :: 		void Move_T_Junction() {
;final_code.c,67 :: 		PORTA = 0x01;
	MOVLW      1
	MOVWF      PORTA+0
;final_code.c,68 :: 		CCPR1L = 50;
	MOVLW      50
	MOVWF      CCPR1L+0
;final_code.c,69 :: 		CCPR2L = 60;
	MOVLW      60
	MOVWF      CCPR2L+0
;final_code.c,70 :: 		}
L_end_Move_T_Junction:
	RETURN
; end of _Move_T_Junction

_Turn_Kick:

;final_code.c,72 :: 		void Turn_Kick() {
;final_code.c,73 :: 		CCPR1L = 90;
	MOVLW      90
	MOVWF      CCPR1L+0
;final_code.c,74 :: 		CCPR2L = 90;
	MOVLW      90
	MOVWF      CCPR2L+0
;final_code.c,75 :: 		}
L_end_Turn_Kick:
	RETURN
; end of _Turn_Kick

_Turn_Obstacle:

;final_code.c,77 :: 		void Turn_Obstacle() {
;final_code.c,78 :: 		CCPR1L = 70;
	MOVLW      70
	MOVWF      CCPR1L+0
;final_code.c,79 :: 		CCPR2L = 70;
	MOVLW      70
	MOVWF      CCPR2L+0
;final_code.c,80 :: 		}
L_end_Turn_Obstacle:
	RETURN
; end of _Turn_Obstacle

_Turn_parking:

;final_code.c,82 :: 		void Turn_parking() {
;final_code.c,83 :: 		CCPR1L = 130;
	MOVLW      130
	MOVWF      CCPR1L+0
;final_code.c,84 :: 		CCPR2L = 130;
	MOVLW      130
	MOVWF      CCPR2L+0
;final_code.c,85 :: 		}
L_end_Turn_parking:
	RETURN
; end of _Turn_parking

_read_LDR:

;final_code.c,87 :: 		unsigned int read_LDR() {
;final_code.c,89 :: 		ADCON0 = 0x29;
	MOVLW      41
	MOVWF      ADCON0+0
;final_code.c,90 :: 		ADCON0 |= 0x04;
	BSF        ADCON0+0, 2
;final_code.c,91 :: 		while(ADCON0 & 0x04);
L_read_LDR15:
	BTFSS      ADCON0+0, 2
	GOTO       L_read_LDR16
	GOTO       L_read_LDR15
L_read_LDR16:
;final_code.c,92 :: 		result = ((unsigned int)ADRESH * 256) | ADRESL;
	MOVF       ADRESH+0, 0
	MOVWF      R3+0
	CLRF       R3+1
	MOVF       R3+0, 0
	MOVWF      R0+1
	CLRF       R0+0
	MOVF       ADRESL+0, 0
	IORWF      R0+0, 1
	MOVLW      0
	IORWF      R0+1, 1
;final_code.c,93 :: 		return result;
;final_code.c,94 :: 		}
L_end_read_LDR:
	RETURN
; end of _read_LDR

_Get_Distance:

;final_code.c,96 :: 		unsigned long Get_Distance() {
;final_code.c,97 :: 		unsigned int time_cnt = 0;
	CLRF       Get_Distance_time_cnt_L0+0
	CLRF       Get_Distance_time_cnt_L0+1
;final_code.c,98 :: 		PORTD |= 0x04;
	BSF        PORTD+0, 2
;final_code.c,99 :: 		Custom_Delay_10us();
	CALL       _Custom_Delay_10us+0
;final_code.c,100 :: 		PORTD &= 0xFB;
	MOVLW      251
	ANDWF      PORTD+0, 1
;final_code.c,101 :: 		while((PORTD & 0x08) == 0) {
L_Get_Distance17:
	MOVLW      8
	ANDWF      PORTD+0, 0
	MOVWF      R1+0
	MOVF       R1+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_Get_Distance18
;final_code.c,102 :: 		time_cnt++;
	INCF       Get_Distance_time_cnt_L0+0, 1
	BTFSC      STATUS+0, 2
	INCF       Get_Distance_time_cnt_L0+1, 1
;final_code.c,103 :: 		if(time_cnt > 2000) return 999;
	MOVF       Get_Distance_time_cnt_L0+1, 0
	SUBLW      7
	BTFSS      STATUS+0, 2
	GOTO       L__Get_Distance116
	MOVF       Get_Distance_time_cnt_L0+0, 0
	SUBLW      208
L__Get_Distance116:
	BTFSC      STATUS+0, 0
	GOTO       L_Get_Distance19
	MOVLW      231
	MOVWF      R0+0
	MOVLW      3
	MOVWF      R0+1
	CLRF       R0+2
	CLRF       R0+3
	GOTO       L_end_Get_Distance
L_Get_Distance19:
;final_code.c,104 :: 		}
	GOTO       L_Get_Distance17
L_Get_Distance18:
;final_code.c,105 :: 		time_cnt = 0;
	CLRF       Get_Distance_time_cnt_L0+0
	CLRF       Get_Distance_time_cnt_L0+1
;final_code.c,106 :: 		while((PORTD & 0x08) != 0) {
L_Get_Distance20:
	MOVLW      8
	ANDWF      PORTD+0, 0
	MOVWF      R1+0
	MOVF       R1+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_Get_Distance21
;final_code.c,107 :: 		Custom_Delay_10us();
	CALL       _Custom_Delay_10us+0
;final_code.c,108 :: 		time_cnt++;
	INCF       Get_Distance_time_cnt_L0+0, 1
	BTFSC      STATUS+0, 2
	INCF       Get_Distance_time_cnt_L0+1, 1
;final_code.c,109 :: 		if(time_cnt > 2000) return 999;
	MOVF       Get_Distance_time_cnt_L0+1, 0
	SUBLW      7
	BTFSS      STATUS+0, 2
	GOTO       L__Get_Distance117
	MOVF       Get_Distance_time_cnt_L0+0, 0
	SUBLW      208
L__Get_Distance117:
	BTFSC      STATUS+0, 0
	GOTO       L_Get_Distance22
	MOVLW      231
	MOVWF      R0+0
	MOVLW      3
	MOVWF      R0+1
	CLRF       R0+2
	CLRF       R0+3
	GOTO       L_end_Get_Distance
L_Get_Distance22:
;final_code.c,110 :: 		}
	GOTO       L_Get_Distance20
L_Get_Distance21:
;final_code.c,111 :: 		return (unsigned long)(time_cnt * 10) / 58;
	MOVF       Get_Distance_time_cnt_L0+0, 0
	MOVWF      R0+0
	MOVF       Get_Distance_time_cnt_L0+1, 0
	MOVWF      R0+1
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	CALL       _Mul_16X16_U+0
	MOVLW      0
	MOVWF      R0+2
	MOVWF      R0+3
	MOVLW      58
	MOVWF      R4+0
	CLRF       R4+1
	CLRF       R4+2
	CLRF       R4+3
	CALL       _Div_32x32_U+0
;final_code.c,112 :: 		}
L_end_Get_Distance:
	RETURN
; end of _Get_Distance

_Raise_Flag:

;final_code.c,114 :: 		void Raise_Flag() {
;final_code.c,117 :: 		TRISD &= 0xBF;
	MOVLW      191
	ANDWF      TRISD+0, 1
;final_code.c,118 :: 		for(i=0; i<100; i++) {
	CLRF       Raise_Flag_i_L0+0
	CLRF       Raise_Flag_i_L0+1
L_Raise_Flag23:
	MOVLW      0
	SUBWF      Raise_Flag_i_L0+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__Raise_Flag119
	MOVLW      100
	SUBWF      Raise_Flag_i_L0+0, 0
L__Raise_Flag119:
	BTFSC      STATUS+0, 0
	GOTO       L_Raise_Flag24
;final_code.c,119 :: 		PORTD |= 0x40;
	BSF        PORTD+0, 6
;final_code.c,120 :: 		for(k=0; k<250; k++);
	CLRF       Raise_Flag_k_L0+0
	CLRF       Raise_Flag_k_L0+1
L_Raise_Flag26:
	MOVLW      0
	SUBWF      Raise_Flag_k_L0+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__Raise_Flag120
	MOVLW      250
	SUBWF      Raise_Flag_k_L0+0, 0
L__Raise_Flag120:
	BTFSC      STATUS+0, 0
	GOTO       L_Raise_Flag27
	INCF       Raise_Flag_k_L0+0, 1
	BTFSC      STATUS+0, 2
	INCF       Raise_Flag_k_L0+1, 1
	GOTO       L_Raise_Flag26
L_Raise_Flag27:
;final_code.c,121 :: 		PORTD &= 0xBF;
	MOVLW      191
	ANDWF      PORTD+0, 1
;final_code.c,122 :: 		Custom_Delay_ms(18);
	MOVLW      18
	MOVWF      FARG_Custom_Delay_ms_ms+0
	MOVLW      0
	MOVWF      FARG_Custom_Delay_ms_ms+1
	CALL       _Custom_Delay_ms+0
;final_code.c,118 :: 		for(i=0; i<100; i++) {
	INCF       Raise_Flag_i_L0+0, 1
	BTFSC      STATUS+0, 2
	INCF       Raise_Flag_i_L0+1, 1
;final_code.c,123 :: 		}
	GOTO       L_Raise_Flag23
L_Raise_Flag24:
;final_code.c,124 :: 		}
L_end_Raise_Flag:
	RETURN
; end of _Raise_Flag

_Execute_Parking:

;final_code.c,126 :: 		void Execute_Parking() {
;final_code.c,127 :: 		PORTA = 0x04;
	MOVLW      4
	MOVWF      PORTA+0
;final_code.c,128 :: 		Turn_parking();
	CALL       _Turn_parking+0
;final_code.c,129 :: 		Stop_Car();
	CALL       _Stop_Car+0
;final_code.c,130 :: 		PORTA = 0x00;
	CLRF       PORTA+0
;final_code.c,131 :: 		Custom_Delay_ms(900);
	MOVLW      132
	MOVWF      FARG_Custom_Delay_ms_ms+0
	MOVLW      3
	MOVWF      FARG_Custom_Delay_ms_ms+1
	CALL       _Custom_Delay_ms+0
;final_code.c,132 :: 		Raise_Flag();
	CALL       _Raise_Flag+0
;final_code.c,133 :: 		while(1) {
L_Execute_Parking29:
;final_code.c,134 :: 		PORTD |= 0x02;
	BSF        PORTD+0, 1
;final_code.c,135 :: 		Custom_Delay_ms(200);
	MOVLW      200
	MOVWF      FARG_Custom_Delay_ms_ms+0
	CLRF       FARG_Custom_Delay_ms_ms+1
	CALL       _Custom_Delay_ms+0
;final_code.c,136 :: 		PORTD &= 0xFD;
	MOVLW      253
	ANDWF      PORTD+0, 1
;final_code.c,137 :: 		Custom_Delay_ms(200);
	MOVLW      200
	MOVWF      FARG_Custom_Delay_ms_ms+0
	CLRF       FARG_Custom_Delay_ms_ms+1
	CALL       _Custom_Delay_ms+0
;final_code.c,138 :: 		Stop_Car();
	CALL       _Stop_Car+0
;final_code.c,139 :: 		}
	GOTO       L_Execute_Parking29
;final_code.c,140 :: 		}
L_end_Execute_Parking:
	RETURN
; end of _Execute_Parking

_main:

;final_code.c,142 :: 		void main() {
;final_code.c,144 :: 		unsigned int straight_counter = 0;
	CLRF       main_straight_counter_L0+0
	CLRF       main_straight_counter_L0+1
;final_code.c,147 :: 		ADCON1 = 0x80;
	MOVLW      128
	MOVWF      ADCON1+0
;final_code.c,148 :: 		TRISA = 0x00;
	CLRF       TRISA+0
;final_code.c,149 :: 		TRISC = 0x00;
	CLRF       TRISC+0
;final_code.c,150 :: 		TRISB = 0x07;
	MOVLW      7
	MOVWF      TRISB+0
;final_code.c,151 :: 		TRISE = 0x01;
	MOVLW      1
	MOVWF      TRISE+0
;final_code.c,152 :: 		TRISD = 0x38;
	MOVLW      56
	MOVWF      TRISD+0
;final_code.c,154 :: 		PORTA = 0x00;
	CLRF       PORTA+0
;final_code.c,155 :: 		PORTC = 0x00;
	CLRF       PORTC+0
;final_code.c,156 :: 		PORTD = 0x00;
	CLRF       PORTD+0
;final_code.c,158 :: 		PWM_Init_HW();
	CALL       _PWM_Init_HW+0
;final_code.c,159 :: 		Stop_Car();
	CALL       _Stop_Car+0
;final_code.c,160 :: 		delay_3s();
	CALL       _delay_3s+0
;final_code.c,161 :: 		PORTD |= 0x01;
	BSF        PORTD+0, 0
;final_code.c,163 :: 		while(1) {
L_main31:
;final_code.c,164 :: 		floor_black = PORTB & 0x01;
	MOVLW      1
	ANDWF      PORTB+0, 0
	MOVWF      main_floor_black_L0+0
;final_code.c,165 :: 		left_black  = PORTB & 0x02;
	MOVLW      2
	ANDWF      PORTB+0, 0
	MOVWF      main_left_black_L0+0
;final_code.c,166 :: 		right_black = PORTB & 0x04;
	MOVLW      4
	ANDWF      PORTB+0, 0
	MOVWF      main_right_black_L0+0
;final_code.c,168 :: 		ldr_value = read_LDR();
	CALL       _read_LDR+0
	MOVF       R0+0, 0
	MOVWF      main_ldr_value_L0+0
	MOVF       R0+1, 0
	MOVWF      main_ldr_value_L0+1
;final_code.c,170 :: 		if(stage == 1) {
	MOVLW      0
	XORWF      _stage+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main123
	MOVLW      1
	XORWF      _stage+0, 0
L__main123:
	BTFSS      STATUS+0, 2
	GOTO       L_main33
;final_code.c,171 :: 		if(ldr_value > 400) {
	MOVF       main_ldr_value_L0+1, 0
	SUBLW      1
	BTFSS      STATUS+0, 2
	GOTO       L__main124
	MOVF       main_ldr_value_L0+0, 0
	SUBLW      144
L__main124:
	BTFSC      STATUS+0, 0
	GOTO       L_main34
;final_code.c,172 :: 		PORTD |= 0x02;
	BSF        PORTD+0, 1
;final_code.c,173 :: 		tunnel_flag = 1;
	MOVLW      1
	MOVWF      _tunnel_flag+0
;final_code.c,174 :: 		exit_timer = 0;
	CLRF       _exit_timer+0
	CLRF       _exit_timer+1
;final_code.c,175 :: 		if(right_black && !left_black) {
	MOVF       main_right_black_L0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main37
	MOVF       main_left_black_L0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main37
L__main96:
;final_code.c,176 :: 		Turn_Right_Soft();
	CALL       _Turn_Right_Soft+0
;final_code.c,177 :: 		}
	GOTO       L_main38
L_main37:
;final_code.c,178 :: 		else if(left_black && !right_black) {
	MOVF       main_left_black_L0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main41
	MOVF       main_right_black_L0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main41
L__main95:
;final_code.c,179 :: 		Turn_Left_Soft();
	CALL       _Turn_Left_Soft+0
;final_code.c,180 :: 		}
	GOTO       L_main42
L_main41:
;final_code.c,182 :: 		PORTA = 0x05;
	MOVLW      5
	MOVWF      PORTA+0
;final_code.c,183 :: 		CCPR1L = 85;
	MOVLW      85
	MOVWF      CCPR1L+0
;final_code.c,184 :: 		CCPR2L = 105;
	MOVLW      105
	MOVWF      CCPR2L+0
;final_code.c,185 :: 		}
L_main42:
L_main38:
;final_code.c,186 :: 		}
	GOTO       L_main43
L_main34:
;final_code.c,188 :: 		PORTD &= 0xFD;
	MOVLW      253
	ANDWF      PORTD+0, 1
;final_code.c,189 :: 		if(tunnel_flag == 1) {
	MOVF       _tunnel_flag+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_main44
;final_code.c,190 :: 		exit_timer++;
	INCF       _exit_timer+0, 1
	BTFSC      STATUS+0, 2
	INCF       _exit_timer+1, 1
;final_code.c,191 :: 		if(exit_timer > 50) {
	MOVF       _exit_timer+1, 0
	SUBLW      0
	BTFSS      STATUS+0, 2
	GOTO       L__main125
	MOVF       _exit_timer+0, 0
	SUBLW      50
L__main125:
	BTFSC      STATUS+0, 0
	GOTO       L_main45
;final_code.c,192 :: 		stage = 2;
	MOVLW      2
	MOVWF      _stage+0
	MOVLW      0
	MOVWF      _stage+1
;final_code.c,193 :: 		Stop_Car();
	CALL       _Stop_Car+0
;final_code.c,194 :: 		PORTA = 0x00;
	CLRF       PORTA+0
;final_code.c,195 :: 		Custom_Delay_ms(800);
	MOVLW      32
	MOVWF      FARG_Custom_Delay_ms_ms+0
	MOVLW      3
	MOVWF      FARG_Custom_Delay_ms_ms+1
	CALL       _Custom_Delay_ms+0
;final_code.c,196 :: 		Move_Straight_Slow();
	CALL       _Move_Straight_Slow+0
;final_code.c,197 :: 		Custom_Delay_ms(200);
	MOVLW      200
	MOVWF      FARG_Custom_Delay_ms_ms+0
	CLRF       FARG_Custom_Delay_ms_ms+1
	CALL       _Custom_Delay_ms+0
;final_code.c,198 :: 		}
L_main45:
;final_code.c,199 :: 		}
	GOTO       L_main46
L_main44:
;final_code.c,201 :: 		if(!left_black && !right_black) {
	MOVF       main_left_black_L0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main49
	MOVF       main_right_black_L0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main49
L__main94:
;final_code.c,202 :: 		if(straight_counter < 120) {
	MOVLW      0
	SUBWF      main_straight_counter_L0+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main126
	MOVLW      120
	SUBWF      main_straight_counter_L0+0, 0
L__main126:
	BTFSC      STATUS+0, 0
	GOTO       L_main50
;final_code.c,203 :: 		Move_Straight_Fast();
	CALL       _Move_Straight_Fast+0
;final_code.c,204 :: 		straight_counter++;
	INCF       main_straight_counter_L0+0, 1
	BTFSC      STATUS+0, 2
	INCF       main_straight_counter_L0+1, 1
;final_code.c,205 :: 		} else {
	GOTO       L_main51
L_main50:
;final_code.c,206 :: 		Move_Straight_Slow();
	CALL       _Move_Straight_Slow+0
;final_code.c,207 :: 		}
L_main51:
;final_code.c,208 :: 		}
	GOTO       L_main52
L_main49:
;final_code.c,209 :: 		else if(right_black && !left_black) {
	MOVF       main_right_black_L0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main55
	MOVF       main_left_black_L0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main55
L__main93:
;final_code.c,210 :: 		Turn_Right_Soft();
	CALL       _Turn_Right_Soft+0
;final_code.c,211 :: 		straight_counter = 0;
	CLRF       main_straight_counter_L0+0
	CLRF       main_straight_counter_L0+1
;final_code.c,212 :: 		}
	GOTO       L_main56
L_main55:
;final_code.c,213 :: 		else if(left_black && !right_black) {
	MOVF       main_left_black_L0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main59
	MOVF       main_right_black_L0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main59
L__main92:
;final_code.c,214 :: 		Turn_Left_Soft();
	CALL       _Turn_Left_Soft+0
;final_code.c,215 :: 		straight_counter = 0;
	CLRF       main_straight_counter_L0+0
	CLRF       main_straight_counter_L0+1
;final_code.c,216 :: 		}
	GOTO       L_main60
L_main59:
;final_code.c,218 :: 		straight_counter = 0;
	CLRF       main_straight_counter_L0+0
	CLRF       main_straight_counter_L0+1
;final_code.c,219 :: 		PORTA = 0x01;
	MOVLW      1
	MOVWF      PORTA+0
;final_code.c,220 :: 		CCPR1L = 60;
	MOVLW      60
	MOVWF      CCPR1L+0
;final_code.c,221 :: 		CCPR2L = 90;
	MOVLW      90
	MOVWF      CCPR2L+0
;final_code.c,222 :: 		Custom_Delay_ms(200);
	MOVLW      200
	MOVWF      FARG_Custom_Delay_ms_ms+0
	CLRF       FARG_Custom_Delay_ms_ms+1
	CALL       _Custom_Delay_ms+0
;final_code.c,223 :: 		}
L_main60:
L_main56:
L_main52:
;final_code.c,224 :: 		}
L_main46:
;final_code.c,225 :: 		}
L_main43:
;final_code.c,226 :: 		}
	GOTO       L_main61
L_main33:
;final_code.c,227 :: 		else if(stage == 2) {
	MOVLW      0
	XORWF      _stage+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main127
	MOVLW      2
	XORWF      _stage+0, 0
L__main127:
	BTFSS      STATUS+0, 2
	GOTO       L_main62
;final_code.c,228 :: 		if(left_black && right_black && !floor_black) {
	MOVF       main_left_black_L0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main65
	MOVF       main_right_black_L0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main65
	MOVF       main_floor_black_L0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main65
L__main91:
;final_code.c,229 :: 		stage = 3;
	MOVLW      3
	MOVWF      _stage+0
	MOVLW      0
	MOVWF      _stage+1
;final_code.c,230 :: 		Execute_Parking();
	CALL       _Execute_Parking+0
;final_code.c,231 :: 		}
	GOTO       L_main66
L_main65:
;final_code.c,232 :: 		else if(right_black && !left_black) {
	MOVF       main_right_black_L0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main69
	MOVF       main_left_black_L0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main69
L__main90:
;final_code.c,233 :: 		Turn_Right_Soft();
	CALL       _Turn_Right_Soft+0
;final_code.c,234 :: 		}
	GOTO       L_main70
L_main69:
;final_code.c,235 :: 		else if(left_black && !right_black) {
	MOVF       main_left_black_L0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main73
	MOVF       main_right_black_L0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main73
L__main89:
;final_code.c,236 :: 		Turn_Left_Soft();
	CALL       _Turn_Left_Soft+0
;final_code.c,237 :: 		}
	GOTO       L_main74
L_main73:
;final_code.c,238 :: 		else if((PORTD & 0x20) == 0) {
	MOVLW      32
	ANDWF      PORTD+0, 0
	MOVWF      R1+0
	MOVF       R1+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main75
;final_code.c,239 :: 		PORTA = 0x01;
	MOVLW      1
	MOVWF      PORTA+0
;final_code.c,240 :: 		Turn_Kick();
	CALL       _Turn_Kick+0
;final_code.c,241 :: 		Custom_Delay_ms(25);
	MOVLW      25
	MOVWF      FARG_Custom_Delay_ms_ms+0
	MOVLW      0
	MOVWF      FARG_Custom_Delay_ms_ms+1
	CALL       _Custom_Delay_ms+0
;final_code.c,242 :: 		Move_Straight_Slow();
	CALL       _Move_Straight_Slow+0
;final_code.c,243 :: 		}
	GOTO       L_main76
L_main75:
;final_code.c,244 :: 		else if((PORTD & 0x10) == 0) {
	MOVLW      16
	ANDWF      PORTD+0, 0
	MOVWF      R1+0
	MOVF       R1+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main77
;final_code.c,245 :: 		PORTA = 0x04;
	MOVLW      4
	MOVWF      PORTA+0
;final_code.c,246 :: 		Turn_Kick();
	CALL       _Turn_Kick+0
;final_code.c,247 :: 		Custom_Delay_ms(25);
	MOVLW      25
	MOVWF      FARG_Custom_Delay_ms_ms+0
	MOVLW      0
	MOVWF      FARG_Custom_Delay_ms_ms+1
	CALL       _Custom_Delay_ms+0
;final_code.c,248 :: 		Move_Straight_Slow();
	CALL       _Move_Straight_Slow+0
;final_code.c,249 :: 		}
	GOTO       L_main78
L_main77:
;final_code.c,251 :: 		distance_val = Get_Distance();
	CALL       _Get_Distance+0
	MOVF       R0+0, 0
	MOVWF      _distance_val+0
	MOVF       R0+1, 0
	MOVWF      _distance_val+1
	MOVF       R0+2, 0
	MOVWF      _distance_val+2
	MOVF       R0+3, 0
	MOVWF      _distance_val+3
;final_code.c,252 :: 		if(distance_val < 12 && distance_val > 1) {
	MOVLW      0
	SUBWF      R0+3, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main128
	MOVLW      0
	SUBWF      R0+2, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main128
	MOVLW      0
	SUBWF      R0+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main128
	MOVLW      12
	SUBWF      R0+0, 0
L__main128:
	BTFSC      STATUS+0, 0
	GOTO       L_main81
	MOVF       _distance_val+3, 0
	SUBLW      0
	BTFSS      STATUS+0, 2
	GOTO       L__main129
	MOVF       _distance_val+2, 0
	SUBLW      0
	BTFSS      STATUS+0, 2
	GOTO       L__main129
	MOVF       _distance_val+1, 0
	SUBLW      0
	BTFSS      STATUS+0, 2
	GOTO       L__main129
	MOVF       _distance_val+0, 0
	SUBLW      1
L__main129:
	BTFSC      STATUS+0, 0
	GOTO       L_main81
L__main88:
;final_code.c,253 :: 		while(distance_val < 20 && distance_val > 1) {
L_main82:
	MOVLW      0
	SUBWF      _distance_val+3, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main130
	MOVLW      0
	SUBWF      _distance_val+2, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main130
	MOVLW      0
	SUBWF      _distance_val+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main130
	MOVLW      20
	SUBWF      _distance_val+0, 0
L__main130:
	BTFSC      STATUS+0, 0
	GOTO       L_main83
	MOVF       _distance_val+3, 0
	SUBLW      0
	BTFSS      STATUS+0, 2
	GOTO       L__main131
	MOVF       _distance_val+2, 0
	SUBLW      0
	BTFSS      STATUS+0, 2
	GOTO       L__main131
	MOVF       _distance_val+1, 0
	SUBLW      0
	BTFSS      STATUS+0, 2
	GOTO       L__main131
	MOVF       _distance_val+0, 0
	SUBLW      1
L__main131:
	BTFSC      STATUS+0, 0
	GOTO       L_main83
L__main87:
;final_code.c,254 :: 		Stop_Car();
	CALL       _Stop_Car+0
;final_code.c,255 :: 		PORTA = 0x00;
	CLRF       PORTA+0
;final_code.c,256 :: 		Custom_Delay_ms(10);
	MOVLW      10
	MOVWF      FARG_Custom_Delay_ms_ms+0
	MOVLW      0
	MOVWF      FARG_Custom_Delay_ms_ms+1
	CALL       _Custom_Delay_ms+0
;final_code.c,257 :: 		PORTA = 0x04;
	MOVLW      4
	MOVWF      PORTA+0
;final_code.c,258 :: 		Turn_Obstacle();
	CALL       _Turn_Obstacle+0
;final_code.c,259 :: 		Custom_Delay_ms(180);
	MOVLW      180
	MOVWF      FARG_Custom_Delay_ms_ms+0
	CLRF       FARG_Custom_Delay_ms_ms+1
	CALL       _Custom_Delay_ms+0
;final_code.c,260 :: 		Stop_Car();
	CALL       _Stop_Car+0
;final_code.c,261 :: 		PORTA = 0x00;
	CLRF       PORTA+0
;final_code.c,262 :: 		Custom_Delay_ms(10);
	MOVLW      10
	MOVWF      FARG_Custom_Delay_ms_ms+0
	MOVLW      0
	MOVWF      FARG_Custom_Delay_ms_ms+1
	CALL       _Custom_Delay_ms+0
;final_code.c,263 :: 		distance_val = Get_Distance();
	CALL       _Get_Distance+0
	MOVF       R0+0, 0
	MOVWF      _distance_val+0
	MOVF       R0+1, 0
	MOVWF      _distance_val+1
	MOVF       R0+2, 0
	MOVWF      _distance_val+2
	MOVF       R0+3, 0
	MOVWF      _distance_val+3
;final_code.c,264 :: 		}
	GOTO       L_main82
L_main83:
;final_code.c,265 :: 		Move_Straight_Slow();
	CALL       _Move_Straight_Slow+0
;final_code.c,266 :: 		}
	GOTO       L_main86
L_main81:
;final_code.c,268 :: 		Move_Straight_Slow();
	CALL       _Move_Straight_Slow+0
;final_code.c,269 :: 		}
L_main86:
;final_code.c,270 :: 		}
L_main78:
L_main76:
L_main74:
L_main70:
L_main66:
;final_code.c,271 :: 		}
L_main62:
L_main61:
;final_code.c,272 :: 		}
	GOTO       L_main31
;final_code.c,273 :: 		}
L_end_main:
	GOTO       $+0
; end of _main

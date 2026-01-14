unsigned int stage = 1;
unsigned char tunnel_flag = 0;
unsigned long distance_val;
unsigned int exit_timer = 0;

void Custom_Delay_10us() {
    unsigned char i;
    for(i = 0; i < 3; i++);
}

void Custom_Delay_ms(unsigned int ms) {
    unsigned int i, j;
    for(i = 0; i < ms; i++) {
        for(j = 0; j < 220; j++);
    }
}

void delay_3s() {
    unsigned int i, j;
    for(i = 0; i < 1650; i++) {
        for(j = 0; j < 333; j++);
    }
}

void PWM_Init_HW() {
    TRISC &= 0xFD;
    TRISC &= 0xFB;
    T2CON = 0x07;
    PR2 = 255;
    CCP1CON = 0x0C;
    CCP2CON = 0x0C;
    CCPR1L = 0;
    CCPR2L = 0;
    Custom_Delay_ms(5);
}

void Stop_Car() {
    CCPR1L = 0;
    CCPR2L = 0;
}

void Move_Straight_Fast() {
    PORTA = 0x05;
    CCPR1L = 65;
    CCPR2L = 80;
}

void Move_Straight_Slow() {
    PORTA = 0x05;
    CCPR1L = 80;
    CCPR2L = 110;
}

void Turn_Right_Soft() {
    PORTA = 0x04;
    CCPR1L = 82;
    CCPR2L = 82;
}

void Turn_Left_Soft() {
    PORTA = 0x01;
    CCPR1L = 82;
    CCPR2L = 82;
}

void Move_T_Junction() {
    PORTA = 0x01;
    CCPR1L = 50;
    CCPR2L = 60;
}

void Turn_Kick() {
    CCPR1L = 90;
    CCPR2L = 90;
}

void Turn_Obstacle() {
    CCPR1L = 70;
    CCPR2L = 70;
}

void Turn_parking() {
    CCPR1L = 130;
    CCPR2L = 130;
}

unsigned int read_LDR() {
    unsigned int result;
    ADCON0 = 0x29;
    ADCON0 |= 0x04;
    while(ADCON0 & 0x04);
    result = ((unsigned int)ADRESH * 256) | ADRESL;
    return result;
}

unsigned long Get_Distance() {
    unsigned int time_cnt = 0;
    PORTD |= 0x04;
    Custom_Delay_10us();
    PORTD &= 0xFB;
    while((PORTD & 0x08) == 0) {
        time_cnt++;
        if(time_cnt > 2000) return 999;
    }
    time_cnt = 0;
    while((PORTD & 0x08) != 0) {
        Custom_Delay_10us();
        time_cnt++;
        if(time_cnt > 2000) return 999;
    }
    return (unsigned long)(time_cnt * 10) / 58;
}

void Raise_Flag() {
    unsigned int i;
    unsigned int k;
    TRISD &= 0xBF;
    for(i=0; i<100; i++) {
        PORTD |= 0x40;
        for(k=0; k<250; k++);
        PORTD &= 0xBF;
        Custom_Delay_ms(18);
    }
}

void Execute_Parking() {
    PORTA = 0x04;
    Turn_parking();
    Stop_Car();
    PORTA = 0x00;
    Custom_Delay_ms(900);
    Raise_Flag();
    while(1) {
        PORTD |= 0x02;
        Custom_Delay_ms(200);
        PORTD &= 0xFD;
        Custom_Delay_ms(200);
        Stop_Car();
    }
}

void main() {
    unsigned char left_black, right_black, floor_black;
    unsigned int straight_counter = 0;
    unsigned int ldr_value;

    ADCON1 = 0x80;
    TRISA = 0x00;
    TRISC = 0x00;
    TRISB = 0x07;
    TRISE = 0x01;
    TRISD = 0x38;

    PORTA = 0x00;
    PORTC = 0x00;
    PORTD = 0x00;

    PWM_Init_HW();
    Stop_Car();
    delay_3s();
    PORTD |= 0x01;

    while(1) {
        floor_black = PORTB & 0x01;
        left_black  = PORTB & 0x02;
        right_black = PORTB & 0x04;

        ldr_value = read_LDR();

        if(stage == 1) {
            if(ldr_value > 400) {
                PORTD |= 0x02;
                tunnel_flag = 1;
                exit_timer = 0;
                if(right_black && !left_black) {
                      Turn_Right_Soft();
                }
                else if(left_black && !right_black) {
                      Turn_Left_Soft();
                }
                else {
                      PORTA = 0x05;
                      CCPR1L = 85;
                      CCPR2L = 105;
                }
            }
            else {
                PORTD &= 0xFD;
                if(tunnel_flag == 1) {
                    exit_timer++;
                    if(exit_timer > 50) {
                        stage = 2;
                        Stop_Car();
                        PORTA = 0x00;
                        Custom_Delay_ms(800);
                        Move_Straight_Slow();
                        Custom_Delay_ms(200);
                    }
                }
                else {
                    if(!left_black && !right_black) {
                        if(straight_counter < 120) {
                            Move_Straight_Fast();
                            straight_counter++;
                        } else {
                            Move_Straight_Slow();
                        }
                    }
                    else if(right_black && !left_black) {
                        Turn_Right_Soft();
                        straight_counter = 0;
                    }
                    else if(left_black && !right_black) {
                        Turn_Left_Soft();
                        straight_counter = 0;
                    }
                    else {
                        straight_counter = 0;
                        PORTA = 0x01;
                        CCPR1L = 60;
                        CCPR2L = 90;
                        Custom_Delay_ms(200);
                    }
                }
            }
        }
        else if(stage == 2) {
            if(left_black && right_black && !floor_black) {
                stage = 3;
                Execute_Parking();
            }
            else if(right_black && !left_black) {
                Turn_Right_Soft();
            }
            else if(left_black && !right_black) {
                Turn_Left_Soft();
            }
            else if((PORTD & 0x20) == 0) {
                PORTA = 0x01;
                Turn_Kick();
                Custom_Delay_ms(25);
                Move_Straight_Slow();
            }
            else if((PORTD & 0x10) == 0) {
                PORTA = 0x04;
                Turn_Kick();
                Custom_Delay_ms(25);
                Move_Straight_Slow();
            }
            else {
                distance_val = Get_Distance();
                if(distance_val < 12 && distance_val > 1) {
                    while(distance_val < 20 && distance_val > 1) {
                        Stop_Car();
                        PORTA = 0x00;
                        Custom_Delay_ms(10);
                        PORTA = 0x04;
                        Turn_Obstacle();
                        Custom_Delay_ms(180);
                        Stop_Car();
                        PORTA = 0x00;
                        Custom_Delay_ms(10);
                        distance_val = Get_Distance();
                    }
                    Move_Straight_Slow();
                }
                else {
                    Move_Straight_Slow();
                }
            }
        }
    }
}
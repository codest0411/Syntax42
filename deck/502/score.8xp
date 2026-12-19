:ClrHome
:6*7->S
:Disp "SCORE:",S
:0->A:1->B
:For(I,1,7)
:A+B->T:B->A:T->B
:End
:Disp "FIB7:",A
:29->N:1->P
:For(D,2,int(sqrt(N)))
:If remainder(N,D)=0:0->P
:End
:Disp "PRIME29:",P
:1->F
:For(I,2,6):F*I->F:End
:Disp "FACT6:",F
:{5,1,9,3,7,2}->L1
:SortA(L1)
:Disp "MINMAX:",min(L1),max(L1)
:Disp "GCD:",gcd(42,30)
:35->G
:If G<S:Disp "HIGHER"
:If G>S:Disp "LOWER"
:If G=S:Disp "CORRECT"
:100*9/5+32->C
:Disp "100C->F:",C
:If remainder(S,2)=0:Disp "EVEN"
:If remainder(S,2)!=0:Disp "ODD"
:84/2->R
:Disp "CALC:",R

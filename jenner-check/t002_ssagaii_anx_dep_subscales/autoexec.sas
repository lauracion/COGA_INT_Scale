/* cap input rows for the captured run */
options obs=100;

/* stand-in for the author's source libraries (E:\...\COGA data): 40 synthetic respondents,
   item codes drawn deterministically from the SSAGA answer codes 1, 5, 9 and missing */
libname master '.';
libname d '.';

data master.allssaga2rv1;
  array c{6} _temporary_ (5 1 5 . 9 5);
  array v{*} DM1 DM4 DM8A DM17b AL6 AL17 AG1 AG2_1 AG2_2 AG2_3 AG2_4 AG2_5 AG2a AG2c AG3A_1-AG3A_9 AG3b 
    AG4 AG4a AG4b AG4c PN1 PN2a PN2b PN3 PN3a PN3a1 PN3b PN3b1 PN3c PN3c1 PN4_1 PN4_2 PN4_3 
    PN4_4 PN4_5 PN4_6 PN4_7 PN4_8 PN4_9 PN4_10 PN4_11 PN4_12 PN4_13 PN5 PN6 SP1_1 SP1_2 SP1_3 
    SP1_4 SP1_5 SP1_6 SP2 SP2a SP2b SP1CODE OC1 OC1a OC1b OC1d OC2 OC3 OC4 OC9 OC9A OC9B OC10 
    OC11 PT1 PT1d PT2 PT3 PT4 PT5 PT6 PT8 PT9 PT10 PT11 PT12 PT13 PT14 PT16 PT17 PT18 PT19 
    PT20 PT22 DP1 DP2 DPB12 DPB12a DPB12b DPB18 DPB14a DPB14b DPB15 DPB15f DPB16 DPB17 DPB19 
    DPB20 DPB21 DPB22 DPB23 DP34 DP34b1 DP34b2 DP34b3 DP34b4 DP34b5 DP34b6 DP34b7 DP34b8 
    DP34b9 dpa5b dpa5d dpa6a dpa7 dpa9 dpa10 dpb5e dpb6f dpb7a dpb9a dpa10a dpb10b dpa8a 
    dpa25e dpb8b dpb25e SU1 SU1a SU1b SU2 SU5 SU9_1 SU9_2 SU9_3 SU9_4 SU9_5 SU9_6 DPB23a 
    DPB23b ;
  do _i=1 to 40;
    IND_ID=1000000+_i;
    do _j=1 to dim(v);
      v{_j}=c{mod(_i*7+_j*13+_i*_j,6)+1};
    end;
    DM4=18+_i;
    DM8A=mod(_i,7)+1;
    DM17b=mod(_i,5)+1;
    output;
  end;
  drop _i _j;
run;

data master.alldx_saga2rv3;
  array c{7} _temporary_ (1 1 5 1 . 9 1);
  array v{*} agd4dx pnd4dx pnd4numsx spd4dx occpd4dx ocobd4dx ptd4dx ptd4bsx ptd4csx ptd4dsx dpd4dx 
    dpd4sx ald4abdx ald4absx ald4dpdx ald4dpsx ;
  do _i=1 to 40;
    IND_ID=1000000+_i;
    do _j=1 to dim(v);
      v{_j}=c{mod(_i*5+_j*11+_i*_j,7)+1};
    end;
    output;
  end;
  drop _i _j;
run;

data master.allmaster;
  do _i=1 to 40;
    IND_ID=1000000+_i;
    if mod(_i,9)=0 then saga2_dt=.; else saga2_dt=15000+_i*20;
    output;
  end;
  drop _i;
run;

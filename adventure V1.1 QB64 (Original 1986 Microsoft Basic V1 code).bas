$Debug
Rem $EXEICON = 'path/to/icon-image'
_Title "The Adventure"

10 Rem ***********************************
20 Rem * ADVENTURE v1.1                  *
30 Rem * SIMON ROUND                     *
35 Rem * EMail: thedysk@gmail.com        *
40 Rem * COPYRIGHT (c) 1986, 2022, 2026  *
50 Rem ***********************************
60 Randomize Timer
70 Dim W$(80): Dim LOBJ$(7): Dim LLAT(7): Dim LLON(7)
80 Cls: Cls 1
90 Screen 12
100 Restore Map
110 For A = 1 To 80
    120 Read MapLn$
    130 Let W$(A) = W$(A) + String$(12, ".") + MapLn$ + String$(12, ".")
140 Next A
150 Let LAT = 24: Let LON = 89
160 Let GD = 100: Let PW = 1000: Let GK = 0: Dim OBJ$(4): Let t = 0: Let LC$ = "SOLID GROUND"
170 Restore Objects: For A = 1 To 7: Read LOBJ$(A), LLAT(A), LLON(A): Next A
180 Restore Introscreen
181 Locate 1, 1
182 For x = 1 To 19: Read IntroLn$: Print IntroLn$: Next x
183 Print "": Print "": Print "                         Press any key to continue"
184 If InKey$ = "" Then GoTo 184
190 Print "": Print "": Input "                        ARE YOU MALE OR FEMALE (M/F) "; SX$: SX$ = UCase$(SX$): Print
200 If SX$ = "M" Or SX$ = "F" Then 220
210 GoTo 190
215 Rem display instructions
220 Cls: GoSub 370
225 ' initial setup of play screen
230 GoSub 480: GoSub 740: GoSub 780: Locate 7, 40: Print "O": Locate 23, 28: Print "LOCATION = "; LC$: GoTo 290
240 GoSub 840: Locate 23, 39: Print "         ": Locate 23, 39: Print "               ": Locate 23, 39: Print LC$ 'MAKE A MOVE
250 Locate 7, 40: Print "O":
260 If LAT = 74 And LON = 50 Then GoTo 1820
270 Let M = Int((Rnd * 39) + 1)
280 If M > 0 And M < 14 Then GoSub 1650: 'MONSTERS
290 Let D = 0: Let LOCOBJ$ = ""
300 For C = 1 To 7 'Loop through objects to see if any of them are at the current player location
    310 If LLAT(C) = LAT And LLON(C) = LON Then Let D = C: Let LOCOBJ$ = LOBJ$
320 Next C
330 Locate 12, 28: Print "OBJECT :"; LOCOBJ$
340 Locate 3, 63: Print t: Locate 4, 73: Print GK: Locate 5, 66: Print PW: Locate 6, 62: Print GD
350 Locate 2, 42: Print LAT: Locate 2, 49: Print LON
360 GoTo 240
370 Cls: Restore instructions: Locate 1, 1: For x = 1 To 18: Read instr$: Print instr$: Next x: Print
460 If InKey$ = "" Then GoTo 460
470 Return
480 Cls 'display the play screen
490 Locate 3, 28: Print "_________________________"
500 For P = 4 To 10: Locate P, 27: Print "|": Locate P, 53: Print "|": Next P
510 Locate 11, 28: Print "~~~~~~~~~~~~~~~~~~~~~~~~~"
520 Locate 14, 2: Print String$(78, "_")
530 For P = 15 To 23: Locate P, 25: Print "|": Locate P, 55: Print "|": Next P
540 Locate 24, 2: Print String$(78, "~")
550 Locate 1, 1: Print
560 Print " O = THE ADVENTURER": Print " * = MARSH": Print " T = TREES": Print "[] = PITS": Print " R = RUINS": Print " I = INN": Print " @ = WHIRL WINDS": Print " ^ = MOUNTAINS": Print " D = DRUID TEMPLE": Print " . = WATER": Print " B = BUILDINGS": Print " % = SOLID GROUND"
570 Locate 2, 28: Print "LOCATION:  LAT    LON    "
580 Locate 3, 55: Print "MOVES =": Locate 4, 55: Print "MONSTERS KILLED =": Locate 5, 55: Print "STRENGTH =": Locate 6, 55: Print "GOLD = ": Locate 8, 55: Print "     OBJECTS CARRIED": Locate 9, 55: Print String$(25, "~")
590 Locate 15, 1
600 Print "               8"
610 Print "           7   *   9"
620 Print "            *  *  *"
630 Print "             * * *"
640 Print "          4 * *5* * 6"
650 Print "             * * *"
660 Print "            *  *  *"
670 Print "           1   *   3"
680 Print "               2"
690 Locate 15, 1: Print " COMPASS": Locate 15, 26: Print "COMMANDS": Locate 15, 56: Print "MONSTER"
700 Locate 16, 1: Print " ~~~~~~~": Locate 16, 26: Print "~~~~~~~~": Locate 16, 56: Print "~~~~~~~"
710 Locate 17, 56: Print "TYPE :": Locate 19, 56: Print "STRENGTH :": Locate 20, 56: Print "GOLD :": Locate 21, 56: Print "FOOD :"
720 Locate 17, 1: Print "   N": Print "   :": Print " W:::E": Print "   :": Print "   S"
730 Return
740 For x = 4 To 10 'Blank out the map display with water
    750 Locate x, 28: Print String$(25, ".")
760 Next x
770 Return
780 Let x = 4: Let S = LON - 12: Let F = LON + 12 'Print out the current player location and surrounding terrain
790 For Y = LAT - 3 To LAT + 3
    800 Locate x, 28: Print Left$((Mid$(W$(Y), S, F)), 25)
    810 Let x = x + 1
820 Next Y
830 Return
840 Locate 13, 28: Print "                         ": Locate 17, 26: Print " 1-9 = MAKE A MOVE": Locate 18, 26: Print "   T = TAKE AN OBJECT": Locate 19, 26: Print "   D = DROP AN OBJECT"
850 Locate 21, 27: Print "           ": Locate 21, 27: Input COMM$: COMM$ = UCase$(COMM$)
860 If COMM$ = "1" Then Let NEWLAT = LAT + 1: Let NEWLON = LON - 1
870 If COMM$ = "2" Then Let NEWLAT = LAT + 1: Let NEWLON = LON
880 If COMM$ = "3" Then Let NEWLAT = LAT + 1: Let NEWLON = LON + 1
890 If COMM$ = "4" Then Let NEWLAT = LAT: Let NEWLON = LON - 1
900 If COMM$ = "5" Then Let NEWLAT = LAT: Let NEWLON = LON
910 If COMM$ = "6" Then Let NEWLAT = LAT: Let NEWLON = LON + 1
920 If COMM$ = "7" Then Let NEWLAT = LAT - 1: Let NEWLON = LON - 1
930 If COMM$ = "8" Then Let NEWLAT = LAT - 1: Let NEWLON = LON
940 If COMM$ = "9" Then Let NEWLAT = LAT - 1: Let NEWLON = LON + 1
950 If COMM$ = "T" Then GoSub 1250 'TAKE AN OBJECT
960 If COMM$ = "D" Then GoSub 1440 'DROP AN OBJECT
970 If COMM$ = "" Then Let COMM$ = "5"
980 If NEWLAT = 75 And NEWLON = 46 Then Locate 13, 28: Print "A GENIE BLOCKS YOUR WAY": Let NXTLOC = 0: Let NEWLAT = 0: Let NEWLON = 0: GoTo 1060
990 If NEWLAT = 2 Or NEWLAT = 78 Then Let NXTLOC = 0: Let NEWLAT = 0: Let NEWLON = 0: Let COMM$ = "5": Locate 13, 28: Print "TOO DEEP THAT WAY"
1000 If NEWLON = 12 Or NEWLON = 93 Then Let NXTLOC = 0: Let NEWLAT = 0: Let NEWLON = 0: Let COMM$ = "5": Locate 13, 28: Print "TOO DEEP THAT WAY"
1010 If NEWLAT <> 0 And NEWLON <> 0 Then GoSub 1070 ' CHECK THE NEXT LOCATION
1020 If NXTLOC <> 0 Then Let LAT = NEWLAT: Let LON = NEWLON: GoSub 740: GoSub 780 ' MAKE A MOVE
1030 If COMM <> 0 Then Return
1040 If COMM$ <> "5" Then Let t = t + 1: Let PW = PW - 4
1050 Let COMM$ = "": Let NEWLAT = 0: Let NEWLON = 0: Let NXTLOC = 0
1060 Return
1070 Let NXTLOC = 1: Let LOCCHAR$ = Left$((Mid$(W$(NEWLAT), NEWLON)), 1)
1080 If LOCCHAR$ = "." And FB = 0 Then Let NXTLOC = 0
1090 If LOCCHAR$ = "." And FB = 1 Then Let LC$ = "WATER"
1100 If LOCCHAR$ = "*" And FB = 0 Then Let NXTLOC = 0
1110 If LOCCHAR$ = "*" And FB = 1 Then Let LC$ = "THE MARSHES"
1120 If LOCCHAR$ = "[" Or LOCCHAR$ = "]" Then Let LC$ = "A PIT": Let PW = PW - 3
1130 If LOCCHAR$ = "@" Then Let LC$ = "A WHIRLWIND": Let PW = PW - 5
1140 If LOCCHAR$ = "R" Then Let LC$ = "RUINS": Let GD = GD + (Int((Rnd * 100) / 5))
1150 If LOCCHAR$ = "D" Then Let LC$ = "DRUID TEMPLE": Let GD = GD + (Int((Rnd * 100) / 3)): Let PW = PW + (Int((Rnd * 100) / .4))
1160 If LOCCHAR$ = "B" Then Let LC$ = "A BUILDING": Let GD = GD + (Int((Rnd * 100) / 4))
1170 If LOCCHAR$ = "I" Then Let LC$ = "AN INN": Let PW = PW + (Int((Rnd * 100) / .8))
1180 If LOCCHAR$ = "T" Then Let LC$ = "A FORREST"
1190 If LOCCHAR$ = "^" Then Let LC$ = "THE MOUNTAINS"
1200 If LOCCHAR$ = "%" Then Let LC$ = "SOLID GROUND"
1210 If NEWLAT = 4 Or NEWLAT > 76 Then Let NEWLOC = 0: Locate 13, 28: Print "TOO DEEP THAT WAY"
1220 If NEWLON < 13 Or NEWLAT > 93 Then Let NXTLOC = 0: Locate 13, 28: Print "TOO DEEP THAT WAY"
1230 If NXTLOC = 0 Then Locate 13, 28: Print "YOU CAN'T GO THAT WAY YET"
1240 Return
1250 If LOCOBJ$ = "" Then GoTo 1430
1260 For A = 1 To 4
    1270 If OBJ$(A) = "" Then Let OBJ$(A) = LOCOBJ$: Let LOCOBS$ = "": Let LLAT(D) = 0: Let LLON(D) = 0: Locate 12, 36: Print "               "
    1280 If LOCOBJ$ = "" And OBJ$(8) = "A BOAT" Then Let FB = 1
    1290 If LOCOBJ$ = "" And OBJ$(8) = "A RING" Then Let FR = 1
    1300 If LOCOBJ$ = "" And OBJ$(A) = "A BOTTLE" Then Let FBT = 1
1310 Next A
1320 If LOCOBJ$ <> "" Then Locate 13, 28: Print "YOU CAN'T CARRY ANY MORE"
1330 Let B = 10
1340 For A = 1 To 4
    1350 Locate B, 57: Print "              "
    1360 Let B = B + 1
1370 Next A
1380 Let B = 10
1390 For A = 1 To 4
    1400 If OBJ$(A) <> "" Then Locate B, 57: Print OBJ$(A)
    1410 Let B = B + 1
1420 Next A
1430 Return
1440 Locate 21, 27: Print "DROP ";: Input DOBJ$: DOBJ$ = UCase$(DOBJ$): Locate 21, 27: Print
1450 For A = 1 To 4
    1460 If DOBJ$ = Right$(OBJ$(A), Len(DOBJ$)) Then Let LOCOBJ$ = OBJ$(A): Let OBJ$(A) = ""
    1470 If OBJ$(A) = "" And LOCOBJ$ = "A BOAT" Then Let FB = 0
    1480 If OBJ$(A) = "" And LOCOBJ$ = "A RING" Then Let FR = 0
    1490 If OBJ$(A) = "" And LOCOBJ$ = "A BOTTLE" Then Let FBT = 0
1500 Next A
1510 If LOCOBJ$ = "" Then Locate 13, 28: Print "YOU ARE NOT CARRYING IT": GoTo 1640
1520 For A = 1 To 7
    1530 If LOBJ$(A) = LOBOBJ$ Then Let LLAT(A) = LAT: Let LLON(A) = LON
1540 Next A
1550 Let B = 10
1560 For A = 1 To 4
    1570 Locate B, 57: Print "               "
    1580 Let B = B + 1
1590 Next A
1600 Let B = 10
1610 For A = 1 To 4
    1620 If OBJ$(A) <> "" Then Locate B, 57: Print OBJ$(A): Let B = B + 1
1630 Next A
1640 Return
1650 Rem Restore 2920: For A = 1 To M: Read MON$, MS, MF, MG, MST: Next A
1651 Restore Monsters
1652 For A = 1 To M
    1653 Read MON$, MS, MF, MG, MST
1654 Next A
1660 Let GG = Int((Rnd * 30) + 1)
1670 Locate 17, 63: Print MON$: Locate 19, 66: Print MS: Locate 20, 62: Print MG: Locate 21, 62: Print MF
1680 Locate 21, 27: Print "               ": Locate 17, 26: Print " F = FIGHT         ": Locate 18, 26: Print " G = GIVE GOLD        ": Locate 19, 26: Print "                     ": Locate 20, 26: Print "                      ": Locate 21, 27: Input COMM$: COMM$ = UCase$(COMM$)
1690 If COMM$ <> "F" And COMM$ <> "G" Then GoTo 1680
1700 If COMM$ = "G" And GD = 0 Then Locate 13, 28: Print "YOU DONT HAVE ENOUGH":: GoTo 1680
1710 If COMM$ = "G" And GD - GG < 0 Then Locate 13, 28: Print "YOU DONT HAVE ENOUGH":: GoTo 1680
1720 If COMM$ = "G" Then Let GD = GD - GG: Locate 17, 62: Print "               ": Locate 19, 66: Print "    ": Locate 20, 62: Print "    ": Locate 21, 62: Print "    ": GoTo 1790
1730 Let FF = Int((Rnd * 11) + 1)
1740 If FF > 7 Then Let PW = PW - (Int((Rnd * 7) - 1)): Locate 13, 28: Print "MONSTER STRUCK A BLOW    ": Rem Beep
1750 If FF < 7 Then Let MS = MS - MST: Locate 13, 28: Print "YOU STRUCK A BLOW        "
1760 Locate 19, 66: Print "    ": Locate 19, 66: Print MS: Locate 5, 66: Print "    ": Locate 5, 66: Print PW
1770 If PW > O And MS > O Then GoTo 1730
1780 If MS < .1 Then Locate 17, 62: Print "               ": Locate 19, 66: Print "    ": Locate 20, 62: Print "    ": Locate 21, 62: Print "    ": Let PW = PW + MF: Let GD = GD + MG: Let GK = GK + 1
1785 Sleep 2
1790 Return
1820 Locate 13, 24: Print "YOU'VE FOUND THE STRONG HOLD"
1830 For A = 1 To 1000: Next A
1840 Locate 13, 24: Print "                            ": Locate 13, 28: Print "YOU'LL HAVE TO FIGHT"
1850 For A = 1 To 1000: Next A
1860 Locate 13, 28: Print "                        "
1870 Let MON$ = "GIANT BOLROG": Let MS = 500: Let MG = O: Let MF = 200: Let MST = 40: Locate 17, 62: Print MON$: Locate 19, 66: Print MS: Locate 20, 62: Print MG: Locate 21, 66: Print MF
1880 GoSub 1730
1890 If PW < .1 Then GoTo 1970
1900 If SX$ = "M" Then Let MON$ = "THE WIZARD" Else Let MON$ = "THE WITCH"
1910 Let MS = 1500: Let MG = 0: Let MF = 0: Let MST = 4: Locate 17, 62: Print MON$: Locate 19, 66: Print MS: Locate 20, 62: Print MG: Locate 21, 62: Print MF
1920 GoSub 1730
1930 If PW < .1 Then GoTo 1970
1940 Cls: Print: Print: Print: Print "                WELL DONE!!!  YOU HAVE SAVED THE ";
1950 If SX$ = "M" Then Print "PRINCESS" Else Print "PRINCE"
1960 GoTo 2000
1970 Cls: Print: Print "                   SORRY!! YOU HAVE FAILED TO SAVE THE ";
1980 If SX$ = "M" Then Print "PRINCESS" Else Print "PRINCE"
1990 Print: Print "                                  BETTER LUCK NEXT TIME"
2000 Print: Print "                        ANOTHER GAME  Y/N";: Input A$: A$ = UCase$(A$)
2010 If A$ <> "Y" And A$ <> "N" Then GoTo 2000
2020 If A$ = "Y" Then GoTo 10
2030 If A$ = "N" Then System
2042 Rem
2044 Rem Map Data
2046 Map:
2050 Data "................................................................................"
2060 Data "................................................................................"
2070 Data "................................................................................"
2080 Data "................................................................................"
2090 Data "............................%%%%..........%%%%%%%%%%%%%%%%%........%%%%........."
2100 Data "........................%%%%%%%%%%%%....%%%B%%%%%%%%TTTTTT%T%%%%%%%%%%%%%%%%%..."
2110 Data "..................%%%%***%TT%%%%%%%%%%.%%%%BB%%%..TTTTTT%TTTTT%%%%%%%%%%%%......"
2120 Data "................%%%R%**%%%%%T%%%D%%%%%%%I%B%%%%....T%TTTTT%%TTTTT%%%%%.........."
2130 Data ".................%%%%%*%%%%%%%%%%%%%%%%%%%%%......%..T%%%%TTTTT%%%%%%..........."
2140 Data "...................%**%%%%%%%%TTT%%%%%%%................TT%%%TTTTTT%%%%........."
2150 Data ".......%%%..............%%%%%TTT%%%TT%%%%%%%%%%%%R...%%%TTTT%%%T%%%%%%T%%%......"
2160 Data "....%%%T%D%%...............R%%T%%%%%%T%%%%%.....BD....%%%%TTTTTTTT%%%%%%%......."
2170 Data "...%%%TTT%%%%%%%%%...............%%TT%T%%%%%.........%%%%%%%%%%%%%%............."
2180 Data ".....%%%TT%%%%%%%...............%%%%%%%%%%%%%.%%%...%%%%%%%%%%%%%%%%............"
2190 Data ".......%%%%%I%%%T%%%%%%...........%%%%%%%%%%%%%%%%%%%%%%%%%....................."
2200 Data "....%%%%%%%%%TT%%T%%%%%%%%..............%%%%%[]%%%%%%%%%%%%%%%.................."
2210 Data "....%T%%%%^^^^^%%%%%...%%%............%%%%%%%%%%%%%%%%T%........................"
2220 Data ".....%%%RR%%%%^^^%%%%....%.................%%%%%%%%***%%%%%%%%%................."
2230 Data "....%%%%%R%%%T%%^^^%%%%.................%%%%%%%%%%%*%***%%%%%%%%%%%............."
2240 Data "........%%%TT%%%^B%%^^%%%%...........%%%%%%%%%TT%%%%*%T*%%%%%%%%R%%%%..........."
2250 Data "...%%%%%%%^^%^%%%%%^%%%%........%%%%%%%%%%T%%%%%T%%%%*%*%%%%%%%%................"
2260 Data "......%%%%^^^%%%%%%%%...........%%%%%%%B%%%%TTTTTT%%*%**%%%%%..................."
2270 Data ".....%%%%%%^$^%%%................%%%%%%%%%%%%%TT%%%%***%%%T%%%%................."
2280 Data "........%%%%%%%...............%%%TTT%%TT%T%T%%%%T%%%%%%%%%%%%%%%%%%%%%%%%[]%%..."
2290 Data "......%%%B%%............%%%%%%TT%TTTTT%%TTTT%%%%%%%%%%%%%%%TTTT%%%%%%[]%%%%%%..."
2300 Data ".......BB%%.............%%TTTTTTTTT%%%^^^^^^^%%%%%[]%%%%%%T^^^^%T%%%%%%%........"
2310 Data "......%%%%%......%%%%%%TTT%TT%%TT%^^^^^TT^^^^^^%%%%%%%%%%TT^DD%^TTT%%%%%%%%....."
2320 Data ".................%%%%TTT%TTT%%%%^^^^^D^^^%%%%%%%%%%%%%%%T^^%%%%^^^TT%%%%%%%....."
2330 Data "................%%%%%%%%%%%%T%%TT%%^^^^^^^^^^^^%%%%%%T^^^^%%%%%^T%%%%%%%%%%%%..."
2340 Data "........................%%%TTTT%%%%%%%%%^^^^%%%%%%%%%%%TTTT^%RR%^^^%%%%%%%%%...."
2350 Data ".................%%%%***********%%%%%%%%%%%%%%%%%%%%%TT^^^^%R%%%%^TT%%%........."
2360 Data "............%%%%%%%%%%%**%R%**********%%%%%%^[]^%%%%%%T^%%%%%%[]%%^^^%T%........"
2370 Data "........%B%%%%%%%***BB%%************%%%%%%%^^%%^%%%%%%TT^^%R%^%^^T%%%%%%%%%....."
2380 Data ".......B%%%%%%%%***%B%%B*******%I%****%%%%%%%%%%%%%%%%%%%^^^^^T%%%%%%%%%%%......"
2390 Data "......BBB%%%%%%******%BBB%%******%%%%%%%%%%%%%TT%%%%%%%%%%TT%%%%%%%%%%%%%%......"
2400 Data "........BBB%%%%%*%*************%%%%%%%%%%%%%%%%%%%%%%..%%%%%TT%%%%%%%%%%........"
2410 Data "....BB%%%%%%%***********[]%%****%%%%%%%%%[]%%%%%%%%.......%%%..................."
2420 Data "................%%%***********%%%%%%%%%%%%%%%%%%%%%%.....%%%%%%%%%.............."
2430 Data "........%%%%%%%%%%%%%********%%%%%%[]%%%%%%RR%%%%%%%%%..%%%%%%%%%%%%%%%........."
2440 Data ".........%%TT%%%%%%%%%%***%%%%%%%%%%%%%%%%%%%R%%%%%%%%%%%%%%%%.................."
2450 Data "........%%%%TT%%%%%%%%%%%%%%%%%%%..%%%%%%%%R%%%%%%%%%%%%%%%%%%%%%%%%%..........."
2460 Data "........%%T%%%%%........%%%**%%%...%%%%%%%%%RR%%%%%%%%%%..%%%%%................."
2470 Data "........%%%%%.........%%%%%%%*%%%.%%%%%%%%%%%%%%%%%%%........%%%%..............."
2480 Data ".....%%%%%%......%%..%%%%%[]%%%%%%%%%%%%%%%%%%%%%%%%%%...%%...%**%%**%%%........"
2490 Data "........%TT%%%%.........%%%%%%%%%%%%%%%*%%%%%%**%%%%%%%...%%...%****%%%%%......."
2500 Data ".........%T%%.....%%............%%%%%%*%%%%%%T%%*%%%%%%%......***%%%%%%........."
2510 Data "..........B%......%%%.........%%%%%%%%%%%%%%%%%%%%%%%%%%%%..%%%%%%%%%%%%........"
2520 Data "...................%.......%%%%%%I%%%%%%I%T%%%%T%%%%%%%%%%%%%%%%%D%%%%%%%%R%...."
2530 Data ".........................%%%%%%%%%%%%%%%%TTT%%%TT%%%%%%%BB%%%%%%%%%%%%.........."
2540 Data "................$R$[]%%%%%%%B%%%%%%%%%%TTTTT%%TTTT%%%%%%%%%%%%%%%%%............."
2550 Data ".....................%%%%%%%%%%%T%%%%%%%T%%%TT%%%%%%%%%%%%%%%..................."
2560 Data ".......%%%..............%%%%%%%%%%%%%%%%%TTT%%T%%%%%%%%%%%......................"
2570 Data ".....%%%%%%%%%..............%%%%%%%%%%%%%%%%%%%%%%%[]%%%%%%%%%.................."
2580 Data "....%%%**%%[]%%%%%...%%.........%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%.............."
2590 Data "...%%%%%%**TTT[]%%%%%%%.................%%%%%%%%%%%%%%%%%%......................"
2600 Data "......%%T%%%BBTTTTT[]%%...................%%%%%[]%%%[]%.............%I%%%%......"
2610 Data "....%%%^^TTT%B%TT%[]%%%%%%%%....................%%%%%%%%%%%%%%%%%%%%%%%........."
2620 Data ".....%%^R^%TTTTT%%%%%...................................%%%B%%%%%%.............."
2630 Data "...%%%%TT%[]%%%%................................................................"
2640 Data ".....%%%%%%.....................%%%%%%%%%%%....................................."
2650 Data ".......%%...............%%%%%%%%%%%******%%%%%%%%..............................."
2660 Data "....................%%%%%TTTT%%%****%%%%*****%%%*%%%*%%%*%%%%%%................."
2670 Data "......................%TT%TT%*****%%%%%%%%%%*****%%%****%%%........%%B%........."
2680 Data "................%%%TTTTTTT%%***%%%**%[]%[]%%%%%%*****%%****%%%%%%.....%%........"
2690 Data "............%%%%%%T%T%%T%%%**%%****%%%%%%%%[]%%%%%%%%%***%**%%%%%%%....%........"
2700 Data "............%%%%*******%%%**%*%%%%%%%TTT%%BBTT%%%B%%%%*%****%%%%%%%...%%........"
2710 Data "........%%%%%....%%%%*****%%*%%%%TT%%[]%TTTTT%%%%%%%***%%%%%%%%%.....%D........."
2720 Data "......%%%%%%%%....%****%**%**%%^%%T%%DRTTT%%%%^^^^%%%****%%%........%%.........."
2730 Data "............%%%%%****%%%%**%*%%^^%%TT%%%%TTTT%^^^^^%*****%%%%%%%%%%%%..........."
2740 Data "........................**%%********%%TTT%%^^^^^^%%**%%%........................"
2750 Data "...............%%%%%%%%%%***%***%******%%%%%^^^%%***%%%%%%......................"
2760 Data "............%%%%[]%***%******%*%*%********%%%*****%%%..........................."
2770 Data "........%%%%%%%%****%******%*%%***%****%%%%%%*%%................................"
2780 Data ".............%*********%%*********%**B%%%%%****%%*****%%........................"
2790 Data "........................%%%******%*****%%*********%%%****%%%%..................."
2800 Data ".....................%%******%%**%%**%****%%**%%%%%****%%%%%%%.................."
2810 Data "........................%%%%%.............%%......%%*%%%%%%....................."
2820 Data "................................................................................"
2830 Data "................................................................................"
2840 Data "................................................................................"
2850 Rem
2860 Rem Object Data with map locations
2870 Objects:
2880 Data "A SCROLL",27,73,"A BOAT",39,82,"A BOOK",74,50,"A RING",26,20,"A GOLDEN KEY",59,21,"A SILVER KEY",51,30,"A BOTTLE",47,23
2890 Rem
2900 Rem Monster Data with
2910 Monsters:
2920 Data "WRAITH",82,20,8,6,"WORLOCK",90,30,22,12,"WIZARD",70,40,9,9,"DRUID",34,23,14,7,"GNOME",44,49,8,7,"SERPENT",12,7,9,2,"WOLF",60,13,13,6
2930 Data "WEREWOLF",69,40,17,11,"KRAKEN",55,70,34,10,"BALROG",39,80,56,8,"GOLUM",40,17,45,7,"GIANT",99,100,45,11,"DRAGON",205,130,100,15

Introscreen:
Data " "
Data "                       ********* ***  *** *******"
Data "                           *      *    *  *"
Data "                           *      *    *  *"
Data "                           *      ******  *****"
Data "                           *      *    *  *"
Data "                           *      *    *  *"
Data "                           *     ***  *** *******"
Data " "
Data "          *      ***    *       * ***** *      * ***** *    * ***   *****"
Data "         * *     *  **   *     *  *     * *    *   *   *    * *  *  *"
Data "        *   *    *    *   *   *   *     *  *   *   *   *    * *  *  *"
Data "       * * * *   *    *   *   *   ****  *   *  *   *   *    * * *   ****"
Data "      *       *  *  **     * *    *     *    * *   *   *    * *  *  *"
Data "     *         * ***        *     ***** *      *   *    ****  *   * *****"
Data " "
Data " "
Data "                          Copyright (C) 1986, 2022"
Data "                       Simon Round (thedysk@gmail.com)"

instructions:
Data " "
Data " "
Data "                               The Adventure"
Data " "
Data "    A member of the royal family has been abducted by a great Wizard"
Data "    and is being held captive somewhere in the kingdom."
Data " "
Data "    Your must travel around the kingdom, find object to help you, fight"
Data "    monsters and rescue the prince/princess."
Data " "
Data "    You start your quest in full health and with 100 gold coins. You can"
Data "    either fight to survive or pay to escape the monsters."
Data " "
Data "    If you fight and survive then you will increase your gold and eat"
Data "    their food to regain strength."
Data " "
Data "                         Press Any Key to continue"
Data " "



$Debug
$ExeIcon:'D:\qb64-x86\TheAdventure\adventure.ico'
_Title "The Adventure"

Rem ***********************************
Rem * THE ADVENTURE v1.1              *
Rem * SIMON ROUND                     *
Rem * Email: thedysk@gmail.com        *
Rem * COPYRIGHT (c) 1986, 2022, 2026  *
Rem ***********************************

' Arrays are dimensioned once, before Init_Map, so that "ANOTHER GAME" can jump back to Init_Map safely
Dim W$(80): Dim LOBJ$(7): Dim LLAT(7): Dim LLON(7): Dim OBJ$(4)

Init_Map:
Randomize (Timer)
Cls: Cls 1
Screen 12
Restore Map
For A = 1 To 80
    Read MapLn$
    Let W$(A) = String$(12, ".") + MapLn$ + String$(12, ".") ' assign rather than append, so a new game starts with a clean map
Next A

Init_Variables:
Let LAT = 24: Let LON = 89
Let GD = 100: Let PW = 1000: Let GK = 0: Let t = 0: Let LC$ = "SOLID GROUND"
Let FB = 0: Let FR = 0: Let FBT = 0 ' not carrying the boat, ring or bottle
For A = 1 To 4: Let OBJ$(A) = "": Next A ' empty the player's pockets for a new game

Init_Objects:
Restore Objects: For A = 1 To 7: Read LOBJ$(A), LLAT(A), LLON(A): Next A

Disp_introScreen:
Restore Introscreen
Locate 1, 1
For x = 1 To 19: Read IntroLn$: Print IntroLn$: Next x
Print "": Print "": Print "                         Press any key to continue"
Loop_Anykey1:
If InKey$ = "" Then GoTo Loop_Anykey1

Get_Gender:
Print "": Print "": Input "                        ARE YOU MALE OR FEMALE (M/F) "; SX$: SX$ = UCase$(SX$): Print
If SX$ = "M" Or SX$ = "F" Then GoTo Disp_Instructions
GoTo Get_Gender

Disp_Instructions:
Cls: Restore instructions: Locate 1, 1: For x = 1 To 18: Read instr$: Print instr$: Next x: Print
Loop_Anykey2:
If InKey$ = "" Then GoTo Loop_Anykey2

Init_GameScreen:
' initial setup of play screen
GoSub Disp_GameScreen: GoSub Blank_Map: GoSub Disp_Map: Locate 7, 40: Print "O": Locate 23, 28: Print "LOCATION = "; LC$: GoTo SubMain_Loop

Main_Loop:
GoSub Player_Move: Locate 23, 39: Print "         ": Locate 23, 39: Print "               ": Locate 23, 39: Print LC$ 'MAKE A MOVE
Locate 7, 40: Print "O":
If LAT = 74 And LON = 50 Then GoTo Found_Stronghold
Let M = Int((Rnd * 39) + 1)
If M > 0 And M < 14 Then GoSub Get_Monster: 'MONSTERS
If PW < .1 Then GoTo Found_StrongholdFail ' out of strength - the quest is over
SubMain_Loop:
Let D = 0: Let LOCOBJ$ = ""
For C = 1 To 7 'Loop through objects to see if any of them are at the current player location
    If LLAT(C) = LAT And LLON(C) = LON Then Let D = C: Let LOCOBJ$ = LOBJ$(C)
Next C
Locate 12, 28: Print "OBJECT :"; Left$(LOCOBJ$ + Space$(16), 16) ' pad so the previous object's name is cleared
Locate 3, 63: Print t: Locate 4, 73: Print GK: Locate 5, 66: Print PW: Locate 6, 62: Print GD
Locate 2, 42: Print LAT: Locate 2, 49: Print LON
GoTo Main_Loop

Player_Move:
Locate 13, 28: Print "                         ": Locate 17, 26: Print " 1-9 = MAKE A MOVE": Locate 18, 26: Print "   T = TAKE AN OBJECT": Locate 19, 26: Print "   D = DROP AN OBJECT"
Locate 21, 27: Print "           ": Locate 21, 27: Input COMM$: COMM$ = UCase$(COMM$)
If COMM$ = "1" Then Let NEWLAT = LAT + 1: Let NEWLON = LON - 1
If COMM$ = "2" Then Let NEWLAT = LAT + 1: Let NEWLON = LON
If COMM$ = "3" Then Let NEWLAT = LAT + 1: Let NEWLON = LON + 1
If COMM$ = "4" Then Let NEWLAT = LAT: Let NEWLON = LON - 1
If COMM$ = "5" Then Let NEWLAT = LAT: Let NEWLON = LON
If COMM$ = "6" Then Let NEWLAT = LAT: Let NEWLON = LON + 1
If COMM$ = "7" Then Let NEWLAT = LAT - 1: Let NEWLON = LON - 1
If COMM$ = "8" Then Let NEWLAT = LAT - 1: Let NEWLON = LON
If COMM$ = "9" Then Let NEWLAT = LAT - 1: Let NEWLON = LON + 1
If COMM$ = "T" Then GoSub Take_OBJ 'TAKE AN OBJECT
If COMM$ = "D" Then GoSub Drop_Obj 'DROP AN OBJECT
If COMM$ = "" Then Let COMM$ = "5"
If NEWLAT = 75 And NEWLON = 46 Then Locate 13, 28: Print "A GENIE BLOCKS YOUR WAY": Let NXTLOC = 0: Let NEWLAT = 0: Let NEWLON = 0: Return
If NEWLAT = 2 Or NEWLAT = 78 Then Let NXTLOC = 0: Let NEWLAT = 0: Let NEWLON = 0: Let COMM$ = "5": Locate 13, 28: Print "TOO DEEP THAT WAY"
If NEWLON = 12 Or NEWLON = 93 Then Let NXTLOC = 0: Let NEWLAT = 0: Let NEWLON = 0: Let COMM$ = "5": Locate 13, 28: Print "TOO DEEP THAT WAY"
If NEWLAT <> 0 And NEWLON <> 0 Then GoSub Check_NextLoc ' CHECK THE NEXT LOCATION
If NXTLOC <> 0 Then Let LAT = NEWLAT: Let LON = NEWLON: GoSub Blank_Map: GoSub Disp_Map ' MAKE A MOVE
If COMM <> 0 Then Return
If COMM$ <> "5" Then Let t = t + 1: Let PW = PW - 4
Let COMM$ = "": Let NEWLAT = 0: Let NEWLON = 0: Let NXTLOC = 0
Return

Check_NextLoc:
Let NXTLOC = 1: Let LOCCHAR$ = Left$((Mid$(W$(NEWLAT), NEWLON)), 1)
If LOCCHAR$ = "." And FB = 0 Then Let NXTLOC = 0
If LOCCHAR$ = "." And FB = 1 Then Let LC$ = "WATER"
If LOCCHAR$ = "*" And FB = 0 Then Let NXTLOC = 0
If LOCCHAR$ = "*" And FB = 1 Then Let LC$ = "THE MARSHES"
If LOCCHAR$ = "[" Or LOCCHAR$ = "]" Then Let LC$ = "A PIT": Let PW = PW - 3
If LOCCHAR$ = "@" Then Let LC$ = "A WHIRLWIND": Let PW = PW - 5
If LOCCHAR$ = "R" Then Let LC$ = "RUINS": Let GD = GD + (Int((Rnd * 100) / 5))
If LOCCHAR$ = "D" Then Let LC$ = "DRUID TEMPLE": Let GD = GD + (Int((Rnd * 100) / 3)): Let PW = PW + (Int((Rnd * 100) / .4))
If LOCCHAR$ = "B" Then Let LC$ = "A BUILDING": Let GD = GD + (Int((Rnd * 100) / 4))
If LOCCHAR$ = "I" Then Let LC$ = "AN INN": Let PW = PW + (Int((Rnd * 100) / .8))
If LOCCHAR$ = "T" Then Let LC$ = "A FORREST"
If LOCCHAR$ = "^" Then Let LC$ = "THE MOUNTAINS"
If LOCCHAR$ = "%" Then Let LC$ = "SOLID GROUND"
' The edge of the world is checked in Player_Move. Two earlier checks here had typos (NEWLOC, NEWLAT > 93)
' and only printed a stray "TOO DEEP THAT WAY" when walking onto row 4 or row 77, so they have been removed.
If NXTLOC = 0 Then Locate 13, 28: Print "YOU CAN'T GO THAT WAY YET"
Return

Take_OBJ:
If LOCOBJ$ = "" Then Return
For A = 1 To 4
    If OBJ$(A) = "" And LOCOBJ$ <> "" Then ' put it in the first empty slot only
        Let OBJ$(A) = LOCOBJ$
        If LOCOBJ$ = "A BOAT" Then Let FB = 1
        If LOCOBJ$ = "A RING" Then Let FR = 1
        If LOCOBJ$ = "A BOTTLE" Then Let FBT = 1
        Let LOCOBJ$ = "": Let LLAT(D) = 0: Let LLON(D) = 0: Locate 12, 36: Print "                "
    End If
Next A
If LOCOBJ$ <> "" Then Locate 13, 28: Print "YOU CAN'T CARRY ANY MORE"
Let B = 10
For A = 1 To 4
    Locate B, 57: Print "              "
    Let B = B + 1
Next A
Let B = 10
For A = 1 To 4
    If OBJ$(A) <> "" Then Locate B, 57: Print OBJ$(A)
    Let B = B + 1
Next A
Return

Drop_Obj:
Locate 21, 27: Print "DROP ";: Input DOBJ$: DOBJ$ = UCase$(DOBJ$): Locate 21, 27: Print
Let DROPPED$ = "" ' use our own variable - LOCOBJ$ may already hold an object lying on the ground here
For A = 1 To 4
    If DROPPED$ = "" And DOBJ$ <> "" And OBJ$(A) <> "" And DOBJ$ = Right$(OBJ$(A), Len(DOBJ$)) Then Let DROPPED$ = OBJ$(A): Let OBJ$(A) = ""
Next A
If DROPPED$ = "" Then Locate 13, 28: Print "YOU ARE NOT CARRYING IT": Return
If DROPPED$ = "A BOAT" Then Let FB = 0
If DROPPED$ = "A RING" Then Let FR = 0
If DROPPED$ = "A BOTTLE" Then Let FBT = 0
For A = 1 To 7
    If LOBJ$(A) = DROPPED$ Then Let LLAT(A) = LAT: Let LLON(A) = LON ' the object now lies here
Next A
Let B = 10
For A = 1 To 4
    Locate B, 57: Print "               "
    Let B = B + 1
Next A
Let B = 10
For A = 1 To 4
    If OBJ$(A) <> "" Then Locate B, 57: Print OBJ$(A): Let B = B + 1
Next A
Return

Get_Monster:
Rem Restore 2920: For A = 1 To M: Read MON$, MS, MF, MG, MST: Next A
Restore Monsters
For A = 1 To M
    Read MON$, MS, MF, MG, MST
Next A
Let GG = Int((Rnd * 30) + 1)
Locate 17, 63: Print MON$: Locate 19, 66: Print MS: Locate 20, 62: Print MG: Locate 21, 62: Print MF
SubGet_Monster1:
Locate 21, 27: Print "               ": Locate 17, 26: Print " F = FIGHT         ": Locate 18, 26: Print " G = GIVE GOLD        ": Locate 19, 26: Print "                     ": Locate 20, 26: Print "                      ": Locate 21, 27: Input COMM$: COMM$ = UCase$(COMM$)
If COMM$ <> "F" And COMM$ <> "G" Then GoTo SubGet_Monster1
If COMM$ = "G" And GD = 0 Then Locate 13, 28: Print "YOU DONT HAVE ENOUGH":: GoTo SubGet_Monster1
If COMM$ = "G" And GD - GG < 0 Then Locate 13, 28: Print "YOU DONT HAVE ENOUGH":: GoTo SubGet_Monster1
If COMM$ = "G" Then Let GD = GD - GG: Locate 17, 62: Print "               ": Locate 19, 66: Print "    ": Locate 20, 62: Print "    ": Locate 21, 62: Print "    ": Return
SubGet_Monster2:
Let FF = Int((Rnd * 11) + 1)
If FF > 7 Then Let PW = PW - (Int((Rnd * 7) - 1)): Locate 13, 28: Print "MONSTER STRUCK A BLOW    ": Rem Beep
If FF < 7 Then Let MS = MS - MST: Locate 13, 28: Print "YOU STRUCK A BLOW        "
Locate 19, 66: Print "    ": Locate 19, 66: Print MS: Locate 5, 66: Print "    ": Locate 5, 66: Print PW
If PW > O And MS > O Then GoTo SubGet_Monster2
If MS < .1 Then Locate 17, 62: Print "               ": Locate 19, 66: Print "    ": Locate 20, 62: Print "    ": Locate 21, 62: Print "    ": Let PW = PW + MF: Let GD = GD + MG: Let GK = GK + 1
Sleep 2
Return

Disp_GameScreen:
Cls 'display the play screen
Locate 3, 28: Print "_________________________"
For P = 4 To 10: Locate P, 27: Print "|": Locate P, 53: Print "|": Next P
Locate 11, 28: Print "~~~~~~~~~~~~~~~~~~~~~~~~~"
Locate 14, 2: Print String$(78, "_")
For P = 15 To 23: Locate P, 25: Print "|": Locate P, 55: Print "|": Next P
Locate 24, 2: Print String$(78, "~")
Locate 1, 1: Print
Print " O = THE ADVENTURER": Print " * = MARSH": Print " T = TREES": Print "[] = PITS": Print " R = RUINS": Print " I = INN": Print " @ = WHIRL WINDS": Print " ^ = MOUNTAINS": Print " D = DRUID TEMPLE": Print " . = WATER": Print " B = BUILDINGS": Print " % = SOLID GROUND"
Locate 2, 28: Print "LOCATION:  LAT    LON    "
Locate 3, 55: Print "MOVES =": Locate 4, 55: Print "MONSTERS KILLED =": Locate 5, 55: Print "STRENGTH =": Locate 6, 55: Print "GOLD = ": Locate 8, 55: Print "     OBJECTS CARRIED": Locate 9, 55: Print String$(25, "~")
Locate 15, 1
Print "               8"
Print "           7   *   9"
Print "            *  *  *"
Print "             * * *"
Print "          4 * *5* * 6"
Print "             * * *"
Print "            *  *  *"
Print "           1   *   3"
Print "               2"
Locate 15, 1: Print " COMPASS": Locate 15, 26: Print "COMMANDS": Locate 15, 56: Print "MONSTER"
Locate 16, 1: Print " ~~~~~~~": Locate 16, 26: Print "~~~~~~~~": Locate 16, 56: Print "~~~~~~~"
Locate 17, 56: Print "TYPE :": Locate 19, 56: Print "STRENGTH :": Locate 20, 56: Print "GOLD :": Locate 21, 56: Print "FOOD :"
Locate 17, 1: Print "   N": Print "   :": Print " W:::E": Print "   :": Print "   S"
Return

Blank_Map:
For x = 4 To 10 'Blank out the map display with water
    Locate x, 28: Print String$(25, ".")
Next x
Return

Disp_Map:
Let x = 4: Let S = LON - 12: Let F = LON + 12 'Print out the current player location and surrounding terrain
For Y = LAT - 3 To LAT + 3
    Locate x, 28: Print Left$((Mid$(W$(Y), S, F)), 25)
    Let x = x + 1
Next Y
Return

Found_Stronghold:
Locate 13, 24: Print "YOU'VE FOUND THE STRONG HOLD"
For A = 1 To 1000: Next A
Locate 13, 24: Print "                            ": Locate 13, 28: Print "YOU WILL HAVE TO FIGHT"
For A = 1 To 1000: Next A
Locate 13, 28: Print "                        "
Let MON$ = "GIANT BOLROG": Let MS = 500: Let MG = O: Let MF = 200: Let MST = 40: Locate 17, 62: Print MON$: Locate 19, 66: Print MS: Locate 20, 62: Print MG: Locate 21, 66: Print MF
GoSub SubGet_Monster2
If PW < .1 Then GoTo Found_StrongholdFail
If SX$ = "M" Then Let MON$ = "THE WIZARD" Else Let MON$ = "THE WITCH"
Let MS = 1500: Let MG = 0: Let MF = 0: Let MST = 4: Locate 17, 62: Print MON$: Locate 19, 66: Print MS: Locate 20, 62: Print MG: Locate 21, 62: Print MF
GoSub SubGet_Monster2
If PW < .1 Then GoTo Found_StrongholdFail
Cls: Print: Print: Print: Print "                WELL DONE!!!  YOU HAVE SAVED THE ";
If SX$ = "M" Then Print "PRINCESS" Else Print "PRINCE"
GoTo Found_StrongholdEnd

Found_StrongholdFail:
Cls: Print: Print "                   SORRY!! YOU HAVE FAILED TO SAVE THE ";
If SX$ = "M" Then Print "PRINCESS" Else Print "PRINCE"
Print: Print "                                  BETTER LUCK NEXT TIME"

Found_StrongholdEnd:
Print: Print "                        ANOTHER GAME  Y/N";: Input A$: A$ = UCase$(A$)
If A$ <> "Y" And A$ <> "N" Then GoTo Found_StrongholdEnd
If A$ = "Y" Then GoTo Init_Map
If A$ = "N" Then System


Map:
Data "................................................................................"
Data "................................................................................"
Data "................................................................................"
Data "................................................................................"
Data "............................%%%%..........%%%%%%%%%%%%%%%%%........%%%%........."
Data "........................%%%%%%%%%%%%....%%%B%%%%%%%%TTTTTT%T%%%%%%%%%%%%%%%%%..."
Data "..................%%%%***%TT%%%%%%%%%%.%%%%BB%%%..TTTTTT%TTTTT%%%%%%%%%%%%......"
Data "................%%%R%**%%%%%T%%%D%%%%%%%I%B%%%%....T%TTTTT%%TTTTT%%%%%.........."
Data ".................%%%%%*%%%%%%%%%%%%%%%%%%%%%......%..T%%%%TTTTT%%%%%%..........."
Data "...................%**%%%%%%%%TTT%%%%%%%................TT%%%TTTTTT%%%%........."
Data ".......%%%..............%%%%%TTT%%%TT%%%%%%%%%%%%R...%%%TTTT%%%T%%%%%%T%%%......"
Data "....%%%T%D%%...............R%%T%%%%%%T%%%%%.....BD....%%%%TTTTTTTT%%%%%%%......."
Data "...%%%TTT%%%%%%%%%...............%%TT%T%%%%%.........%%%%%%%%%%%%%%............."
Data ".....%%%TT%%%%%%%...............%%%%%%%%%%%%%.%%%...%%%%%%%%%%%%%%%%............"
Data ".......%%%%%I%%%T%%%%%%...........%%%%%%%%%%%%%%%%%%%%%%%%%....................."
Data "....%%%%%%%%%TT%%T%%%%%%%%..............%%%%%[]%%%%%%%%%%%%%%%.................."
Data "....%T%%%%^^^^^%%%%%...%%%............%%%%%%%%%%%%%%%%T%........................"
Data ".....%%%RR%%%%^^^%%%%....%.................%%%%%%%%***%%%%%%%%%................."
Data "....%%%%%R%%%T%%^^^%%%%.................%%%%%%%%%%%*%***%%%%%%%%%%%............."
Data "........%%%TT%%%^B%%^^%%%%...........%%%%%%%%%TT%%%%*%T*%%%%%%%%R%%%%..........."
Data "...%%%%%%%^^%^%%%%%^%%%%........%%%%%%%%%%T%%%%%T%%%%*%*%%%%%%%%................"
Data "......%%%%^^^%%%%%%%%...........%%%%%%%B%%%%TTTTTT%%*%**%%%%%..................."
Data ".....%%%%%%^$^%%%................%%%%%%%%%%%%%TT%%%%***%%%T%%%%................."
Data "........%%%%%%%...............%%%TTT%%TT%T%T%%%%T%%%%%%%%%%%%%%%%%%%%%%%%[]%%..."
Data "......%%%B%%............%%%%%%TT%TTTTT%%TTTT%%%%%%%%%%%%%%%TTTT%%%%%%[]%%%%%%..."
Data ".......BB%%.............%%TTTTTTTTT%%%^^^^^^^%%%%%[]%%%%%%T^^^^%T%%%%%%%........"
Data "......%%%%%......%%%%%%TTT%TT%%TT%^^^^^TT^^^^^^%%%%%%%%%%TT^DD%^TTT%%%%%%%%....."
Data ".................%%%%TTT%TTT%%%%^^^^^D^^^%%%%%%%%%%%%%%%T^^%%%%^^^TT%%%%%%%....."
Data "................%%%%%%%%%%%%T%%TT%%^^^^^^^^^^^^%%%%%%T^^^^%%%%%^T%%%%%%%%%%%%..."
Data "........................%%%TTTT%%%%%%%%%^^^^%%%%%%%%%%%TTTT^%RR%^^^%%%%%%%%%...."
Data ".................%%%%***********%%%%%%%%%%%%%%%%%%%%%TT^^^^%R%%%%^TT%%%........."
Data "............%%%%%%%%%%%**%R%**********%%%%%%^[]^%%%%%%T^%%%%%%[]%%^^^%T%........"
Data "........%B%%%%%%%***BB%%************%%%%%%%^^%%^%%%%%%TT^^%R%^%^^T%%%%%%%%%....."
Data ".......B%%%%%%%%***%B%%B*******%I%****%%%%%%%%%%%%%%%%%%%^^^^^T%%%%%%%%%%%......"
Data "......BBB%%%%%%******%BBB%%******%%%%%%%%%%%%%TT%%%%%%%%%%TT%%%%%%%%%%%%%%......"
Data "........BBB%%%%%*%*************%%%%%%%%%%%%%%%%%%%%%%..%%%%%TT%%%%%%%%%%........"
Data "....BB%%%%%%%***********[]%%****%%%%%%%%%[]%%%%%%%%.......%%%..................."
Data "................%%%***********%%%%%%%%%%%%%%%%%%%%%%.....%%%%%%%%%.............."
Data "........%%%%%%%%%%%%%********%%%%%%[]%%%%%%RR%%%%%%%%%..%%%%%%%%%%%%%%%........."
Data ".........%%TT%%%%%%%%%%***%%%%%%%%%%%%%%%%%%%R%%%%%%%%%%%%%%%%.................."
Data "........%%%%TT%%%%%%%%%%%%%%%%%%%..%%%%%%%%R%%%%%%%%%%%%%%%%%%%%%%%%%..........."
Data "........%%T%%%%%........%%%**%%%...%%%%%%%%%RR%%%%%%%%%%..%%%%%................."
Data "........%%%%%.........%%%%%%%*%%%.%%%%%%%%%%%%%%%%%%%........%%%%..............."
Data ".....%%%%%%......%%..%%%%%[]%%%%%%%%%%%%%%%%%%%%%%%%%%...%%...%**%%**%%%........"
Data "........%TT%%%%.........%%%%%%%%%%%%%%%*%%%%%%**%%%%%%%...%%...%****%%%%%......."
Data ".........%T%%.....%%............%%%%%%*%%%%%%T%%*%%%%%%%......***%%%%%%........."
Data "..........B%......%%%.........%%%%%%%%%%%%%%%%%%%%%%%%%%%%..%%%%%%%%%%%%........"
Data "...................%.......%%%%%%I%%%%%%I%T%%%%T%%%%%%%%%%%%%%%%%D%%%%%%%%R%...."
Data ".........................%%%%%%%%%%%%%%%%TTT%%%TT%%%%%%%BB%%%%%%%%%%%%.........."
Data "................$R$[]%%%%%%%B%%%%%%%%%%TTTTT%%TTTT%%%%%%%%%%%%%%%%%............."
Data ".....................%%%%%%%%%%%T%%%%%%%T%%%TT%%%%%%%%%%%%%%%..................."
Data ".......%%%..............%%%%%%%%%%%%%%%%%TTT%%T%%%%%%%%%%%......................"
Data ".....%%%%%%%%%..............%%%%%%%%%%%%%%%%%%%%%%%[]%%%%%%%%%.................."
Data "....%%%**%%[]%%%%%...%%.........%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%.............."
Data "...%%%%%%**TTT[]%%%%%%%.................%%%%%%%%%%%%%%%%%%......................"
Data "......%%T%%%BBTTTTT[]%%...................%%%%%[]%%%[]%.............%I%%%%......"
Data "....%%%^^TTT%B%TT%[]%%%%%%%%....................%%%%%%%%%%%%%%%%%%%%%%%........."
Data ".....%%^R^%TTTTT%%%%%...................................%%%B%%%%%%.............."
Data "...%%%%TT%[]%%%%................................................................"
Data ".....%%%%%%.....................%%%%%%%%%%%....................................."
Data ".......%%...............%%%%%%%%%%%******%%%%%%%%..............................."
Data "....................%%%%%TTTT%%%****%%%%*****%%%*%%%*%%%*%%%%%%................."
Data "......................%TT%TT%*****%%%%%%%%%%*****%%%****%%%........%%B%........."
Data "................%%%TTTTTTT%%***%%%**%[]%[]%%%%%%*****%%****%%%%%%.....%%........"
Data "............%%%%%%T%T%%T%%%**%%****%%%%%%%%[]%%%%%%%%%***%**%%%%%%%....%........"
Data "............%%%%*******%%%**%*%%%%%%%TTT%%BBTT%%%B%%%%*%****%%%%%%%...%%........"
Data "........%%%%%....%%%%*****%%*%%%%TT%%[]%TTTTT%%%%%%%***%%%%%%%%%.....%D........."
Data "......%%%%%%%%....%****%**%**%%^%%T%%DRTTT%%%%^^^^%%%****%%%........%%.........."
Data "............%%%%%****%%%%**%*%%^^%%TT%%%%TTTT%^^^^^%*****%%%%%%%%%%%%..........."
Data "........................**%%********%%TTT%%^^^^^^%%**%%%........................"
Data "...............%%%%%%%%%%***%***%******%%%%%^^^%%***%%%%%%......................"
Data "............%%%%[]%***%******%*%*%********%%%*****%%%..........................."
Data "........%%%%%%%%****%******%*%%***%****%%%%%%*%%................................"
Data ".............%*********%%*********%**B%%%%%****%%*****%%........................"
Data "........................%%%******%*****%%*********%%%****%%%%..................."
Data ".....................%%******%%**%%**%****%%**%%%%%****%%%%%%%.................."
Data "........................%%%%%.............%%......%%*%%%%%%....................."
Data "................................................................................"
Data "................................................................................"
Data "................................................................................"

Objects:
Data "A SCROLL",27,73,"A BOAT",39,82,"A BOOK",74,50,"A RING",26,20,"A GOLDEN KEY",59,21,"A SILVER KEY",51,30,"A BOTTLE",47,23

Monsters:
Data "WRAITH",82,20,8,6,"WORLOCK",90,30,22,12,"WIZARD",70,40,9,9,"DRUID",34,23,14,7,"GNOME",44,49,8,7,"SERPENT",12,7,9,2,"WOLF",60,13,13,6
Data "WEREWOLF",69,40,17,11,"KRAKEN",55,70,34,10,"BALROG",39,80,56,8,"GOLUM",40,17,45,7,"GIANT",99,100,45,11,"DRAGON",205,130,100,15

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



HAI 1.4
CAN HAS STDIO?
CAN HAS STRING?

HOW IZ I offset YR direction AN YR width
    direction, WTF?
        OMG 0, FOUND YR -1
        OMG 1, FOUND YR 1
        OMG 2, FOUND YR DIFF OF 0 AN width
        OMG 3, FOUND YR width
    OIC
IF U SAY SO

HOW IZ I broadcastCost YR robots AN YR distances AN YR moves AN YR initial AN YR lowerBound
    I HAS A hashSize ITZ 65521
    I HAS A hashHeads ITZ A BUKKIT
    IM IN YR initializing UPPIN YR slot TIL BOTH SAEM slot AN hashSize
        hashHeads HAS A SRS slot ITZ 0
    IM OUTTA YR initializing

    I HAS A scores ITZ A BUKKIT
    IM IN YR opening UPPIN YR score TIL BOTH SAEM score AN SUM OF lowerBound AN 1
        scores HAS A SRS score ITZ 0
    IM OUTTA YR opening
    I HAS A maxScore ITZ lowerBound
    I HAS A minScore ITZ lowerBound

    I HAS A states ITZ A BUKKIT
    I HAS A depths ITZ A BUKKIT
    I HAS A hashLinks ITZ A BUKKIT
    I HAS A scoreLinks ITZ A BUKKIT
    I HAS A lastId ITZ 1
    states HAS A SRS 1 ITZ initial
    depths HAS A SRS 1 ITZ 0
    hashLinks HAS A SRS 1 ITZ 0
    scoreLinks HAS A SRS 1 ITZ 0
    hashHeads'Z SRS MOD OF initial AN hashSize R 1
    scores'Z SRS lowerBound R 1

    IM IN YR searching
        I HAS A entry ITZ scores'Z SRS minScore
        BOTH SAEM entry AN 0, O RLY?
            YA RLY
                BOTH SAEM minScore AN maxScore, O RLY?
                    YA RLY, FOUND YR -1
                OIC
                minScore R SUM OF minScore AN 1
            NO WAI
                scores'Z SRS minScore R scoreLinks'Z SRS entry
                I HAS A state ITZ states'Z SRS entry
                I HAS A depth ITZ depths'Z SRS entry
                BOTH SAEM depth AN minScore, O RLY?
                    YA RLY, FOUND YR depth
                OIC

                I HAS A nextDepth ITZ SUM OF depth AN 1
                IM IN YR directions UPPIN YR direction TIL BOTH SAEM direction AN 4
                    I HAS A remaining ITZ state
                    I HAS A multiplier ITZ 1
                    I HAS A nextState ITZ 0
                    I HAS A estimate ITZ 0
                    IM IN YR moving UPPIN YR index TIL BOTH SAEM index AN robots'Z count
                        I HAS A robot ITZ robots'Z SRS index
                        I HAS A current ITZ SUM OF robot'Z offset AN MOD OF remaining AN robot'Z radix
                        I HAS A nextTile ITZ moves'Z SRS SUM OF PRODUKT OF current AN 4 AN direction
                        nextState R SUM OF nextState AN PRODUKT OF multiplier AN DIFF OF nextTile AN robot'Z offset
                        estimate R BIGGR OF estimate AN distances'Z SRS nextTile
                        remaining R QUOSHUNT OF remaining AN robot'Z radix
                        multiplier R PRODUKT OF multiplier AN robot'Z radix
                    IM OUTTA YR moving

                    I HAS A slot ITZ MOD OF nextState AN hashSize
                    I HAS A link ITZ hashHeads'Z SRS slot
                    I HAS A improved ITZ WIN
                    IM IN YR checking
                        BOTH SAEM link AN 0, O RLY?
                            YA RLY, GTFO
                        OIC
                        BOTH SAEM nextState AN states'Z SRS link, O RLY?
                            YA RLY
                                improved R DIFFRINT nextDepth AN BIGGR OF nextDepth AN depths'Z SRS link
                                GTFO
                        OIC
                        link R hashLinks'Z SRS link
                    IM OUTTA YR checking
                    improved, O RLY?
                        YA RLY
                            I HAS A score ITZ SUM OF nextDepth AN estimate
                            IM IN YR extending
                                BOTH SAEM score AN SMALLR OF score AN maxScore, O RLY?
                                    YA RLY, GTFO
                                OIC
                                maxScore R SUM OF maxScore AN 1
                                scores HAS A SRS maxScore ITZ 0
                            IM OUTTA YR extending
                            lastId R SUM OF lastId AN 1
                            states HAS A SRS lastId ITZ nextState
                            depths HAS A SRS lastId ITZ nextDepth
                            hashLinks HAS A SRS lastId ITZ hashHeads'Z SRS slot
                            scoreLinks HAS A SRS lastId ITZ scores'Z SRS score
                            hashHeads'Z SRS slot R lastId
                            scores'Z SRS score R lastId
                    OIC
                IM OUTTA YR directions
        OIC
    IM OUTTA YR searching
IF U SAY SO

HOW IZ I solveRegion YR rows AN YR mapWidth AN YR height
    I HAS A answer ITZ A BUKKIT
    answer HAS A individual ITZ -1
    answer HAS A broadcast ITZ -1
    I HAS A board ITZ A BUKKIT
    I HAS A ranks ITZ A BUKKIT
    I HAS A shelters ITZ A BUKKIT
    I HAS A shelterCount ITZ 0
    I HAS A robotCount ITZ 0
    I HAS A width ITZ SUM OF mapWidth AN 2
    I HAS A tile ITZ 0
    IM IN YR padding UPPIN YR rowIndex TIL BOTH SAEM rowIndex AN SUM OF height AN 2
        I HAS A row ITZ ""
        BOTH OF DIFFRINT rowIndex AN 0 AN DIFFRINT rowIndex AN SUM OF height AN 1, O RLY?
            YA RLY, row R rows'Z SRS rowIndex
        OIC
        I HAS A rowLength ITZ I IZ STRING'Z LEN YR row MKAY
        IM IN YR reading UPPIN YR column TIL BOTH SAEM column AN width
            I HAS A symbol ITZ "#"
            BOTH OF DIFFRINT column AN 0 AN BOTH SAEM column AN SMALLR OF column AN rowLength, O RLY?
                YA RLY, symbol R I IZ STRING'Z AT YR row AN YR DIFF OF column AN 1 MKAY
            OIC
            board HAS A SRS tile ITZ symbol
            ranks HAS A SRS tile ITZ -1
            symbol, WTF?
                OMG "@", robotCount R SUM OF robotCount AN 1, GTFO
                OMG "S"
                    shelters HAS A SRS shelterCount ITZ tile
                    shelterCount R SUM OF shelterCount AN 1
            OIC
            tile R SUM OF tile AN 1
        IM OUTTA YR reading
    IM OUTTA YR padding

    I HAS A positions ITZ A BUKKIT
    I HAS A distances ITZ A BUKKIT
    I HAS A robots ITZ A BUKKIT
    robots HAS A count ITZ 0
    I HAS A tail ITZ 0
    I HAS A total ITZ 0
    I HAS A lowerBound ITZ 0
    I HAS A initial ITZ 0
    I HAS A multiplier ITZ 1
    IM IN YR searches UPPIN YR index TIL BOTH SAEM index AN shelterCount
        I HAS A start ITZ shelters'Z SRS index
        DIFFRINT ranks'Z SRS start AN -1, O RLY?
            YA RLY, FOUND YR answer
        OIC
        I HAS A first ITZ tail
        I HAS A head ITZ tail
        I HAS A robotRank ITZ -1
        positions HAS A SRS tail ITZ start
        distances HAS A SRS tail ITZ 0
        ranks'Z SRS start R tail
        tail R SUM OF tail AN 1
        IM IN YR breadth
            BOTH SAEM head AN tail, O RLY?
                YA RLY, GTFO
            OIC
            I HAS A position ITZ positions'Z SRS head
            I HAS A distance ITZ SUM OF distances'Z SRS head AN 1
            IM IN YR neighbors UPPIN YR direction TIL BOTH SAEM direction AN 4
                I HAS A neighbor ITZ SUM OF position AN I IZ offset YR direction AN YR width MKAY
                BOTH OF DIFFRINT board'Z SRS neighbor AN "#" AN BOTH SAEM ranks'Z SRS neighbor AN -1, O RLY?
                    YA RLY
                        BOTH SAEM board'Z SRS neighbor AN "@", O RLY?
                            YA RLY
                                DIFFRINT robotRank AN -1, O RLY?
                                    YA RLY, FOUND YR answer
                                OIC
                                robotRank R tail
                        OIC
                        positions HAS A SRS tail ITZ neighbor
                        distances HAS A SRS tail ITZ distance
                        ranks'Z SRS neighbor R tail
                        tail R SUM OF tail AN 1
                OIC
            IM OUTTA YR neighbors
            head R SUM OF head AN 1
        IM OUTTA YR breadth
        DIFFRINT robotRank AN -1, O RLY?
            YA RLY
                I HAS A radix ITZ DIFF OF tail AN first
                DIFFRINT multiplier AN SMALLR OF multiplier AN QUOSHUNT OF 9223372036854775807 AN radix, O RLY?
                    YA RLY, FOUND YR answer
                OIC
                I HAS A robot ITZ A BUKKIT
                robot HAS A offset ITZ first
                robot HAS A radix ITZ radix
                robots HAS A SRS robots'Z count ITZ robot
                robots'Z count R SUM OF robots'Z count AN 1
                initial R SUM OF initial AN PRODUKT OF multiplier AN DIFF OF robotRank AN first
                multiplier R PRODUKT OF multiplier AN radix
                I HAS A distance ITZ distances'Z SRS robotRank
                total R SUM OF total AN distance
                lowerBound R BIGGR OF lowerBound AN distance
        OIC
    IM OUTTA YR searches
    DIFFRINT robotCount AN robots'Z count, O RLY?
        YA RLY, FOUND YR answer
    OIC

    I HAS A moves ITZ A BUKKIT
    IM IN YR mapping UPPIN YR rank TIL BOTH SAEM rank AN tail
        I HAS A position ITZ positions'Z SRS rank
        IM IN YR directions UPPIN YR direction TIL BOTH SAEM direction AN 4
            I HAS A neighbor ITZ SUM OF position AN I IZ offset YR direction AN YR width MKAY
            I HAS A nextTile ITZ ranks'Z SRS neighbor
            BOTH SAEM nextTile AN -1, O RLY?
                YA RLY, nextTile R rank
            OIC
            moves HAS A SRS SUM OF PRODUKT OF rank AN 4 AN direction ITZ nextTile
        IM OUTTA YR directions
    IM OUTTA YR mapping
    answer'Z individual R total
    answer'Z broadcast R I IZ broadcastCost YR robots AN YR distances AN YR moves AN YR initial AN YR lowerBound MKAY
    FOUND YR answer
IF U SAY SO

HOW IZ I solveInput YR input
    I HAS A individual ITZ 1
    I HAS A broadcast ITZ 1
    I HAS A regionCount ITZ 0
    I HAS A rows ITZ A BUKKIT
    I HAS A width ITZ 0
    I HAS A height ITZ 0
    I HAS A row ITZ ""
    I HAS A lineFeed ITZ MAEK ":)" A YARN
    I HAS A carriageReturn ITZ MAEK ":3" A YARN
    I HAS A inputLength ITZ I IZ STRING'Z LEN YR input MKAY
    IM IN YR parsing UPPIN YR index TIL BOTH SAEM index AN inputLength
        I HAS A symbol ITZ I IZ STRING'Z AT YR input AN YR index MKAY
        BOTH SAEM symbol AN lineFeed, O RLY?
            YA RLY, symbol R "newline"
            MEBBE BOTH SAEM symbol AN carriageReturn
                symbol R "carriageReturn"
        OIC
        symbol, WTF?
            OMG "newline"
                DIFFRINT row AN "", O RLY?
                    YA RLY
                        height R SUM OF height AN 1
                        rows HAS A SRS height ITZ row
                        width R BIGGR OF width AN I IZ STRING'Z LEN YR row MKAY
                        row R ""
                    MEBBE DIFFRINT height AN 0
                        I HAS A answer ITZ I IZ solveRegion YR rows AN YR width AN YR height MKAY
                        BOTH SAEM answer'Z broadcast AN -1, O RLY?
                            YA RLY
                                VISIBLE "Could not solve the map with one robot and one shelter per connected area."
                                FOUND YR FAIL
                        OIC
                        individual R PRODUKT OF individual AN answer'Z individual
                        broadcast R PRODUKT OF broadcast AN answer'Z broadcast
                        regionCount R SUM OF regionCount AN 1
                        I HAS A emptyRows ITZ A BUKKIT
                        rows R emptyRows
                        width R 0
                        height R 0
                OIC
                GTFO
            OMG "carriageReturn"
                BOTH SAEM I IZ STRING'Z AT YR input AN YR SUM OF index AN 1 MKAY AN lineFeed, O RLY?
                    YA RLY, GTFO
                OIC
                VISIBLE "Invalid map."
                FOUND YR FAIL
            OMG "#"
            OMG "."
            OMG "@"
            OMG "S"
                row R SMOOSH row AN symbol MKAY
                GTFO
            OMGWTF
                VISIBLE "Invalid map."
                FOUND YR FAIL
        OIC
    IM OUTTA YR parsing
    BOTH SAEM regionCount AN 0, O RLY?
        YA RLY
            VISIBLE "Empty map."
            FOUND YR FAIL
    OIC
    VISIBLE individual
    VISIBLE broadcast
    FOUND YR WIN
IF U SAY SO

I HAS A file ITZ I IZ STDIO'Z OPEN YR "/dev/stdin" AN YR "r" MKAY
I HAS A input ITZ ""
IM IN YR loading
    I HAS A chunk ITZ I IZ STDIO'Z LUK YR file AN YR 4096 MKAY
    BOTH SAEM chunk AN "", O RLY?
        YA RLY, GTFO
    OIC
    input R SMOOSH input AN chunk MKAY
IM OUTTA YR loading
I HAS A readError ITZ I IZ STDIO'Z DIAF YR file MKAY
I IZ STDIO'Z CLOSE YR file MKAY
readError, O RLY?
    YA RLY, VISIBLE "Could not read the map."
    NO WAI
        I HAS A terminator ITZ MAEK ":):)" A YARN
        I IZ solveInput YR SMOOSH input AN terminator MKAY MKAY
OIC
KTHXBYE

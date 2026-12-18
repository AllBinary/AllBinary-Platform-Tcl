#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.input

if {[info object isa class ::PCKeyFactory]} {
    oo::define ::PCKeyFactory superclass ::JObject
} else {
oo::class create ::PCKeyFactory {
    superclass ::JObject
}
}

oo::define ::PCKeyFactory {
    method initDefaults_PCKeyFactory {} {
        my variable UNKNOWN ENTER _A _B _C _D _E _F _G _H _I _J _K _L _M _N _O _P _Q _R _S _T _U _V _W _X _Y _Z a b c d e f g h i j k l m n o p q r s t u v w x y z ZERO ONE TWO THREE FOUR FIVE SIX SEVEN EIGHT NINE DPAD_UP DPAD_DOWN DPAD_LEFT DPAD_RIGHT DPAD_UP2 DPAD_DOWN2 DPAD_LEFT2 DPAD_RIGHT2 COMMA SPACE DEL STAR QUESTION PERIOD ESCAPE BACK_SPACE
        set UNKNOWN {}
        set ENTER {}
        set _A {}
        set _B {}
        set _C {}
        set _D {}
        set _E {}
        set _F {}
        set _G {}
        set _H {}
        set _I {}
        set _J {}
        set _K {}
        set _L {}
        set _M {}
        set _N {}
        set _O {}
        set _P {}
        set _Q {}
        set _R {}
        set _S {}
        set _T {}
        set _U {}
        set _V {}
        set _W {}
        set _X {}
        set _Y {}
        set _Z {}
        set a {}
        set b {}
        set c {}
        set d {}
        set e {}
        set f {}
        set g {}
        set h {}
        set i {}
        set j {}
        set k {}
        set l {}
        set m {}
        set n {}
        set o {}
        set p {}
        set q {}
        set r {}
        set s {}
        set t {}
        set u {}
        set v {}
        set w {}
        set x {}
        set y {}
        set z {}
        set ZERO {}
        set ONE {}
        set TWO {}
        set THREE {}
        set FOUR {}
        set FIVE {}
        set SIX {}
        set SEVEN {}
        set EIGHT {}
        set NINE {}
        set DPAD_UP {}
        set DPAD_DOWN {}
        set DPAD_LEFT {}
        set DPAD_RIGHT {}
        set DPAD_UP2 {}
        set DPAD_DOWN2 {}
        set DPAD_LEFT2 {}
        set DPAD_RIGHT2 {}
        set COMMA {}
        set SPACE {}
        set DEL {}
        set STAR {}
        set QUESTION {}
        set PERIOD {}
        set ESCAPE {}
        set BACK_SPACE {}
    }
    method initFields_PCKeyFactory {} {
        my jset UNKNOWN [::PCGameKey new 254 "UNKNOWN"]
        my jset ENTER [::PCGameKey new 13 "Enter"]
        my jset _A [::PCGameKey new 65 "A"]
        my jset _B [::PCGameKey new 66 "B"]
        my jset _C [::PCGameKey new 67 "C"]
        my jset _D [::PCGameKey new 68 "D"]
        my jset _E [::PCGameKey new 69 "E"]
        my jset _F [::PCGameKey new 70 "F"]
        my jset _G [::PCGameKey new 71 "G"]
        my jset _H [::PCGameKey new 72 "H"]
        my jset _I [::PCGameKey new 73 "I"]
        my jset _J [::PCGameKey new 74 "J"]
        my jset _K [::PCGameKey new 75 "K"]
        my jset _L [::PCGameKey new 76 "L"]
        my jset _M [::PCGameKey new 77 "M"]
        my jset _N [::PCGameKey new 78 "N"]
        my jset _O [::PCGameKey new 79 "O"]
        my jset _P [::PCGameKey new 80 "P"]
        my jset _Q [::PCGameKey new 81 "Q"]
        my jset _R [::PCGameKey new 82 "R"]
        my jset _S [::PCGameKey new 83 "S"]
        my jset _T [::PCGameKey new 84 "T"]
        my jset _U [::PCGameKey new 85 "U"]
        my jset _V [::PCGameKey new 86 "V"]
        my jset _W [::PCGameKey new 87 "W"]
        my jset _X [::PCGameKey new 88 "X"]
        my jset _Y [::PCGameKey new 89 "Y"]
        my jset _Z [::PCGameKey new 90 "Z"]
        my jset a [::PCGameKey new 97 "a"]
        my jset b [::PCGameKey new 98 "b"]
        my jset c [::PCGameKey new 99 "c"]
        my jset d [::PCGameKey new 100 "d"]
        my jset e [::PCGameKey new 101 "e"]
        my jset f [::PCGameKey new 102 "f"]
        my jset g [::PCGameKey new 103 "g"]
        my jset h [::PCGameKey new 104 "h"]
        my jset i [::PCGameKey new 105 "i"]
        my jset j [::PCGameKey new 106 "j"]
        my jset k [::PCGameKey new 107 "k"]
        my jset l [::PCGameKey new 108 "l"]
        my jset m [::PCGameKey new 109 "m"]
        my jset n [::PCGameKey new 110 "n"]
        my jset o [::PCGameKey new 111 "o"]
        my jset p [::PCGameKey new 112 "p"]
        my jset q [::PCGameKey new 113 "q"]
        my jset r [::PCGameKey new 114 "r"]
        my jset s [::PCGameKey new 115 "s"]
        my jset t [::PCGameKey new 116 "t"]
        my jset u [::PCGameKey new 117 "u"]
        my jset v [::PCGameKey new 118 "v"]
        my jset w [::PCGameKey new 119 "w"]
        my jset x [::PCGameKey new 120 [[::PositionStrings::getInstance] jget X]]
        my jset y [::PCGameKey new 121 [[::PositionStrings::getInstance] jget Y]]
        my jset z [::PCGameKey new 122 "z"]
        my jset ZERO [::PCGameKey new 48 [[::CommonPhoneStrings::getInstance] jget ZERO]]
        my jset ONE [::PCGameKey new 49 [[::CommonPhoneStrings::getInstance] jget ONE]]
        my jset TWO [::PCGameKey new 50 [[::CommonPhoneStrings::getInstance] jget TWO]]
        my jset THREE [::PCGameKey new 51 [[::CommonPhoneStrings::getInstance] jget THREE]]
        my jset FOUR [::PCGameKey new 52 [[::CommonPhoneStrings::getInstance] jget FOUR]]
        my jset FIVE [::PCGameKey new 53 [[::CommonPhoneStrings::getInstance] jget FIVE]]
        my jset SIX [::PCGameKey new 54 [[::CommonPhoneStrings::getInstance] jget SIX]]
        my jset SEVEN [::PCGameKey new 55 [[::CommonPhoneStrings::getInstance] jget SEVEN]]
        my jset EIGHT [::PCGameKey new 56 [[::CommonPhoneStrings::getInstance] jget EIGHT]]
        my jset NINE [::PCGameKey new 57 [[::CommonPhoneStrings::getInstance] jget NINE]]
        my jset DPAD_UP [::PCGameKey new 38 [[::CommonPhoneStrings::getInstance] jget UP]]
        my jset DPAD_DOWN [::PCGameKey new 40 [[::CommonPhoneStrings::getInstance] jget DOWN]]
        my jset DPAD_LEFT [::PCGameKey new 37 [[::CommonPhoneStrings::getInstance] jget LEFT]]
        my jset DPAD_RIGHT [::PCGameKey new 39 [[::CommonPhoneStrings::getInstance] jget RIGHT]]
        my jset DPAD_UP2 [my jget DPAD_UP]
        my jset DPAD_DOWN2 [my jget DPAD_DOWN]
        my jset DPAD_LEFT2 [my jget DPAD_LEFT]
        my jset DPAD_RIGHT2 [my jget DPAD_RIGHT]
        my jset COMMA [::PCGameKey new 44 "COMMA"]
        my jset SPACE [::PCGameKey new 32 "SPACE"]
        my jset DEL [::PCGameKey new 46 "DEL"]
        my jset STAR [::PCGameKey new 42 [[::CommonPhoneStrings::getInstance] jget STAR]]
        my jset QUESTION [::PCGameKey new 47 "?"]
        my jset PERIOD [::PCGameKey new 46 [[::CommonSeps::getInstance] jget PERIOD]]
        my jset ESCAPE [::PCGameKey new 27 "Esc"]
        my jset BACK_SPACE [::PCGameKey new 8 "Backspace"]
        return
    }

    constructor {} {
        my initDefaults_PCKeyFactory
        next
        my initFields_PCKeyFactory
    }
    
    

    method isSubmission {input} {
        if {[expr {$input eq [my jget ENTER]}]} {
            return true
        }
        return false
    }
    

    method isDelete {input} {
        if {[expr {$input eq [my jget DEL]}]} {
            return true
        }
        return false
    }
    

    method isBackSpace {input} {
        if {[expr {$input eq [my jget BACK_SPACE]}]} {
            return true
        }
        return false
    }
    

    method isUp {input} {
        if {[expr {[expr {$input eq [my jget DPAD_UP]}] || [expr {$input eq [my jget DPAD_UP2]}]}]} {
            return true
        }
        return false
    }
    

    method isDown {input} {
        if {[expr {[expr {$input eq [my jget DPAD_DOWN]}] || [expr {$input eq [my jget DPAD_DOWN2]}]}]} {
            return true
        }
        return false
    }
    

    method isLeft {input} {
        if {[expr {[expr {$input eq [my jget DPAD_LEFT]}] || [expr {$input eq [my jget DPAD_LEFT2]}]}]} {
            return true
        }
        return false
    }
    

    method isRight {input} {
        if {[expr {[expr {$input eq [my jget DPAD_RIGHT]}] || [expr {$input eq [my jget DPAD_RIGHT2]}]}]} {
            return true
        }
        return false
    }
    

    method isEnter {input} {
        if {[expr {$input eq [my jget ENTER]}]} {
            return true
        }
        return false
    }
}
jregisterclass {org.allbinary.game.input.PCKeyFactory} ::PCKeyFactory

namespace eval ::PCKeyFactory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::PCKeyFactory new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::PCKeyFactory::staticGet_SINGLETON]
    }
}



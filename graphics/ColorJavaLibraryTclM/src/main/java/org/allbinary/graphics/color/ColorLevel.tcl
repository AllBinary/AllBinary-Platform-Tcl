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
# package org.allbinary.graphics.color

if {[info object isa class ::ColorLevel]} {
    oo::define ::ColorLevel superclass ::JObject
} else {
oo::class create ::ColorLevel {
    superclass ::JObject
}
}

oo::define ::ColorLevel {
    method initDefaults_ColorLevel {} {
    }
    method initFields_ColorLevel {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.graphics.color.ColorLevel} ::ColorLevel

namespace eval ::ColorLevel {
    variable COLOR_MASKValue {}
    variable COLOR_MASKSet 0
    proc staticGet_COLOR_MASK {} {
        variable COLOR_MASKValue
        variable COLOR_MASKSet
        if {!$COLOR_MASKSet} {
            set COLOR_MASKSet 1
            set COLOR_MASKValue [jint 0x00FFFFFF]
        }
        return $COLOR_MASKValue
    }
    proc staticSet_COLOR_MASK {value} {
        variable COLOR_MASKValue
        variable COLOR_MASKSet
        set COLOR_MASKSet 1
        set COLOR_MASKValue $value
    }
    variable MINValue {}
    variable MINSet 0
    proc staticGet_MIN {} {
        variable MINValue
        variable MINSet
        if {!$MINSet} {
            set MINSet 1
            set MINValue 0x44
        }
        return $MINValue
    }
    proc staticSet_MIN {value} {
        variable MINValue
        variable MINSet
        set MINSet 1
        set MINValue $value
    }
    variable AVGValue {}
    variable AVGSet 0
    proc staticGet_AVG {} {
        variable AVGValue
        variable AVGSet
        if {!$AVGSet} {
            set AVGSet 1
            set AVGValue 0x77
        }
        return $AVGValue
    }
    proc staticSet_AVG {value} {
        variable AVGValue
        variable AVGSet
        set AVGSet 1
        set AVGValue $value
    }
    variable LIGHTValue {}
    variable LIGHTSet 0
    proc staticGet_LIGHT {} {
        variable LIGHTValue
        variable LIGHTSet
        if {!$LIGHTSet} {
            set LIGHTSet 1
            set LIGHTValue 0xAA
        }
        return $LIGHTValue
    }
    proc staticSet_LIGHT {value} {
        variable LIGHTValue
        variable LIGHTSet
        set LIGHTSet 1
        set LIGHTValue $value
    }
    variable HIGHValue {}
    variable HIGHSet 0
    proc staticGet_HIGH {} {
        variable HIGHValue
        variable HIGHSet
        if {!$HIGHSet} {
            set HIGHSet 1
            set HIGHValue 0xEE
        }
        return $HIGHValue
    }
    proc staticSet_HIGH {value} {
        variable HIGHValue
        variable HIGHSet
        set HIGHSet 1
        set HIGHValue $value
    }
}



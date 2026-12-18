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
# package org.allbinary.input.automation.robot

if {[info object isa class ::TempInputRobotNames]} {
    oo::define ::TempInputRobotNames superclass ::JObject
} else {
oo::class create ::TempInputRobotNames {
    superclass ::JObject
}
}

oo::define ::TempInputRobotNames {
    method initDefaults_TempInputRobotNames {} {
    }
    method initFields_TempInputRobotNames {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.robot.TempInputRobotNames} ::TempInputRobotNames

namespace eval ::TempInputRobotNames {
    variable LOW_NAMEValue {}
    variable LOW_NAMESet 0
    proc staticGet_LOW_NAME {} {
        variable LOW_NAMEValue
        variable LOW_NAMESet
        if {!$LOW_NAMESet} {
            set LOW_NAMESet 1
            set LOW_NAMEValue "Low Level"
        }
        return $LOW_NAMEValue
    }
    proc staticSet_LOW_NAME {value} {
        variable LOW_NAMEValue
        variable LOW_NAMESet
        set LOW_NAMESet 1
        set LOW_NAMEValue $value
    }
    variable SYS_NAMEValue {}
    variable SYS_NAMESet 0
    proc staticGet_SYS_NAME {} {
        variable SYS_NAMEValue
        variable SYS_NAMESet
        if {!$SYS_NAMESet} {
            set SYS_NAMESet 1
            set SYS_NAMEValue "System Drivers"
        }
        return $SYS_NAMEValue
    }
    proc staticSet_SYS_NAME {value} {
        variable SYS_NAMEValue
        variable SYS_NAMESet
        set SYS_NAMESet 1
        set SYS_NAMEValue $value
    }
    variable DX_NAMEValue {}
    variable DX_NAMESet 0
    proc staticGet_DX_NAME {} {
        variable DX_NAMEValue
        variable DX_NAMESet
        if {!$DX_NAMESet} {
            set DX_NAMESet 1
            set DX_NAMEValue "DirectX"
        }
        return $DX_NAMEValue
    }
    proc staticSet_DX_NAME {value} {
        variable DX_NAMEValue
        variable DX_NAMESet
        set DX_NAMESet 1
        set DX_NAMEValue $value
    }
}



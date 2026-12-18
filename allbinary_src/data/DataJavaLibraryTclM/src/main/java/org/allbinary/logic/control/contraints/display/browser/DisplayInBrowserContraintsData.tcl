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
# package org.allbinary.logic.control.contraints.display.browser

if {[info object isa class ::DisplayInBrowserContraintsData]} {
    oo::define ::DisplayInBrowserContraintsData superclass ::JObject
} else {
oo::class create ::DisplayInBrowserContraintsData {
    superclass ::JObject
}
}

oo::define ::DisplayInBrowserContraintsData {
    method initDefaults_DisplayInBrowserContraintsData {} {
    }
    method initFields_DisplayInBrowserContraintsData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsData} ::DisplayInBrowserContraintsData

namespace eval ::DisplayInBrowserContraintsData {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue "DISPLAYBROWSERCONSTRAINTS_NAME"
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
    variable FRAMEABLEValue {}
    variable FRAMEABLESet 0
    proc staticGet_FRAMEABLE {} {
        variable FRAMEABLEValue
        variable FRAMEABLESet
        if {!$FRAMEABLESet} {
            set FRAMEABLESet 1
            set FRAMEABLEValue "DISPLAYBROWSERCONSTRAINTS_FRAMEABLE"
        }
        return $FRAMEABLEValue
    }
    proc staticSet_FRAMEABLE {value} {
        variable FRAMEABLEValue
        variable FRAMEABLESet
        set FRAMEABLESet 1
        set FRAMEABLEValue $value
    }
    variable MOUNTABLEValue {}
    variable MOUNTABLESet 0
    proc staticGet_MOUNTABLE {} {
        variable MOUNTABLEValue
        variable MOUNTABLESet
        if {!$MOUNTABLESet} {
            set MOUNTABLESet 1
            set MOUNTABLEValue "DISPLAYBROWSERCONSTRAINTS_MOUNTABLE"
        }
        return $MOUNTABLEValue
    }
    proc staticSet_MOUNTABLE {value} {
        variable MOUNTABLEValue
        variable MOUNTABLESet
        set MOUNTABLESet 1
        set MOUNTABLEValue $value
    }
    variable QUICKFRAMEABLEValue {}
    variable QUICKFRAMEABLESet 0
    proc staticGet_QUICKFRAMEABLE {} {
        variable QUICKFRAMEABLEValue
        variable QUICKFRAMEABLESet
        if {!$QUICKFRAMEABLESet} {
            set QUICKFRAMEABLESet 1
            set QUICKFRAMEABLEValue "DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE"
        }
        return $QUICKFRAMEABLEValue
    }
    proc staticSet_QUICKFRAMEABLE {value} {
        variable QUICKFRAMEABLEValue
        variable QUICKFRAMEABLESet
        set QUICKFRAMEABLESet 1
        set QUICKFRAMEABLEValue $value
    }
    variable MOUNTABLELINKValue {}
    variable MOUNTABLELINKSet 0
    proc staticGet_MOUNTABLELINK {} {
        variable MOUNTABLELINKValue
        variable MOUNTABLELINKSet
        if {!$MOUNTABLELINKSet} {
            set MOUNTABLELINKSet 1
            set MOUNTABLELINKValue "DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK"
        }
        return $MOUNTABLELINKValue
    }
    proc staticSet_MOUNTABLELINK {value} {
        variable MOUNTABLELINKValue
        variable MOUNTABLELINKSet
        set MOUNTABLELINKSet 1
        set MOUNTABLELINKValue $value
    }
}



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
# package org.allbinary.input.automation.module.generic

if {[info object isa class ::GenericConfigData]} {
    oo::define ::GenericConfigData superclass ::JObject
} else {
oo::class create ::GenericConfigData {
    superclass ::JObject
}
}

oo::define ::GenericConfigData {
    method initDefaults_GenericConfigData {} {
    }
    method initFields_GenericConfigData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.GenericConfigData} ::GenericConfigData

namespace eval ::GenericConfigData {
    variable RELATIVE_PATHValue {}
    variable RELATIVE_PATHSet 0
    proc staticGet_RELATIVE_PATH {} {
        variable RELATIVE_PATHValue
        variable RELATIVE_PATHSet
        if {!$RELATIVE_PATHSet} {
            set RELATIVE_PATHSet 1
            set RELATIVE_PATHValue "./"
        }
        return $RELATIVE_PATHValue
    }
    proc staticSet_RELATIVE_PATH {value} {
        variable RELATIVE_PATHValue
        variable RELATIVE_PATHSet
        set RELATIVE_PATHSet 1
        set RELATIVE_PATHValue $value
    }
    variable CONFIG_PATHValue {}
    variable CONFIG_PATHSet 0
    proc staticGet_CONFIG_PATH {} {
        variable CONFIG_PATHValue
        variable CONFIG_PATHSet
        if {!$CONFIG_PATHSet} {
            set CONFIG_PATHSet 1
            set CONFIG_PATHValue "modules/configs/"
        }
        return $CONFIG_PATHValue
    }
    proc staticSet_CONFIG_PATH {value} {
        variable CONFIG_PATHValue
        variable CONFIG_PATHSet
        set CONFIG_PATHSet 1
        set CONFIG_PATHValue $value
    }
    variable MODULE_RELATIVE_PATHValue {}
    variable MODULE_RELATIVE_PATHSet 0
    proc staticGet_MODULE_RELATIVE_PATH {} {
        variable MODULE_RELATIVE_PATHValue
        variable MODULE_RELATIVE_PATHSet
        if {!$MODULE_RELATIVE_PATHSet} {
            set MODULE_RELATIVE_PATHSet 1
            set MODULE_RELATIVE_PATHValue [string cat [string cat [::GenericConfigData::staticGet_RELATIVE_PATH] [::GenericConfigData::staticGet_CONFIG_PATH]] "allbinary/input/automation/module/"]
        }
        return $MODULE_RELATIVE_PATHValue
    }
    proc staticSet_MODULE_RELATIVE_PATH {value} {
        variable MODULE_RELATIVE_PATHValue
        variable MODULE_RELATIVE_PATHSet
        set MODULE_RELATIVE_PATHSet 1
        set MODULE_RELATIVE_PATHValue $value
    }
    variable GAME_MODULE_RELATIVE_PATHValue {}
    variable GAME_MODULE_RELATIVE_PATHSet 0
    proc staticGet_GAME_MODULE_RELATIVE_PATH {} {
        variable GAME_MODULE_RELATIVE_PATHValue
        variable GAME_MODULE_RELATIVE_PATHSet
        if {!$GAME_MODULE_RELATIVE_PATHSet} {
            set GAME_MODULE_RELATIVE_PATHSet 1
            set GAME_MODULE_RELATIVE_PATHValue [string cat [::GenericConfigData::staticGet_MODULE_RELATIVE_PATH] "game/"]
        }
        return $GAME_MODULE_RELATIVE_PATHValue
    }
    proc staticSet_GAME_MODULE_RELATIVE_PATH {value} {
        variable GAME_MODULE_RELATIVE_PATHValue
        variable GAME_MODULE_RELATIVE_PATHSet
        set GAME_MODULE_RELATIVE_PATHSet 1
        set GAME_MODULE_RELATIVE_PATHValue $value
    }
    variable MMO_GAME_MODULE_RELATIVE_PATHValue {}
    variable MMO_GAME_MODULE_RELATIVE_PATHSet 0
    proc staticGet_MMO_GAME_MODULE_RELATIVE_PATH {} {
        variable MMO_GAME_MODULE_RELATIVE_PATHValue
        variable MMO_GAME_MODULE_RELATIVE_PATHSet
        if {!$MMO_GAME_MODULE_RELATIVE_PATHSet} {
            set MMO_GAME_MODULE_RELATIVE_PATHSet 1
            set MMO_GAME_MODULE_RELATIVE_PATHValue [string cat [::GenericConfigData::staticGet_GAME_MODULE_RELATIVE_PATH] "mmog/"]
        }
        return $MMO_GAME_MODULE_RELATIVE_PATHValue
    }
    proc staticSet_MMO_GAME_MODULE_RELATIVE_PATH {value} {
        variable MMO_GAME_MODULE_RELATIVE_PATHValue
        variable MMO_GAME_MODULE_RELATIVE_PATHSet
        set MMO_GAME_MODULE_RELATIVE_PATHSet 1
        set MMO_GAME_MODULE_RELATIVE_PATHValue $value
    }
    variable FREE_MMO_GAME_MODULE_RELATIVE_PATHValue {}
    variable FREE_MMO_GAME_MODULE_RELATIVE_PATHSet 0
    proc staticGet_FREE_MMO_GAME_MODULE_RELATIVE_PATH {} {
        variable FREE_MMO_GAME_MODULE_RELATIVE_PATHValue
        variable FREE_MMO_GAME_MODULE_RELATIVE_PATHSet
        if {!$FREE_MMO_GAME_MODULE_RELATIVE_PATHSet} {
            set FREE_MMO_GAME_MODULE_RELATIVE_PATHSet 1
            set FREE_MMO_GAME_MODULE_RELATIVE_PATHValue "free/"
        }
        return $FREE_MMO_GAME_MODULE_RELATIVE_PATHValue
    }
    proc staticSet_FREE_MMO_GAME_MODULE_RELATIVE_PATH {value} {
        variable FREE_MMO_GAME_MODULE_RELATIVE_PATHValue
        variable FREE_MMO_GAME_MODULE_RELATIVE_PATHSet
        set FREE_MMO_GAME_MODULE_RELATIVE_PATHSet 1
        set FREE_MMO_GAME_MODULE_RELATIVE_PATHValue $value
    }
}



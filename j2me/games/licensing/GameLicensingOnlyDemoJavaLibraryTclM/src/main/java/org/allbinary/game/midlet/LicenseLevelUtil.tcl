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
# package org.allbinary.game.midlet

if {[info object isa class ::LicenseLevelUtil]} {
    oo::define ::LicenseLevelUtil superclass ::JObject
} else {
oo::class create ::LicenseLevelUtil {
    superclass ::JObject
}
}

oo::define ::LicenseLevelUtil {
    method initDefaults_LicenseLevelUtil {} {
    }
    method initFields_LicenseLevelUtil {} {
        return
    }

    constructor {} {
        my initDefaults_LicenseLevelUtil
        next
        my initFields_LicenseLevelUtil
    }
    
    

    method getMaxLevel {maxLevel demoLevel} {
        return $demoLevel
    }
}
jregisterclass {org.allbinary.game.midlet.LicenseLevelUtil} ::LicenseLevelUtil

namespace eval ::LicenseLevelUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LicenseLevelUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::LicenseLevelUtil::staticGet_instance]
    }
}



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
# package org.allbinary

if {[info object isa class ::AndroidUtil]} {
    oo::define ::AndroidUtil superclass ::JObject
} else {
oo::class create ::AndroidUtil {
    superclass ::JObject
}
}

oo::define ::AndroidUtil {
    method initDefaults_AndroidUtil {} {
    }
    method initFields_AndroidUtil {} {
        return
    }

    constructor {} {
        next
    }
    
    
}
jregisterclass {org.allbinary.AndroidUtil} ::AndroidUtil

namespace eval ::AndroidUtil {
    variable NULL_ACTIVITYValue {}
    variable NULL_ACTIVITYSet 0
    proc staticGet_NULL_ACTIVITY {} {
        variable NULL_ACTIVITYValue
        variable NULL_ACTIVITYSet
        if {!$NULL_ACTIVITYSet} {
            set NULL_ACTIVITYSet 1
            set NULL_ACTIVITYValue [::Activity new]
        }
        return $NULL_ACTIVITYValue
    }
    proc staticSet_NULL_ACTIVITY {value} {
        variable NULL_ACTIVITYValue
        variable NULL_ACTIVITYSet
        set NULL_ACTIVITYSet 1
        set NULL_ACTIVITYValue $value
    }
    variable versionValue {}
    variable versionSet 0
    proc staticGet_version {} {
        variable versionValue
        variable versionSet
        if {!$versionSet} {
            set versionSet 1
            set versionValue [string trim [[::Build::staticGet_VERSION] jget SDK]]
        }
        return $versionValue
    }
    proc staticSet_version {value} {
        variable versionValue
        variable versionSet
        set versionSet 1
        set versionValue $value
    }
    proc isMemoryRestrictive {} {
        if {[expr {[::AndroidUtil::staticGet_version] < 30}]} {
            return true
        }
        return false
    }
    proc isAndroid {} {
        return true
    }
}



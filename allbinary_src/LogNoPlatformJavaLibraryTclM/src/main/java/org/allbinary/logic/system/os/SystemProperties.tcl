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
# package org.allbinary.logic.system.os

#NoPlatform
if {[info object isa class ::SystemProperties]} {
    oo::define ::SystemProperties superclass ::JObject
} else {
oo::class create ::SystemProperties {
    superclass ::JObject
}
}

oo::define ::SystemProperties {
    method initDefaults_SystemProperties {} {
    }
    method initFields_SystemProperties {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_SystemProperties
        next
        my initFields_SystemProperties
    }
    

    method getName {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getArch {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getVersion {} {
        ::error [jexception RuntimeException {}]
    }
    

    method getUserHomePath {} {
        ::error [jexception RuntimeException {}]
    }
}
jregisterclass {org.allbinary.logic.system.os.SystemProperties} ::SystemProperties

namespace eval ::SystemProperties {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SystemProperties new]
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
        return [::SystemProperties::staticGet_instance]
    }
}



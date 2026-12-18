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
# package org.allbinary.globals

if {[info object isa class ::MESSAGES]} {
    oo::define ::MESSAGES superclass ::JObject
} else {
oo::class create ::MESSAGES {
    superclass ::JObject
}
}

oo::define ::MESSAGES {
    method initDefaults_MESSAGES {} {
    }
    method initFields_MESSAGES {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.globals.MESSAGES} ::MESSAGES

namespace eval ::MESSAGES {
    variable CONTACTADMINValue {}
    variable CONTACTADMINSet 0
    proc staticGet_CONTACTADMIN {} {
        variable CONTACTADMINValue
        variable CONTACTADMINSet
        if {!$CONTACTADMINSet} {
            set CONTACTADMINSet 1
            set CONTACTADMINValue "Please contact the administrator."
        }
        return $CONTACTADMINValue
    }
    proc staticSet_CONTACTADMIN {value} {
        variable CONTACTADMINValue
        variable CONTACTADMINSet
        set CONTACTADMINSet 1
        set CONTACTADMINValue $value
    }
}



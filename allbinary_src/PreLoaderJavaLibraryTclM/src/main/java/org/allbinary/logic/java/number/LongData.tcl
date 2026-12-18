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
# package org.allbinary.logic.java.number

if {[info object isa class ::LongData]} {
    oo::define ::LongData superclass ::JObject
} else {
oo::class create ::LongData {
    superclass ::JObject
}
}

oo::define ::LongData {
    method initDefaults_LongData {} {
    }
    method initFields_LongData {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.java.number.LongData} ::LongData

namespace eval ::LongData {
    variable MAX_LONG_LENGTHValue {}
    variable MAX_LONG_LENGTHSet 0
    proc staticGet_MAX_LONG_LENGTH {} {
        variable MAX_LONG_LENGTHValue
        variable MAX_LONG_LENGTHSet
        if {!$MAX_LONG_LENGTHSet} {
            set MAX_LONG_LENGTHSet 1
            set MAX_LONG_LENGTHValue [string length [jstr [::Long::staticGet_MAX_VALUE]]]
        }
        return $MAX_LONG_LENGTHValue
    }
    proc staticSet_MAX_LONG_LENGTH {value} {
        variable MAX_LONG_LENGTHValue
        variable MAX_LONG_LENGTHSet
        set MAX_LONG_LENGTHSet 1
        set MAX_LONG_LENGTHValue $value
    }
}



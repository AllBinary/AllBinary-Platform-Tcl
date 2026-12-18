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

if {[info object isa class ::LongUtil]} {
    oo::define ::LongUtil superclass ::JObject
} else {
oo::class create ::LongUtil {
    superclass ::JObject
}
}

oo::define ::LongUtil {
    method initDefaults_LongUtil {} {
    }
    method initFields_LongUtil {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.java.number.LongUtil} ::LongUtil

namespace eval ::LongUtil {
    proc fillIn {end} {
        set frameStringBuffer [::StringMaker new]
        if {[expr {[$frameStringBuffer length] < [::LongData::staticGet_MAX_LONG_LENGTH]}]} {
            set commonPhoneStrings [::CommonPhoneStrings::getInstance]
            set size [jint [expr {[::LongData::staticGet_MAX_LONG_LENGTH] - [$frameStringBuffer length]}]]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                $frameStringBuffer append [$commonPhoneStrings jget ZERO]
            }
        }
        $frameStringBuffer append $end
        return [jstr $frameStringBuffer]
    }
}



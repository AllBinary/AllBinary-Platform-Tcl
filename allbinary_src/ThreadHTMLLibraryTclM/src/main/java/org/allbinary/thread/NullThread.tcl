# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.thread

if {[info object isa class ::NullThread]} {
    oo::define ::NullThread superclass ::JObject
} else {
oo::class create ::NullThread {
    superclass ::JObject
}
}

oo::define ::NullThread {
    method initDefaults_NullThread {} {
    }
    method initFields_NullThread {} {
        return
    }

    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.thread.NullThread} ::NullThread

namespace eval ::NullThread {
    variable NULL_THREADValue {}
    variable NULL_THREADSet 0
    proc staticGet_NULL_THREAD {} {
        variable NULL_THREADValue
        variable NULL_THREADSet
        if {!$NULL_THREADSet} {
            set NULL_THREADSet 1
            set NULL_THREADValue [::Thread new [::NullRunnable::getInstance] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        }
        return $NULL_THREADValue
    }
    proc staticSet_NULL_THREAD {value} {
        variable NULL_THREADValue
        variable NULL_THREADSet
        set NULL_THREADSet 1
        set NULL_THREADValue $value
    }
}



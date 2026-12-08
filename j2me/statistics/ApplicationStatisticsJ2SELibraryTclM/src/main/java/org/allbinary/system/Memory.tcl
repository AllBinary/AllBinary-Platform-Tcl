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
# package org.allbinary.system

#ActualPlatform
if {[info object isa class ::Memory]} {
    oo::define ::Memory superclass ::JObject
} else {
oo::class create ::Memory {
    superclass ::JObject
}
}

oo::define ::Memory {
    method initDefaults_Memory {} {
    }
    method initFields_Memory {} {
        return
    }

    constructor {} {
        my initDefaults_Memory
        next
        my initFields_Memory
    }
    
}
jregisterclass {org.allbinary.system.Memory} ::Memory

namespace eval ::Memory {
    proc getInfo {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "Memory: Free: "
        $stringBuffer appendlong [[::Runtime::getRuntime] freeMemory]
        $stringBuffer append " Max: "
        $stringBuffer appendlong [[::Runtime::getRuntime] maxMemory]
        $stringBuffer append " Total: "
        $stringBuffer appendlong [[::Runtime::getRuntime] totalMemory]
        return [jstr $stringBuffer]
    }
}



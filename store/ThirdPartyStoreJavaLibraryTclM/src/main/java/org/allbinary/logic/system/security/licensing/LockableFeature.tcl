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
# package org.allbinary.logic.system.security.licensing

if {[info object isa class ::LockableFeature]} {
    oo::define ::LockableFeature superclass ::JObject
} else {
oo::class create ::LockableFeature {
    superclass ::JObject
}
}

oo::define ::LockableFeature {
    method initFields_LockableFeature {} {
        my jset name {}
        
        return
    }
    

    constructor {name} {
        next
        my initFields_LockableFeature
        my jset name $name
    }
    

    method getName {} {
        return [my jget name]
    }
}

namespace eval ::LockableFeature {
}



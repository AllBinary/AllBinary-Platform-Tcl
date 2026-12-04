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
# package org.allbinary.logic.system.hardware.components

if {[info object isa class ::Component]} {
    oo::define ::Component superclass ::JObject
} else {
oo::class create ::Component {
    superclass ::JObject
}
}

oo::define ::Component {
    method initFields_Component {} {
        my jset name {}
        
        return
    }
    

    constructor {componentName} {
        next
        my initFields_Component
        my jset name $componentName
    }
    

    method toString {} {
        return [my jget name]
    }
}

namespace eval ::Component {
}



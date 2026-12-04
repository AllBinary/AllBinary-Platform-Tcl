# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.eclipse.swt.widgets

if {[info object isa class ::Display]} {
    oo::define ::Display superclass ::JObject
} else {
oo::class create ::Display {
    superclass ::JObject
}
}

oo::define ::Display {
    method initFields_Display {} {
        return
    }

    constructor {} {
        next
        my initFields_Display
    }
    

    method sleep {} {
    }
}

namespace eval ::Display {
}



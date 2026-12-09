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

if {[info object isa class ::EclipseDisplay]} {
    oo::define ::EclipseDisplay superclass ::JObject
} else {
oo::class create ::EclipseDisplay {
    superclass ::JObject
}
}

oo::define ::EclipseDisplay {
    method initDefaults_EclipseDisplay {} {
    }
    method initFields_EclipseDisplay {} {
        return
    }

    constructor {} {
        my initDefaults_EclipseDisplay
        next
        my initFields_EclipseDisplay
    }
    

    method sleep {} {
    }
}
jregisterclass {org.eclipse.swt.widgets.Display} ::EclipseDisplay

namespace eval ::EclipseDisplay {
}



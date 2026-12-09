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
# package org.allbinary.graphics

if {[info object isa class ::ResizableEmptyListener]} {
    oo::define ::ResizableEmptyListener superclass ::JObject
} else {
oo::class create ::ResizableEmptyListener {
    superclass ::JObject
}
}

oo::define ::ResizableEmptyListener {
    method initDefaults_ResizableEmptyListener {} {
    }
    method initFields_ResizableEmptyListener {} {
        return
    }

    constructor {} {
        my initDefaults_ResizableEmptyListener
        next
        my initFields_ResizableEmptyListener
    }
    

    method onResizable {isResizable} {
    }
}
jregisterclass {org.allbinary.graphics.ResizableEmptyListener} ::ResizableEmptyListener {::ResizableListenerInterface}

namespace eval ::ResizableEmptyListener {
}



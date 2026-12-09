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
# package org.allbinary.android.view

if {[info object isa class ::AllBinaryRenderer]} {
    oo::define ::AllBinaryRenderer superclass ::JObject
} else {
oo::class create ::AllBinaryRenderer {
    superclass ::JObject
}
}

oo::define ::AllBinaryRenderer {
    method initDefaults_AllBinaryRenderer {} {
    }
    method initFields_AllBinaryRenderer {} {
        return
    }

    constructor {} {
        my initDefaults_AllBinaryRenderer
        next
        my initFields_AllBinaryRenderer
    }
    
    

    method setRunnable {runnable} {
    }
    

    method clearRunnable {} {
    }
}
jregisterclass {org.allbinary.android.view.AllBinaryRenderer} ::AllBinaryRenderer

namespace eval ::AllBinaryRenderer {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AllBinaryRenderer new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::AllBinaryRenderer::staticGet_instance]
    }
}



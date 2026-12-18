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
# package org.allbinary.graphics.canvas.transition.progress
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ARunnable}

if {[info object isa class ::ProgressRunnable]} {
    oo::define ::ProgressRunnable superclass ::ARunnable
} else {
oo::class create ::ProgressRunnable {
    superclass ::ARunnable
}
}

oo::define ::ProgressRunnable {
    method initDefaults_ProgressRunnable {} {
        my variable midletActivity progressCanvas
        set midletActivity {}
        set progressCanvas {}
    }
    method initFields_ProgressRunnable {} {
        
        
        return
    }
    
    constructor {midletActivity progressCanvas} {
        my initDefaults_ProgressRunnable
        next
        set midletActivity2 $midletActivity
        my jset midletActivity $midletActivity2
        my jset progressCanvas $progressCanvas
    }
    

    method run {} {
    }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.ProgressRunnable} ::ProgressRunnable

namespace eval ::ProgressRunnable {
}



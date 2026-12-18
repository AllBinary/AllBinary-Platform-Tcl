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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ProgressRunnable}

if {[info object isa class ::DismissTitleProgressBarRunnable]} {
    oo::define ::DismissTitleProgressBarRunnable superclass ::ProgressRunnable
} else {
oo::class create ::DismissTitleProgressBarRunnable {
    superclass ::ProgressRunnable
}
}

oo::define ::DismissTitleProgressBarRunnable {
    method initDefaults_DismissTitleProgressBarRunnable {} {
        my variable logUtil ZOOM_OUT_AND_IN
        set logUtil {}
        set ZOOM_OUT_AND_IN {}
    }
    method initFields_DismissTitleProgressBarRunnable {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset ZOOM_OUT_AND_IN [jarrayfrom [list [[::TransistionTypes::getInstance] jget ZOOM_OUT] [[::TransistionTypes::getInstance] jget ZOOM_IN]] {INT}]
        return
    }
    
    constructor {midletActivity progressCanvas} {
        my initDefaults_DismissTitleProgressBarRunnable
        next $midletActivity $progressCanvas
        my initFields_DismissTitleProgressBarRunnable
    }
    

    method run {} {
        try {
            [my jget midletActivity] onDismissProgress [my jget ZOOM_OUT_AND_IN]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.DismissTitleProgressBarRunnable} ::DismissTitleProgressBarRunnable

namespace eval ::DismissTitleProgressBarRunnable {
}



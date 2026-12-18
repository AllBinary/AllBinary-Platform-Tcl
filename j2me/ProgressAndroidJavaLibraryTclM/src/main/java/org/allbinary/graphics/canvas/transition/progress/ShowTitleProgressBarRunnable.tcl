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

if {[info object isa class ::ShowTitleProgressBarRunnable]} {
    oo::define ::ShowTitleProgressBarRunnable superclass ::ProgressRunnable
} else {
oo::class create ::ShowTitleProgressBarRunnable {
    superclass ::ProgressRunnable
}
}

oo::define ::ShowTitleProgressBarRunnable {
    method initDefaults_ShowTitleProgressBarRunnable {} {
        my variable logUtil FADE_IN_HALF
        set logUtil {}
        set FADE_IN_HALF {}
    }
    method initFields_ShowTitleProgressBarRunnable {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset FADE_IN_HALF [jarrayfrom [list [[::TransistionTypes::getInstance] jget FADE_IN_TO_HALF_ALPHA] [[::TransistionTypes::getInstance] jget FADE_IN_FROM_HALF_ALPHA]] {INT}]
        return
    }
    
    constructor {midletActivity progressCanvas} {
        my initDefaults_ShowTitleProgressBarRunnable
        next $midletActivity $progressCanvas
        my initFields_ShowTitleProgressBarRunnable
    }
    

    method run {} {
        try {
            [my jget midletActivity] onShowProgress false [my jget FADE_IN_HALF]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.ShowTitleProgressBarRunnable} ::ShowTitleProgressBarRunnable

namespace eval ::ShowTitleProgressBarRunnable {
}



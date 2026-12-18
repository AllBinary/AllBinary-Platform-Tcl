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

if {[info object isa class ::TitleProgressBarPortionSetProgressRunnable]} {
    oo::define ::TitleProgressBarPortionSetProgressRunnable superclass ::ProgressRunnable
} else {
oo::class create ::TitleProgressBarPortionSetProgressRunnable {
    superclass ::ProgressRunnable
}
}

oo::define ::TitleProgressBarPortionSetProgressRunnable {
    method initDefaults_TitleProgressBarPortionSetProgressRunnable {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TitleProgressBarPortionSetProgressRunnable {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {midletActivity progressCanvas} {
        my initDefaults_TitleProgressBarPortionSetProgressRunnable
        next $midletActivity $progressCanvas
        my initFields_TitleProgressBarPortionSetProgressRunnable
    }
    

    method run {} {
        try {
            set progressCanvas [my jget progressCanvas]
            [my jget midletActivity] onSetProgress [jint [jd2i [expr {[[my jget progressCanvas] getValue] + [expr {[[my jget progressCanvas] getMaxValue] / [expr {double([$progressCanvas getPortion])}]}]}]]] [[my jget progressCanvas] getText]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.TitleProgressBarPortionSetProgressRunnable} ::TitleProgressBarPortionSetProgressRunnable

namespace eval ::TitleProgressBarPortionSetProgressRunnable {
}



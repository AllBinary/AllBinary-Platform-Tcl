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

if {[info object isa class ::TitleProgressBarSetProgressRunnable]} {
    oo::define ::TitleProgressBarSetProgressRunnable superclass ::ProgressRunnable
} else {
oo::class create ::TitleProgressBarSetProgressRunnable {
    superclass ::ProgressRunnable
}
}

oo::define ::TitleProgressBarSetProgressRunnable {
    method initDefaults_TitleProgressBarSetProgressRunnable {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TitleProgressBarSetProgressRunnable {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {midletActivity progressCanvas} {
        my initDefaults_TitleProgressBarSetProgressRunnable
        next $midletActivity $progressCanvas
        my initFields_TitleProgressBarSetProgressRunnable
    }
    

    method run {} {
        try {
            [my jget midletActivity] onSetProgress [jint [jd2i [[my jget progressCanvas] getValue]]] [[my jget progressCanvas] getText]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.TitleProgressBarSetProgressRunnable} ::TitleProgressBarSetProgressRunnable

namespace eval ::TitleProgressBarSetProgressRunnable {
}



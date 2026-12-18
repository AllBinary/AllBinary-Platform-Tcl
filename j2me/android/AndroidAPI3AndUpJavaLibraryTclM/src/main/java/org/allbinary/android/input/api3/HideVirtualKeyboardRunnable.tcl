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
# package org.allbinary.android.input.api3

if {[info object isa class ::HideVirtualKeyboardRunnable]} {
    oo::define ::HideVirtualKeyboardRunnable superclass ::JObject
} else {
oo::class create ::HideVirtualKeyboardRunnable {
    superclass ::JObject
}
}

oo::define ::HideVirtualKeyboardRunnable {
    method initDefaults_HideVirtualKeyboardRunnable {} {
        my variable logUtil activity
        set logUtil {}
        set activity {}
    }
    method initFields_HideVirtualKeyboardRunnable {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {activity} {
        my initDefaults_HideVirtualKeyboardRunnable
        next
        my initFields_HideVirtualKeyboardRunnable
        my jset activity $activity
    }
    

    method run {} {
        my variable logUtil activity
        set commonStrings [::CommonStrings::getInstance]
        try {
            set inputMethodManager [$activity getSystemService [::Context::staticGet_INPUT_METHOD_SERVICE]]
            set viewCompositeInterface $activity
            if {[expr {$viewCompositeInterface eq {}}]} {
                ::ForcedLogUtil::log "Activity Null" [self]
            }
            set view [$viewCompositeInterface getView]
            if {[expr {[$view getWindowToken] eq {}}]} {
                $logUtil putF "Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window" [self] [$commonStrings jget RUN]
                return
            }
            set token [$view getWindowToken]
            $inputMethodManager hideSoftInputFromWindow $token 0
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.android.input.api3.HideVirtualKeyboardRunnable} ::HideVirtualKeyboardRunnable {::Runnable}

namespace eval ::HideVirtualKeyboardRunnable {
}



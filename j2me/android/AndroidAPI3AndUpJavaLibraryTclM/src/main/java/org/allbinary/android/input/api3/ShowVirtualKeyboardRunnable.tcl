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

if {[info object isa class ::ShowVirtualKeyboardRunnable]} {
    oo::define ::ShowVirtualKeyboardRunnable superclass ::JObject
} else {
oo::class create ::ShowVirtualKeyboardRunnable {
    superclass ::JObject
}
}

oo::define ::ShowVirtualKeyboardRunnable {
    method initDefaults_ShowVirtualKeyboardRunnable {} {
        my variable logUtil activity
        set logUtil {}
        set activity {}
    }
    method initFields_ShowVirtualKeyboardRunnable {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {activity} {
        my initDefaults_ShowVirtualKeyboardRunnable
        next
        my initFields_ShowVirtualKeyboardRunnable
        my jset activity $activity
    }
    

    method run {} {
        my variable activity
        try {
            set inputMethodManager [$activity getSystemService [::Context::staticGet_INPUT_METHOD_SERVICE]]
            set viewCompositeInterface $activity
            if {[expr {$viewCompositeInterface eq {}}]} {
                ::ForcedLogUtil::log "Activity Null" [self]
            }
            set view [$viewCompositeInterface getView]
            $inputMethodManager toggleSoftInputFromWindow [$view getWindowToken] [::InputMethodManager::staticGet_SHOW_FORCED] 0
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.android.input.api3.ShowVirtualKeyboardRunnable} ::ShowVirtualKeyboardRunnable {::Runnable}

namespace eval ::ShowVirtualKeyboardRunnable {
}



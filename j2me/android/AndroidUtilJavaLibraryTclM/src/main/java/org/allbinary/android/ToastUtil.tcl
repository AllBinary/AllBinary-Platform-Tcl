# Generated Code Do Not Modify
# package org.allbinary.android

if {[info object isa class ::ToastUtil]} {
    oo::define ::ToastUtil superclass ::JObject
} else {
oo::class create ::ToastUtil {
    superclass ::JObject
}
}

oo::define ::ToastUtil {
    method initDefaults_ToastUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_ToastUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_ToastUtil
        next
        my initFields_ToastUtil
    }
    
    

    method makeToast {view context message time} {
        $view post [::ToastUtil_MakeToast new $context $message $time]
    }
}
jregisterclass {org.allbinary.android.ToastUtil} ::ToastUtil

namespace eval ::ToastUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ToastUtil new]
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
        return [::ToastUtil::staticGet_instance]
    }
}

#A member class instead of a local class using the method parameters since most of the converted languages do not have local classes.
if {[info object isa class ::ToastUtil_MakeToast]} {
    oo::define ::ToastUtil_MakeToast superclass ::JObject
} else {
oo::class create ::ToastUtil_MakeToast {
    superclass ::JObject
}
}

oo::define ::ToastUtil_MakeToast {
    method initDefaults_ToastUtil_MakeToast {} {
        my variable context string time
        set context {}
        set string {}
        set time 0
    }
    method initFields_ToastUtil_MakeToast {} {
            
            
            
        return
    }
        
    constructor {context string time} {
        my initDefaults_ToastUtil_MakeToast
        next
            my jset context $context
            my jset string $string
            my jset time $time
        }
        

        method run {} {
            set logUtil [::LogUtil::getInstance]
            try {
                [::Toast::makeText [my jget context] [my jget string] [my jget time]] show
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
            }
        }
}
jregisterclass {org.allbinary.android.ToastUtil_MakeToast} ::ToastUtil_MakeToast {::Runnable}

namespace eval ::ToastUtil_MakeToast {
}



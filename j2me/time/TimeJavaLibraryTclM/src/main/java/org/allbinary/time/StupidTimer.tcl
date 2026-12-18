# Generated Code Do Not Modify
# package org.allbinary.time

if {[info object isa class ::StupidTimer]} {
    oo::define ::StupidTimer superclass ::JObject
} else {
oo::class create ::StupidTimer {
    superclass ::JObject
}
}

oo::define ::StupidTimer {
    method initDefaults_StupidTimer {} {
        my variable logUtil commonStrings nullUtil threadObjectUtil
        set logUtil {}
        set commonStrings {}
        set nullUtil {}
        set threadObjectUtil {}
    }
    method initFields_StupidTimer {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset nullUtil [::NullUtil::getInstance]
        my jset threadObjectUtil [::ThreadObjectUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_StupidTimer
        next
        my initFields_StupidTimer
    }
    

    method visitBool {visitorInterface} {
        set result [$visitorInterface visit [[my jget nullUtil] jget NULL_OBJECT]]
        set result2 [junbox $result booleanValue]
        return $result2
    }
    

    method visit {visitorInterface timeDelayHelper} {
        my variable commonStrings
        set tookTooLong false
        set WAITING_FOR "Waiting for: "
        ::PreLogUtil::put [jstr [[[::StringMaker new] append $WAITING_FOR] append [[::StringUtil::getInstance] toString1 $visitorInterface]]] [self] [$commonStrings jget VISIT]
        set index 0
        while {[my visitBool $visitorInterface]} {
            if {[expr {[jrem $index 10] == 0}]} {
                ::PreLogUtil::put [jstr [[[::StringMaker new] append $WAITING_FOR] appendint $index]] [self] [$commonStrings jget VISIT]
            }
            jpostincr index 1
            set jmonitorN68720 [self]
            ::JThreads::enter $jmonitorN68720
            try {
                [my jget threadObjectUtil] waitObjectFor [self] 1800
            } finally {::JThreads::leave $jmonitorN68720}
            if {[$timeDelayHelper isTimeTNT]} {
                set tookTooLong true
                break
            }
        }
        if {$tookTooLong} {
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget VISIT] [jexception Exception [jstr [[[::StringMaker new] append "Took Too Long: "] append [[::StringUtil::getInstance] toString1 $visitorInterface]]]]
        } else {
            ::PreLogUtil::put [jstr $timeDelayHelper] [self] [$commonStrings jget VISIT]
        }
    }
    

    method stopWaiting {} {
        set jmonitorN69184 [self]
        ::JThreads::enter $jmonitorN69184
        try {
            [my jget threadObjectUtil] notifyObject [self]
        } finally {::JThreads::leave $jmonitorN69184}
    }
}
jregisterclass {org.allbinary.time.StupidTimer} ::StupidTimer

namespace eval ::StupidTimer {
}



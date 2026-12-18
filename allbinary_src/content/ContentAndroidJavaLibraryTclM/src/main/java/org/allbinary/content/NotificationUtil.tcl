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
# package org.allbinary.content

if {[info object isa class ::NotificationUtil]} {
    oo::define ::NotificationUtil superclass ::JObject
} else {
oo::class create ::NotificationUtil {
    superclass ::JObject
}
}

oo::define ::NotificationUtil {
    method initDefaults_NotificationUtil {} {
        my variable logUtil notificationManager notificationBuilder
        set logUtil {}
        set notificationManager {}
        set notificationBuilder {}
    }
    method initFields_NotificationUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset notificationManager [[[::ResourceUtil::getInstance] getContext] getSystemService [::Context::staticGet_NOTIFICATION_SERVICE]]
        
        return
    }
    
    
    constructor {} {
        my initDefaults_NotificationUtil
        next
        my initFields_NotificationUtil
        set SDK_VERSION [[::AndroidInfoFactory::getInstance] getVersion]
        if {[expr {$SDK_VERSION > 22}]} {
            my jset notificationBuilder [::NotificationBuilderAPI23 new]
        } else {
            my jset notificationBuilder [::NotificationBuilder::staticGet_NULL_NOTIFICATION_BUILDER]
        }
    }
    

    method notify {command resource message} {
        my variable notificationBuilder
        set context [[::ResourceUtil::getInstance] getContext]
        set intent [[::CommandUriAction::getInstance] getIntent $command]
        set integer [[::ResourceUtil::getInstance] getResourceId $resource]
        set FLAG_IMMUTABLE [jint [expr {1 << 26}]]
        set SDK_VERSION [[::AndroidInfoFactory::getInstance] getVersion]
        set pendingIntent [::PendingIntent::getActivity $context 0 $intent [expr {[expr {$SDK_VERSION > 22}] ? $FLAG_IMMUTABLE : 0}]]
        if {[expr {$notificationBuilder eq {}}]} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [$commonStrings jget EXCEPTION] [self] [$commonStrings jget NOT_IMPLEMENTED]
            return
        }
        $notificationBuilder build $context $command $message $integer $pendingIntent
    }
}
jregisterclass {org.allbinary.content.NotificationUtil} ::NotificationUtil

namespace eval ::NotificationUtil {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::NotificationUtil new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::NotificationUtil::staticGet_SINGLETON]
    }
}



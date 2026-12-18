# 
# AllBinary Open License Version 1 
# Copyright (c) 2019 AllBinary 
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
# package org.allbinary.android

if {[info object isa class ::AndroidServicesUtil]} {
    oo::define ::AndroidServicesUtil superclass ::JObject
} else {
oo::class create ::AndroidServicesUtil {
    superclass ::JObject
}
}

oo::define ::AndroidServicesUtil {
    method initDefaults_AndroidServicesUtil {} {
        my variable logUtil resourceUtil SERVICE_LIMIT_MAX IS_SERVICE_RUNNING SERVICE_NOT_FOUND_RUNNING
        set logUtil {}
        set resourceUtil {}
        set SERVICE_LIMIT_MAX 0
        set IS_SERVICE_RUNNING {}
        set SERVICE_NOT_FOUND_RUNNING {}
    }
    method initFields_AndroidServicesUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset resourceUtil [::ResourceUtil::getInstance]
        my jset SERVICE_LIMIT_MAX 1000
        my jset IS_SERVICE_RUNNING "isServiceRunning"
        my jset SERVICE_NOT_FOUND_RUNNING "Service not found Running: "
        return
    }

    constructor {} {
        my initDefaults_AndroidServicesUtil
        next
        my initFields_AndroidServicesUtil
    }
    
    

    method isServiceRunning {name} {
        set activityManager [[[my jget resourceUtil] getContext] getSystemService [::Context::staticGet_ACTIVITY_SERVICE]]
        set runningServicesList [$activityManager getRunningServices [my jget SERVICE_LIMIT_MAX]]
        set runningServiceInfo {}
        set serviceComponent {}
        set serviceName {}
        set size [$runningServicesList size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set runningServiceInfo [$runningServicesList get $index]
            set serviceComponent [$runningServiceInfo jget service]
            set serviceName [jstr $serviceComponent]
            if {[expr {[jstringfind $serviceName $name first] >= 0}]} {
                return true
            }
        }
        [my jget logUtil] putF [string cat [my jget SERVICE_NOT_FOUND_RUNNING] $name] [self] [my jget IS_SERVICE_RUNNING]
        return false
    }
}
jregisterclass {org.allbinary.android.AndroidServicesUtil} ::AndroidServicesUtil

namespace eval ::AndroidServicesUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AndroidServicesUtil new]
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
        return [::AndroidServicesUtil::staticGet_instance]
    }
}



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
# package org.allbinary.data.resource

#Android
if {[info object isa class ::ResourceUtil]} {
    oo::define ::ResourceUtil superclass ::JObject
} else {
oo::class create ::ResourceUtil {
    superclass ::JObject
}
}

oo::define ::ResourceUtil {
    method initDefaults_ResourceUtil {} {
        my variable logUtil context resources hashMap
        set logUtil {}
        set context {}
        set resources {}
        set hashMap {}
    }
    method initFields_ResourceUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset context [[::NullUtil::getInstance] jget NULL_OBJECT]
        my jset resources [[::NullUtil::getInstance] jget NULL_OBJECT]
        my jset hashMap [[::StdUtil::getInstance] createHashtable]
        return
    }
    
    
    constructor {} {
        my initDefaults_ResourceUtil
        next
        my initFields_ResourceUtil
    }
    

    method setLoadingPaths {path ext} {
        [my jget logUtil] putF [[::CommonStrings::getInstance] jget NOT_IMPLEMENTED] [self] "setLoadingPaths"
    }
    

    method getContext {} {
        return [my jget context]
    }
    

    method setContextFromActivity {activity} {
        my jset context $activity
    }
    

    method setContext {aContext} {
        my jset context $aContext
    }
    

    method getResourceId {resource} {
        set value [[my jget hashMap] get $resource]
        if {[expr {[::DebugFactory::getInstance] != [::NoDebug::getInstance]}]} {
            ::PreLogUtil::put [jstr [[[[::StringMaker new] append $resource] append [[::CommonSeps::getInstance] jget COLON]] append [jstr $value]]] [self] "getResourceId"
        }
        return $value
    }
    

    method addResource {resource value} {
        if {[expr {[::DebugFactory::getInstance] != [::NoDebug::getInstance]}]} {
            ::PreLogUtil::put [jstr [[[[::StringMaker new] append $resource] append [[::CommonSeps::getInstance] jget COLON]] append [jstr $value]]] [self] "addResource"
            if {[my containsDuplicate $resource $value]} {
                ::ForcedLogUtil::log [jstr [[[::StringMaker new] append "Found Duplicate Resource: "] append $resource]] [self]
            }
        }
        [my jget hashMap] put $resource $value
    }
    

    method containsDuplicate {resource value} {
        my variable hashMap
        set objectArray [[::HashtableUtil::getInstance] getKeysAsArray $hashMap]
        for {set index [$objectArray length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set integer [$hashMap get [$objectArray get $index]]
            if {[expr {$resource ne [$objectArray get $index]}]} {
                if {[expr {$value ne $integer}]} {
                    if {[expr {[junbox $value intValue] == [junbox $integer intValue]}]} {
                        return true
                    }
                }
            }
        }
        return false
    }
    

    method setResources {resources} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "Resource Loader: "] append [jclassname $resources]]] [self] "setResources"
        my jset resources $resources
    }
    

    method getResourceAsStream {resource} {
        set integer [[my jget hashMap] get $resource]
        set id [junbox $integer intValue]
        set resources [my jget resources]
        set inputStream [$resources openRawResource $id]
        if {[expr {$inputStream ne {}}]} {
            return $inputStream
        }
        return $inputStream
    }
}
jregisterclass {org.allbinary.data.resource.ResourceUtil} ::ResourceUtil

namespace eval ::ResourceUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ResourceUtil new]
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
        return [::ResourceUtil::staticGet_instance]
    }
}



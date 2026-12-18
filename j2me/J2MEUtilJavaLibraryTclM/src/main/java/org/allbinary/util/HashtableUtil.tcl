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
# package org.allbinary.util

if {[info object isa class ::HashtableUtil]} {
    oo::define ::HashtableUtil superclass ::JObject
} else {
oo::class create ::HashtableUtil {
    superclass ::JObject
}
}

oo::define ::HashtableUtil {
    method initDefaults_HashtableUtil {} {
        my variable enumerationUtil
        set enumerationUtil {}
    }
    method initFields_HashtableUtil {} {
        my jset enumerationUtil [::EnumerationUtil::getInstance]
        return
    }

    constructor {} {
        my initDefaults_HashtableUtil
        next
        my initFields_HashtableUtil
    }
    
    

    method putAll {fromHashtable hashtable} {
        my variable enumerationUtil
        set enumeration [$fromHashtable keys]
        set keyCanBeNull {}
        set valueCanBeNull {}
        while {[$enumerationUtil hasMoreElements $enumeration]} {
            set keyCanBeNull [$enumerationUtil nextElement $enumeration]
            set valueCanBeNull [$hashtable get $keyCanBeNull]
            if {[expr {$valueCanBeNull eq {}}]} {
            } else {
                $hashtable put $keyCanBeNull $valueCanBeNull
            }
        }
    }
    

    method getKeysAsArray {hashtable} {
        my variable enumerationUtil
        set objectArray [jarray [$hashtable size] {} {ClassOrInterfaceType}]
        set index 0
        set enumeration [$hashtable keys]
        while {[$enumerationUtil hasMoreElements $enumeration]} {
            $objectArray set [jpostincr index 1] [$enumerationUtil nextElement $enumeration]
        }
        return $objectArray
    }
    

    method getKeysAsList {hashtable} {
        my variable enumerationUtil
        set list [::BasicArrayListS new [$hashtable size]]
        set enumeration [$hashtable keys]
        while {[$enumerationUtil hasMoreElements $enumeration]} {
            $list add [$enumerationUtil nextElement $enumeration]
        }
        return $list
    }
}
jregisterclass {org.allbinary.util.HashtableUtil} ::HashtableUtil

namespace eval ::HashtableUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::HashtableUtil new]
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
        return [::HashtableUtil::staticGet_instance]
    }
}



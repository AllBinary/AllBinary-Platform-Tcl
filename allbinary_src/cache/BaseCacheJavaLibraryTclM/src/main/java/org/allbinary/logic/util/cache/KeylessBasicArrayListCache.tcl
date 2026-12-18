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
# package org.allbinary.logic.util.cache
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::IndexedBasicArrayListCache}

if {[info object isa class ::KeylessBasicArrayListCache]} {
    oo::define ::KeylessBasicArrayListCache superclass ::IndexedBasicArrayListCache
} else {
oo::class create ::KeylessBasicArrayListCache {
    superclass ::IndexedBasicArrayListCache
}
}

oo::define ::KeylessBasicArrayListCache {
    method initDefaults_KeylessBasicArrayListCache {} {
        my variable logUtil basicArrayListUtil
        set logUtil {}
        set basicArrayListUtil {}
    }
    method initFields_KeylessBasicArrayListCache {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset basicArrayListUtil [::BasicArrayListUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_KeylessBasicArrayListCache
        next
        my initFields_KeylessBasicArrayListCache
    }
    
    method get {args} {
        if {[llength $args] == 0} {
        try {
            if {[expr {[my jget index] >= [[my jget list] size]}]} {
                my addDefault
            }
            set list [my getAt [my jpostinc index 1]]
            return $list
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget GET] $e
            return [[my jget basicArrayListUtil] getImmutableInstance]
        }
            return
        }
        return [next {*}$args]
    }
    

    method clear {} {
        my [jsupermethod [self class] clear]
        set basicArrayList {}
        for {set index [jint [expr {[[my jget list] size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set basicArrayList [[[my jget list] jget objectArray] get $index]
            $basicArrayList clear
        }
    }
    
    method log {args} {
        if {[llength $args] == 0} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "S: "
        $stringBuffer appendint [[my jget list] size]
        set S_LABEL " s: "
        set basicArrayList {}
        for {set index [jint [expr {[[my jget list] size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            $stringBuffer append $S_LABEL
            set basicArrayList [[[my jget list] jget objectArray] get $index]
            $stringBuffer appendint [$basicArrayList size]
        }
        return [jstr $stringBuffer]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.logic.util.cache.KeylessBasicArrayListCache} ::KeylessBasicArrayListCache

namespace eval ::KeylessBasicArrayListCache {
}



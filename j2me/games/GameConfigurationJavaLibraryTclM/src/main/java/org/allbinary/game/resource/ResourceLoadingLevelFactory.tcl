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
# package org.allbinary.game.resource

if {[info object isa class ::ResourceLoadingLevelFactory]} {
    oo::define ::ResourceLoadingLevelFactory superclass ::JObject
} else {
oo::class create ::ResourceLoadingLevelFactory {
    superclass ::JObject
}
}

oo::define ::ResourceLoadingLevelFactory {
    method initDefaults_ResourceLoadingLevelFactory {} {
        my variable LOAD_EARLY LOAD_TOUCH LOAD_GAME LEVEL MAX_LEVEL LOAD_ALL RESOURCE_LOADING_LEVEL_ARRAY
        set LOAD_EARLY {}
        set LOAD_TOUCH {}
        set LOAD_GAME {}
        set LEVEL {}
        set MAX_LEVEL {}
        set LOAD_ALL {}
        set RESOURCE_LOADING_LEVEL_ARRAY {}
    }
    method initFields_ResourceLoadingLevelFactory {} {
        my jset LOAD_EARLY [::ResourceLoadingLevel new "Load Early" [::Integer::staticGet_MAX_VALUE]]
        my jset LOAD_TOUCH [::ResourceLoadingLevel new "Load Touch" [jint [expr {[::Integer::staticGet_MAX_VALUE] - 1}]]]
        my jset LOAD_GAME [::ResourceLoadingLevel new "Load Game" [jint [expr {[::Integer::staticGet_MAX_VALUE] - 2}]]]
        my jset LEVEL [::ResourceLoadingLevel new "Level" [jint [expr {[::Integer::staticGet_MAX_VALUE] - 99}]]]
        my jset MAX_LEVEL [::ResourceLoadingLevel new "Max Level" [jint [expr {[::Integer::staticGet_MAX_VALUE] - 100}]]]
        my jset LOAD_ALL [::ResourceLoadingLevel new "Load All" [expr {-1}]]
        my jset RESOURCE_LOADING_LEVEL_ARRAY [jarrayfrom [list [my jget LOAD_ALL] [my jget MAX_LEVEL] [my jget LEVEL] [my jget LOAD_GAME] [my jget LOAD_TOUCH] [my jget LOAD_EARLY]] {ClassOrInterfaceType}]
        return
    }

    constructor {} {
        my initDefaults_ResourceLoadingLevelFactory
        next
        my initFields_ResourceLoadingLevelFactory
    }
    
    

    method getLevelString {level} {
        my variable RESOURCE_LOADING_LEVEL_ARRAY
        for {set index 0} {[expr {$index < [$RESOURCE_LOADING_LEVEL_ARRAY length]}]} {jpostincr index 1} {
            if {[expr {$level == [[$RESOURCE_LOADING_LEVEL_ARRAY get $index] getLevel]}]} {
                return [[$RESOURCE_LOADING_LEVEL_ARRAY get $index] getName]
            }
        }
        return [jstr $level]
    }
}
jregisterclass {org.allbinary.game.resource.ResourceLoadingLevelFactory} ::ResourceLoadingLevelFactory

namespace eval ::ResourceLoadingLevelFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ResourceLoadingLevelFactory new]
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
        return [::ResourceLoadingLevelFactory::staticGet_instance]
    }
}



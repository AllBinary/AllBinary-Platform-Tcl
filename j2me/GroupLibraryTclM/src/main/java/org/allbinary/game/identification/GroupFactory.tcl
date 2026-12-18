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
# package org.allbinary.game.identification

if {[info object isa class ::GroupFactory]} {
    oo::define ::GroupFactory superclass ::JObject
} else {
oo::class create ::GroupFactory {
    superclass ::JObject
}
}

oo::define ::GroupFactory {
    method initDefaults_GroupFactory {} {
        my variable logUtil NULL_GROUP_ARRAY list index
        set logUtil {}
        set NULL_GROUP_ARRAY {}
        set list {}
        set index 0
    }
    method initFields_GroupFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset NULL_GROUP_ARRAY [jarray 0 {} {ClassOrInterfaceType}]
        my jset list [::BasicArrayListD new]
        my jset index 0
        return
    }

    constructor {} {
        my initDefaults_GroupFactory
        next
        my initFields_GroupFactory
    }
    
    

    method getNextGroup {} {
        my variable index
        set group [[[my jget list] jget objectArray] get $index]
        my jpostinc index 1
        return $group
    }
    

    method getNextGroupByName {name} {
        set group [my getNextGroup]
        $group setName $name
        return $group
    }
    

    method init {groups nameArray} {
        my variable list
        set stringMaker [::StringMaker new]
        set stringUtil [::StringUtil::getInstance]
        set TEAM "Team "
        $list clear
        my jset index 0
        set size [$list size]
        set name {}
        while {[expr {$size < [jint $groups]}]} {
            set name [$stringUtil jget EMPTY_STRING]
            if {[expr {$size < [$nameArray length]}]} {
                set name [$nameArray get $size]
            } else {
                $stringMaker delete 0 [$stringMaker length]
                set name [jstr [[$stringMaker append $TEAM] appendint $size]]
            }
            $list add [::Group new $name [jshort [jint [expr {$size + 3}]]]]
            jpostincr size 1
        }
    }
}
jregisterclass {org.allbinary.game.identification.GroupFactory} ::GroupFactory

namespace eval ::GroupFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GroupFactory new]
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
        return [::GroupFactory::staticGet_instance]
    }
}



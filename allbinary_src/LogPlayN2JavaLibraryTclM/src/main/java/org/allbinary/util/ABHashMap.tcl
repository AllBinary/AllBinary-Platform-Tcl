# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HashMap}

if {[info object isa class ::ABHashMap]} {
    oo::define ::ABHashMap superclass ::HashMap
} else {
oo::class create ::ABHashMap {
    superclass ::HashMap
}
}

oo::define ::ABHashMap {
    method initDefaults_ABHashMap {} {
    }
    method initFields_ABHashMap {} {
        return
    }

    constructor {} {
        next
    }
    

    method size {} {
        return [my [jsupermethod [self class] size]]
    }
    

    method isEmpty {} {
        return [my [jsupermethod [self class] isEmpty]]
    }
    

    method get {key} {
        return [my [jsupermethod [self class] get] $key]
    }
    

    method containsKey {key} {
        return [my [jsupermethod [self class] containsKey] $key]
    }
    

    method put {key value} {
        return [my [jsupermethod [self class] put] $key $value]
    }
    

    method putAll {map} {
        my [jsupermethod [self class] putAll] $map
    }
    

    method remove {key} {
        return [my [jsupermethod [self class] remove] $key]
    }
    

    method clear {} {
        my [jsupermethod [self class] clear]
    }
    

    method containsValue {value} {
        return [my [jsupermethod [self class] containsValue] $value]
    }
    

    method keySet {} {
        return [my [jsupermethod [self class] keySet]]
    }
    

    method entrySet {} {
        return [my [jsupermethod [self class] entrySet]]
    }
    

    method getOrDefault {key defaultValue} {
        return [my [jsupermethod [self class] getOrDefault] $key $defaultValue]
    }
    

    method putIfAbsent {key value} {
        return [my [jsupermethod [self class] putIfAbsent] $key $value]
    }
    

    method clone {} {
        return [my [jsupermethod [self class] clone]]
    }
}
jregisterclass {org.allbinary.util.ABHashMap} ::ABHashMap

namespace eval ::ABHashMap {
}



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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Hashtable}

if {[info object isa class ::ABHashtable]} {
    oo::define ::ABHashtable superclass ::Hashtable
} else {
oo::class create ::ABHashtable {
    superclass ::Hashtable
}
}

oo::define ::ABHashtable {
    method initDefaults_ABHashtable {} {
    }
    method initFields_ABHashtable {} {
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
    

    method elements {} {
        return [my [jsupermethod [self class] elements]]
    }
    

    method contains {value} {
        return [my [jsupermethod [self class] contains] $value]
    }
    

    method containsValue {value} {
        return [my [jsupermethod [self class] containsValue] $value]
    }
    

    method containsKey {key} {
        return [my [jsupermethod [self class] containsKey] $key]
    }
    

    method get {key} {
        return [my [jsupermethod [self class] get] $key]
    }
    

    method clear {} {
        my [jsupermethod [self class] clear]
    }
    

    method clone {} {
        return [my [jsupermethod [self class] clone]]
    }
    

    method toString {} {
        return [my [jsupermethod [self class] toString]]
    }
    

    method equals {obj} {
        return [my [jsupermethod [self class] equals] $obj]
    }
    

    method hashCode {} {
        return [my [jsupermethod [self class] hashCode]]
    }
}
jregisterclass {org.allbinary.util.ABHashtable} ::ABHashtable

namespace eval ::ABHashtable {
}



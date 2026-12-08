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
# package org.allbinary.game.input
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Input}

if {[info object isa class ::J2MEGameKey]} {
    oo::define ::J2MEGameKey superclass ::Input
} else {
oo::class create ::J2MEGameKey {
    superclass ::Input
}
}

oo::define ::J2MEGameKey {
    method initDefaults_J2MEGameKey {} {
    }
    method initFields_J2MEGameKey {} {
        return
    }
    
    constructor {key keyName} {
        my initDefaults_J2MEGameKey
        next $key $keyName
        my initFields_J2MEGameKey
        set id [my getId]
        if {[expr {$id >= 0}]} {
            set inputFactory [::InputFactory::getInstance]
            $inputFactory add $id [self]
        }
    }
    

    method toString {} {
        return [jstr [[[::StringMaker new] append "J2MEGameKey: "] append [my [jsupermethod [self class] toString]]]]
    }
    
}
jregisterclass {org.allbinary.game.input.J2MEGameKey} ::J2MEGameKey

namespace eval ::J2MEGameKey {
    proc getString {keyCode} {
        set input [[::InputFactory::getInstance] getInstanceById $keyCode]
        if {[expr {$input ne {}}]} {
            return [$input getName]
        } else {
            return [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
    }
}



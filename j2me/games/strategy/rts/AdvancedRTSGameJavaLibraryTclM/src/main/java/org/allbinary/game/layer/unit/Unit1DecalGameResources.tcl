# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.unit
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicGameResources}

if {[info object isa class ::Unit1DecalGameResources]} {
    oo::define ::Unit1DecalGameResources superclass ::BasicGameResources
} else {
oo::class create ::Unit1DecalGameResources {
    superclass ::BasicGameResources
}
}

oo::define ::Unit1DecalGameResources {
    method initDefaults_Unit1DecalGameResources {} {
    }
    method initFields_Unit1DecalGameResources {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_Unit1DecalGameResources
        next
        my initFields_Unit1DecalGameResources
        set ROOT "/unit_decal"
        set SMALL "_20_by_20.png"
        set MEDIUM $SMALL
        set SIZE_FOUR $SMALL
        set SIZE_FIVE $SMALL
        set SIZE_SIX $SMALL
        set SIZE [jarrayfrom [list $SMALL $MEDIUM $SIZE_FOUR $SIZE_FIVE $SIZE_SIX] {ClassOrInterfaceType}]
        my [jsupermethod [self class] init] $ROOT $SIZE
    }
    
    method append {args} {
        if {[llength $args] == 2} {
            lassign $args ROOT sizeString
        my [jsupermethod [self class] append] $ROOT $sizeString
            return
        }
        return [next {*}$args]
    }
    

    method getString {} {
        if {[::AndroidUtil::isAndroid]} {
            return [[::GameGraphicsResourceUtil::getInstance] getStringForFeature [[::GraphicsFeatureFactory::getInstance] jget SPRITE_QUARTER_ROTATION_GRAPHICS]]
        } else {
            return [my [jsupermethod [self class] getString]]
        }
    }
}
jregisterclass {org.allbinary.game.layer.unit.Unit1DecalGameResources} ::Unit1DecalGameResources

namespace eval ::Unit1DecalGameResources {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [[::NullUtil::getInstance] jget NULL_OBJECT]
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
        if {[expr {[::Unit1DecalGameResources::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::Unit1DecalGameResources::staticSet_instance [::Unit1DecalGameResources new]
        }
        return [::Unit1DecalGameResources::staticGet_instance]
    }
}



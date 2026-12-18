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
# package org.allbinary.game.ag.layer.weapon.mine
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicGameResources}

if {[info object isa class ::MineWeaponResources]} {
    oo::define ::MineWeaponResources superclass ::BasicGameResources
} else {
oo::class create ::MineWeaponResources {
    superclass ::BasicGameResources
}
}

oo::define ::MineWeaponResources {
    method initDefaults_MineWeaponResources {} {
        my variable DROP_TEXT_RESOURCE DROP_RESOURCE DROP_ICON_RESOURCE
        set DROP_TEXT_RESOURCE {}
        set DROP_RESOURCE {}
        set DROP_ICON_RESOURCE {}
    }
    method initFields_MineWeaponResources {} {
        my jset DROP_TEXT_RESOURCE "/mine_drop_text_20_by_20.png"
        my jset DROP_RESOURCE "/mine_drop_20_by_20.png"
        my jset DROP_ICON_RESOURCE "/mine_drop_icon_20_by_20.png"
        return
    }
    
    
    constructor {} {
        my initDefaults_MineWeaponResources
        next
        my initFields_MineWeaponResources
        set ROOT "/mine"
        set SMALL "_20_by_20.png"
        set MEDIUM $SMALL
        set SIZE_FOUR $SMALL
        set SIZE_FIVE $SMALL
        set SIZE_SIX $SMALL
        set SIZE [jarrayfrom [list $SMALL $MEDIUM $SIZE_FOUR $SIZE_FIVE $SIZE_SIX] {ClassOrInterfaceType}]
        my [jsupermethod [self class] init] $ROOT $SIZE
    }
}
jregisterclass {org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources} ::MineWeaponResources

namespace eval ::MineWeaponResources {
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
        if {[expr {[::MineWeaponResources::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::MineWeaponResources::staticSet_instance [::MineWeaponResources new]
        }
        return [::MineWeaponResources::staticGet_instance]
    }
}



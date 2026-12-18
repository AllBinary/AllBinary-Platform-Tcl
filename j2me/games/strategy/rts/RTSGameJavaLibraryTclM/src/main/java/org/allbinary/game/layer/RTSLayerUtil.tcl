# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

if {[info object isa class ::RTSLayerUtil]} {
    oo::define ::RTSLayerUtil superclass ::JObject
} else {
oo::class create ::RTSLayerUtil {
    superclass ::JObject
}
}

oo::define ::RTSLayerUtil {
    method initDefaults_RTSLayerUtil {} {
        my variable logUtil groupCommonFactory MAX_RELOAD_TIME
        set logUtil {}
        set groupCommonFactory {}
        set MAX_RELOAD_TIME 0
    }
    method initFields_RTSLayerUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset groupCommonFactory [::GroupCommonFactory::getInstance]
        my jset MAX_RELOAD_TIME [jdiv [::Integer::staticGet_MAX_VALUE] 100000]
        return
    }

    constructor {} {
        my initDefaults_RTSLayerUtil
        next
        my initFields_RTSLayerUtil
    }
    
    

    method createWeaponProperties {weaponProperties currentLevel lastLevel} {
        set reloadTime [$weaponProperties getReloadTime]
        if {[expr {$lastLevel > $currentLevel}]} {
            set reloadTime [jlong [expr {$reloadTime + 50}]]
        } elseif {[expr {$lastLevel < $currentLevel}]} {
            set reloadTime [jlong [expr {$reloadTime - 50}]]
        }
        set newWeaponProperties [::WeaponProperties new $reloadTime [$weaponProperties getTargetingTime] [[$weaponProperties getSpeed] getUnscaled] [jint [expr {[jdiv [$weaponProperties getDamage] $lastLevel] * $currentLevel}]] [$weaponProperties getDissipation]]
        return $newWeaponProperties
    }
    

    method downgrade {rtsLayer} {
        $rtsLayer setLevel [jint [expr {[$rtsLayer getLevel] - 1}]]
        set partInterfaceArray [$rtsLayer getPartInterfaceArray]
        set size [$partInterfaceArray length]
        set partInterface {}
        for {set index $size} {[expr {[jpreincr index -1] >= 0}]} {} {
            set partInterface [$partInterfaceArray get $index]
            $partInterface setWeaponProperties [my createWeaponProperties [$partInterface getWeaponProperties] [$rtsLayer getLevel] [jint [expr {[$rtsLayer getLevel] + 1}]]]
        }
        $rtsLayer select
    }
    

    method upgrade {rtsLayer} {
        $rtsLayer setLevel [jint [expr {[$rtsLayer getLevel] + 1}]]
        set partInterfaceArray [$rtsLayer getPartInterfaceArray]
        set size [$partInterfaceArray length]
        set partInterface {}
        for {set index $size} {[expr {[jpreincr index -1] >= 0}]} {} {
            set partInterface [$partInterfaceArray get $index]
            $partInterface setWeaponProperties [my createWeaponProperties [$partInterface getWeaponProperties] [$rtsLayer getLevel] [jint [expr {[$rtsLayer getLevel] - 1}]]]
        }
        $rtsLayer select
    }
    

    method getCostExponential {cost} {
        return [jdiv [jlong [expr {[jlong [expr {$cost * $cost}]] * $cost}]] [jlong [expr {$cost * 1000}]]]
    }
    

    method getWeaponPropertiesCost {weaponProperties} {
        set cost [jlong [expr {[jint [expr {[$weaponProperties getDamage] + [$weaponProperties getRange]}]] + [expr {[jdiv [my jget MAX_RELOAD_TIME] [$weaponProperties getReloadTime]] >> 1}]}]]
        set cost [my getCostExponential $cost]
        return [jint $cost]
    }
    

    method getCost {rtsLayer} {
        set total 0
        set partInterfaceArray [$rtsLayer getPartInterfaceArray]
        set size [$partInterfaceArray length]
        set partInterface {}
        set weaponProperties {}
        for {set index [jint [expr {$size - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set partInterface [$partInterfaceArray get $index]
            set weaponProperties [$partInterface getWeaponProperties]
            set total [jint [expr {$total + [my getWeaponPropertiesCost $weaponProperties]}]]
        }
        return $total
    }
    

    method getDowngradeCost {rtsLayer} {
        set partInterfaceArray [$rtsLayer getPartInterfaceArray]
        set size [$partInterfaceArray length]
        set downgradeCost 0
        set partInterface {}
        set weaponProperties {}
        set downgradeWeaponCost 0
        set currentWeaponCost 0
        for {set index [jint [expr {$size - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set partInterface [$partInterfaceArray get $index]
            set weaponProperties [$partInterface getWeaponProperties]
            set downgradeWeaponCost [my getWeaponPropertiesCost [my createWeaponProperties $weaponProperties [jint [expr {[$rtsLayer getLevel] - 1}]] [$rtsLayer getLevel]]]
            set currentWeaponCost [my getWeaponPropertiesCost $weaponProperties]
            set downgradeCost [jint [expr {$downgradeCost + [jint [expr {$currentWeaponCost - $downgradeWeaponCost}]]}]]
        }
        set downgradeCost [jdiv [jint [expr {$downgradeCost * 9}]] 10]
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "Total Cost: "] appendint $downgradeCost]] [self] "getDowngradeCost"
        return $downgradeCost
    }
    

    method getUpgradeCost {rtsLayer} {
        set upgradeCost 0
        set partInterfaceArray [$rtsLayer getPartInterfaceArray]
        set size [$partInterfaceArray length]
        set partInterface {}
        set weaponProperties {}
        set upgradedWeaponCost 0
        set currentWeaponCost 0
        for {set index [jint [expr {$size - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set partInterface [$partInterfaceArray get $index]
            set weaponProperties [$partInterface getWeaponProperties]
            set upgradedWeaponCost [my getWeaponPropertiesCost [my createWeaponProperties $weaponProperties [jint [expr {[$rtsLayer getLevel] + 1}]] [$rtsLayer getLevel]]]
            set currentWeaponCost [my getWeaponPropertiesCost $weaponProperties]
            set upgradeCost [jint [expr {$upgradeCost + [jint [expr {$upgradedWeaponCost - $currentWeaponCost}]]}]]
        }
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "Total Cost: "] appendint $upgradeCost]] [self] "getUpgradeCost"
        return $upgradeCost
    }
    

    method destroyAndClear {list} {
        set rtsLayer {}
        for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set rtsLayer [$list get $index]
            $rtsLayer setDestroyed true
        }
        $list clear
    }
    

    method createFakeRTSLayerHashtable {baseRaceTrackGeographicMap} {
        set hashtable [[::StdUtil::getInstance] createHashtable]
        set layerManager [::FakeLayerManager new [::GameInfo::staticGet_NONE]]
        $layerManager setGeographicMapInterface [jarrayfrom [list $baseRaceTrackGeographicMap] {ClassOrInterfaceType}]
        $hashtable put [::AllBinaryGameLayerManager::staticGet_ID] $layerManager
        $hashtable put [[::DirectionFactory::getInstance] jget NAME] [[::DirectionFactory::getInstance] jget LEFT]
        $hashtable put [[my jget groupCommonFactory] jget ID] [[::BasicGroupFactory::getInstance] jget NONE_ARRAY]
        return $hashtable
    }
}
jregisterclass {org.allbinary.game.layer.RTSLayerUtil} ::RTSLayerUtil

namespace eval ::RTSLayerUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::RTSLayerUtil new]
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
        return [::RTSLayerUtil::staticGet_instance]
    }
}



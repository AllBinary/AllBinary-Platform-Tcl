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

if {[info object isa class ::LocalPlayerInputIdFactory]} {
    oo::define ::LocalPlayerInputIdFactory superclass ::JObject
} else {
oo::class create ::LocalPlayerInputIdFactory {
    superclass ::JObject
}
}

oo::define ::LocalPlayerInputIdFactory {
    method initDefaults_LocalPlayerInputIdFactory {} {
        my variable logUtil MAX_NUMBER_OF_PLAYERS MAX_FAST_DEVICEID deviceIdToplayerId playerIdToDeviceId playersInPlay totalDevicesMapped
        set logUtil {}
        set MAX_NUMBER_OF_PLAYERS 0
        set MAX_FAST_DEVICEID 0
        set deviceIdToplayerId {}
        set playerIdToDeviceId {}
        set playersInPlay {}
        set totalDevicesMapped 0
    }
    method initFields_LocalPlayerInputIdFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset MAX_NUMBER_OF_PLAYERS 6
        my jset MAX_FAST_DEVICEID 65
        my jset deviceIdToplayerId [jarray [my jget MAX_FAST_DEVICEID] 0 {INT}]
        my jset playerIdToDeviceId [jarray [my jget MAX_NUMBER_OF_PLAYERS] 0 {INT}]
        my jset playersInPlay [jarray [my jget MAX_NUMBER_OF_PLAYERS] false {BOOLEAN}]
        my jset totalDevicesMapped 0
        return
    }
    
    constructor {} {
        my initDefaults_LocalPlayerInputIdFactory
        next
        my initFields_LocalPlayerInputIdFactory
        for {set index [jint [expr {[[my jget deviceIdToplayerId] length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [my jget deviceIdToplayerId] set $index [expr {-1}]
        }
    }
    
    

    method getDeviceId {playerInputId} {
        return [[my jget playerIdToDeviceId] get $playerInputId]
    }
    

    method getPlayerForDevice {deviceId} {
        my variable logUtil MAX_FAST_DEVICEID deviceIdToplayerId playerIdToDeviceId totalDevicesMapped
        set index 0
        if {[expr {$deviceId < $MAX_FAST_DEVICEID}]} {
            set playerInputId [$deviceIdToplayerId get $deviceId]
            if {[expr {$playerInputId != [expr {-1}]}]} {
                return $playerInputId
            }
        } else {
            for {set index [jint [expr {$totalDevicesMapped - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
                if {[expr {[$playerIdToDeviceId get $index] == $deviceId}]} {
                    return $index
                }
            }
        }
        set index $totalDevicesMapped
        if {[expr {$deviceId < $MAX_FAST_DEVICEID}]} {
            $deviceIdToplayerId set $deviceId $index
        } else {
            $logUtil putF [jstr [[[[::StringMaker new] append "Added DeviceId: "] appendint $deviceId] append " beyond fast Id list"]] [self] "getPlayerForDevice"
        }
        $playerIdToDeviceId set $index $deviceId
        [::AnalogLocationInputFactory::getInstance] addPlayer $totalDevicesMapped
        my jpostinc totalDevicesMapped 1
        $logUtil putF [jstr [[[[[[[::StringMaker new] append "Added DeviceId: "] appendint $deviceId] append " at: "] appendint $index] append " Total: "] appendint $totalDevicesMapped]] [self] "getPlayerForDevice"
        return $index
    }
    

    method getTotalDevicesInPlay {} {
        set total 0
        for {set index [jint [expr {[my jget totalDevicesMapped] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            if {[expr {[[my jget playersInPlay] get $index] == true}]} {
                jpostincr total 1
            }
        }
        return $total
    }
    

    method isPlayerInPlay {playerInputId} {
        return [[my jget playersInPlay] get $playerInputId]
    }
    

    method setPlayerInPlay {playerInputId} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "Setting PlayerInPlay with playerInputId: "] appendint $playerInputId]] [self] "setPlayerInPlay"
        [my jget playersInPlay] set $playerInputId true
    }
    

    method setPlayerOutOfPlay {playerInputId} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append "Setting PlayerOutOfPlay with playerInputId: "] appendint $playerInputId]] [self] "setPlayerOutOfPlay"
        [my jget playersInPlay] set $playerInputId false
    }
    

    method getPlayersInPlay {} {
        return [my jget playersInPlay]
    }
}
jregisterclass {org.allbinary.game.input.LocalPlayerInputIdFactory} ::LocalPlayerInputIdFactory

namespace eval ::LocalPlayerInputIdFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LocalPlayerInputIdFactory new]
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
        return [::LocalPlayerInputIdFactory::staticGet_instance]
    }
}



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
# package org.allbinary.media.audio

#AndroidMediaMIDPLibrary
if {[info object isa class ::AllBinaryMediaManager]} {
    oo::define ::AllBinaryMediaManager superclass ::JObject
} else {
oo::class create ::AllBinaryMediaManager {
    superclass ::JObject
}
}

oo::define ::AllBinaryMediaManager {
    method initDefaults_AllBinaryMediaManager {} {
    }
    method initFields_AllBinaryMediaManager {} {
        return
    }
    
    constructor {} {
        next
    }
    
    
    
    
    
    
    
    
    
}
jregisterclass {org.allbinary.media.audio.AllBinaryMediaManager} ::AllBinaryMediaManager

namespace eval ::AllBinaryMediaManager {
    variable THISValue {}
    variable THISSet 0
    proc staticGet_THIS {} {
        variable THISValue
        variable THISSet
        if {!$THISSet} {
            set THISSet 1
            set THISValue "AllBinaryMediaManagerAndroid"
        }
        return $THISValue
    }
    proc staticSet_THIS {value} {
        variable THISValue
        variable THISSet
        set THISSet 1
        set THISValue $value
    }
    variable mostUsedTotalValue {}
    variable mostUsedTotalSet 0
    proc staticGet_mostUsedTotal {} {
        variable mostUsedTotalValue
        variable mostUsedTotalSet
        if {!$mostUsedTotalSet} {
            set mostUsedTotalSet 1
            set mostUsedTotalValue 0
        }
        return $mostUsedTotalValue
    }
    proc staticSet_mostUsedTotal {value} {
        variable mostUsedTotalValue
        variable mostUsedTotalSet
        set mostUsedTotalSet 1
        set mostUsedTotalValue $value
    }
    proc isMuted {} {
        return false
    }
    proc setMuted {aMuted} {
    }
    proc update {} {
        return true
    }
    proc init {soundsFactoryInterface} {
        set logUtil [::LogUtil::getInstance]
        set commonString [::CommonStrings::getInstance]
        $logUtil putF [$commonString jget START] [::AllBinaryMediaManager::staticGet_THIS] [$commonString jget INIT]
        ::AllBinaryMediaManager::shutdown $soundsFactoryInterface
        [::ProgressCanvasFactory::getInstance] addNormalPortion 50 "Media Manager"
        [::TsUtil::getInstance] gc
        [::Sounds new $soundsFactoryInterface] init
        $logUtil putF [$commonString jget END] [::AllBinaryMediaManager::staticGet_THIS] [$commonString jget INIT]
    }
    proc shutdown {soundsFactoryInterface} {
        set logUtil [::LogUtil::getInstance]
        set commonString [::CommonStrings::getInstance]
        $logUtil putF [$commonString jget START] [::AllBinaryMediaManager::staticGet_THIS] "shutdown"
        if {[$soundsFactoryInterface isInitialized]} {
            [::Sounds new $soundsFactoryInterface] stopAll
            set soundInterfaceArray [$soundsFactoryInterface getSoundInterfaceArray]
            set player {}
            set player2 {}
            set androidMediaPlayerWrapper {}
            for {set i 0} {[expr {$i < [$soundInterfaceArray length]}]} {jpostincr i 1} {
                if {[expr {[$soundInterfaceArray get $i] ne {}}]} {
                    set player [[$soundInterfaceArray get $i] getPlayerP]
                    if {[expr {$player ne {}}]} {
                        set player2 [$player getPlayerP]
                        if {[jinstanceof $player2 ::AndroidMediaPlayerWrapper]} {
                            set androidMediaPlayerWrapper $player2
                            [::MediaPlayerUtil::getInstance] waitForMediaPlayer [$androidMediaPlayerWrapper getMediaPlayer]
                        } else {
                            ::error [jexception Exception [string cat "Unknown Property Player: " [jclassname $player]]]
                        }
                    }
                }
            }
            [::Sounds new $soundsFactoryInterface] closeAll
            [::TsUtil::getInstance] gc
            $soundsFactoryInterface setInitialized false
            ::AllBinaryMediaManager::staticSet_mostUsedTotal 0
        }
        $logUtil putF [$commonString jget START] [::AllBinaryMediaManager::staticGet_THIS] "shutdown"
    }
    proc createPlayer {resource} {
        jstaticinc ::AllBinaryMediaManager mostUsedTotal 1 true
        set logUtil [::LogUtil::getInstance]
        if {[[::Features::getInstance] isFeature [[::GameFeatureFactory::getInstance] jget SOUND]]} {
            try {
                return [::AndroidMediaPlayerWrapper new $resource]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                $logUtil put [string cat [string cat "Could not create AndroidMediaPlayerWrapper using NoPlayer at " [[::CommonLabels::getInstance] jget TOTAL_LABEL]] [jstr [::AllBinaryMediaManager::staticGet_mostUsedTotal]]] [::AllBinaryMediaManager::staticGet_THIS] "createPlayer" $e
                return [::NoPlayer::staticGet_NO_PLAYER]
            }
        } else {
            return [::NoPlayer::staticGet_NO_PLAYER]
        }
    }
    proc createPlayerFromInputStream {stream type} {
        ::error [::MediaException new "No Input Stream Player"]
    }
    proc playTone {frequency time volume} {
        ::error [::MediaException new "No Tone Player"]
    }
    proc isInitialized {} {
        return true
    }
}



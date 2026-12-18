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

if {[info object isa class ::Sounds]} {
    oo::define ::Sounds superclass ::JObject
} else {
oo::class create ::Sounds {
    superclass ::JObject
}
}

oo::define ::Sounds {
    method initDefaults_Sounds {} {
        my variable logUtil commonStrings soundStrings soundsFactoryInterface
        set logUtil {}
        set commonStrings {}
        set soundStrings {}
        set soundsFactoryInterface {}
    }
    method initFields_Sounds {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset soundStrings [::SoundStrings::getInstance]
        
        return
    }
    
    constructor {soundsFactoryInterface} {
        my initDefaults_Sounds
        next
        my initFields_Sounds
        my jset soundsFactoryInterface $soundsFactoryInterface
    }
    

    method init {} {
        my variable logUtil commonStrings soundStrings soundsFactoryInterface
        $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget INIT]
        set commonLabels [::CommonLabels::getInstance]
        set progressCanvas [::ProgressCanvasFactory::getInstance]
        $soundsFactoryInterface init
        set soundInterfaceArray [$soundsFactoryInterface getSoundInterfaceArray]
        set smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
        set indexInteger {}
        set indexString {}
        set stringBuffer [::StringMaker new]
        for {set i 0} {[expr {$i < [$soundInterfaceArray length]}]} {jpostincr i 1} {
            set soundInterfaceCanBeNull [$soundInterfaceArray get $i]
            if {[expr {$soundInterfaceCanBeNull ne {}}]} {
                set indexInteger [$smallIntegerSingletonFactory getAt $i]
                set indexString [jstr $indexInteger]
                $stringBuffer delete 0 [$stringBuffer length]
                $stringBuffer append [$commonLabels jget INDEX_LABEL]
                $stringBuffer append $indexString
                $stringBuffer append [$soundStrings jget SOUND]
                $stringBuffer append [jclassname $soundInterfaceCanBeNull]
                $logUtil putF [jstr $stringBuffer] [self] [$commonStrings jget INIT]
                $soundInterfaceCanBeNull init
                $progressCanvas addNormalPortion 100 [jstr [[[::StringMaker new] append [$soundStrings jget INIT_SOUND]] append $indexString]]
            }
        }
        $soundsFactoryInterface setInitialized true
        $logUtil putF [$commonStrings jget END] [self] [$commonStrings jget INIT]
    }
    

    method stopAll {} {
        my variable soundStrings
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [$soundStrings jget STOP_ALL]
        set soundInterfaceArray [[my jget soundsFactoryInterface] getSoundInterfaceArray]
        set progressCanvas [::ProgressCanvasFactory::getInstance]
        set player {}
        for {set index 0} {[expr {$index < [$soundInterfaceArray length]}]} {jpostincr index 1} {
            if {[expr {[$soundInterfaceArray get $index] ne {}}]} {
                set player [[$soundInterfaceArray get $index] getPlayerP]
                if {[expr {$player ne {}}]} {
                    $player stop
                    $progressCanvas addPortion 100 [$soundStrings jget STOPPING_SOUND] $index
                }
            }
        }
    }
    

    method closeAll {} {
        my variable soundStrings
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [$soundStrings jget CLOSE_ALL]
        set soundInterfaceArray [[my jget soundsFactoryInterface] getSoundInterfaceArray]
        set progressCanvas [::ProgressCanvasFactory::getInstance]
        set player {}
        for {set index 0} {[expr {$index < [$soundInterfaceArray length]}]} {jpostincr index 1} {
            if {[expr {[$soundInterfaceArray get $index] ne {}}]} {
                set player [[$soundInterfaceArray get $index] getPlayerP]
                if {[expr {$player ne {}}]} {
                    $player close
                    $progressCanvas addPortion 100 [$soundStrings jget CLOSING_SOUND] $index
                }
            }
        }
    }
}
jregisterclass {org.allbinary.media.audio.Sounds} ::Sounds

namespace eval ::Sounds {
}



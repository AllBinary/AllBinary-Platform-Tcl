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

#J2SEMediaMIDPMinimalJavaLibrary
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
            set THISValue "AllBinaryMediaManagerPC"
        }
        return $THISValue
    }
    proc staticSet_THIS {value} {
        variable THISValue
        variable THISSet
        set THISSet 1
        set THISValue $value
    }
    variable CREATE_PLAYERValue {}
    variable CREATE_PLAYERSet 0
    proc staticGet_CREATE_PLAYER {} {
        variable CREATE_PLAYERValue
        variable CREATE_PLAYERSet
        if {!$CREATE_PLAYERSet} {
            set CREATE_PLAYERSet 1
            set CREATE_PLAYERValue "createPlayer"
        }
        return $CREATE_PLAYERValue
    }
    proc staticSet_CREATE_PLAYER {value} {
        variable CREATE_PLAYERValue
        variable CREATE_PLAYERSet
        set CREATE_PLAYERSet 1
        set CREATE_PLAYERValue $value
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
        [::ProgressCanvasFactory::getInstance] addNormalPortion 50 "Media Manager"
        [::Sounds new $soundsFactoryInterface] init
    }
    proc shutdown {soundsFactoryInterface} {
        [::Sounds new $soundsFactoryInterface] stopAll
        [::Sounds new $soundsFactoryInterface] closeAll
        [::TsUtil::getInstance] gc
    }
    proc createPlayer {resource} {
        if {[expr {[expr {[expr {$resource ne {}}] && [expr {[::Manager::staticGet_TONE_DEVICE_LOCATOR] ne {}}]}] && [jstartswith $resource [::Manager::staticGet_TONE_DEVICE_LOCATOR]]}]} {
            return [::AllBinaryMediaManager::createPlayerFromInputStream [::ByteArrayInputStream new [[::NullUtil::getInstance] jget NULL_BYTE_ARRAY]] [[[::AudioContentTypeDataFactory::getInstance] jget MIME_AUDIO_TONE] getName]]
        } elseif {[[::Features::getInstance] isFeature [[::GameFeatureFactory::getInstance] jget SOUND]]} {
            try {
                set inputStream [[::ResourceUtil::getInstance] getResourceAsStream $resource]
                set bufferedInputStream [::BufferedInputStream new $inputStream]
                return [::PCClipWavPlayer new $bufferedInputStream]
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                set logUtil [::LogUtil::getInstance]
                set commonString [::CommonStrings::getInstance]
                $logUtil put [$commonString jget EXCEPTION] [::AllBinaryMediaManager::staticGet_THIS] [::AllBinaryMediaManager::staticGet_CREATE_PLAYER] $e
                return [::NoPlayer::staticGet_NO_PLAYER]
            }
        } else {
            return [::NoPlayer::staticGet_NO_PLAYER]
        }
    }
    proc createPlayerFromInputStream {stream type} {
        ::error [::MediaException new "No Impl"]
    }
    proc playTone {frequency time volume} {
        ::error [::MediaException new "No Impl"]
    }
    proc isInitialized {} {
        return true
    }
}



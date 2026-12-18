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
# package org.allbinary.game.midlet

if {[info object isa class ::CreateGameRunnable]} {
    oo::define ::CreateGameRunnable superclass ::JObject
} else {
oo::class create ::CreateGameRunnable {
    superclass ::JObject
}
}

oo::define ::CreateGameRunnable {
    method initDefaults_CreateGameRunnable {} {
        my variable logUtil commonStrings demoGameMidlet hashtable startGameMidletEvent
        set logUtil {}
        set commonStrings {}
        set demoGameMidlet {}
        set hashtable {}
        set startGameMidletEvent {}
    }
    method initFields_CreateGameRunnable {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        
        return
    }
    
    constructor {demoGameMidlet hashtable} {
        my initDefaults_CreateGameRunnable
        next
        my initFields_CreateGameRunnable
        my jset demoGameMidlet $demoGameMidlet
        my jset hashtable $hashtable
        my jset startGameMidletEvent [::DemoGameMidletEvent new [self] [[::DemoGameMidletStateFactory::getInstance] jget START_GAME]]
    }
    

    method run {} {
        my variable logUtil commonStrings demoGameMidlet
        try {
            $logUtil putF [$commonStrings jget START_RUNNABLE] [self] [$commonStrings jget RUN]
            set progressCanvas [::ProgressCanvasFactory::getInstance]
            $demoGameMidlet commandAction [[::MyCommandsFactory::getInstance] jget SET_DISPLAYABLE] $progressCanvas
            $demoGameMidlet stopGameCanvasRunnableInterface
            $demoGameMidlet setGameCanvasRunnableInterface [$demoGameMidlet createGameCanvasRunnableInterface]
            [$demoGameMidlet getGameCanvasRunnableInterface] setLoadStateHashtable [my jget hashtable]
            $demoGameMidlet startGameCanvasRunnableInterface
            [::DemoGameMidletEventHandler::getInstance] fireEvent [my jget startGameMidletEvent]
            $logUtil putF [$commonStrings jget END_RUNNABLE] [self] [$commonStrings jget RUN]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget RUN] $e
        }
    }
}
jregisterclass {org.allbinary.game.midlet.CreateGameRunnable} ::CreateGameRunnable {::Runnable}

namespace eval ::CreateGameRunnable {
}



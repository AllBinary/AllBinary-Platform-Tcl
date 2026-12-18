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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RunnableCanvas}

if {[info object isa class ::StartCanvas]} {
    oo::define ::StartCanvas superclass ::RunnableCanvas
} else {
oo::class create ::StartCanvas {
    superclass ::RunnableCanvas
}
}

oo::define ::StartCanvas {
    method initDefaults_StartCanvas {} {
        my variable basicColorFactory features openGLFeatureFactory myCommandsFactory gameAdStateFactory gameStateFactory gameInputStrings formUtil basicGameDemoPaintable specialAnimationInterface paintedSpecialAnimationInterface fullScreenUtil highScoresHelper realHighScoresPaintable highScoresPaintable state timeDelayHelper highScoresFactoryInterface menuInputProcessor menuForm gameInitializationInterfaceFactoryInterface initialized defaultPaintableInterface paintableInterface overlayPaintable tempWait inputToGameKeyMapping gameRunnable progressPaintable isSingleKeyRepeatableProcessing NONE gameKeyEventFactory SET_STATE baseGameStatistics
        set basicColorFactory {}
        set features {}
        set openGLFeatureFactory {}
        set myCommandsFactory {}
        set gameAdStateFactory {}
        set gameStateFactory {}
        set gameInputStrings {}
        set formUtil {}
        set basicGameDemoPaintable {}
        set specialAnimationInterface {}
        set paintedSpecialAnimationInterface {}
        set fullScreenUtil {}
        set highScoresHelper {}
        set realHighScoresPaintable {}
        set highScoresPaintable {}
        set state 0
        set timeDelayHelper {}
        set highScoresFactoryInterface {}
        set menuInputProcessor {}
        set menuForm {}
        set gameInitializationInterfaceFactoryInterface {}
        set initialized false
        set defaultPaintableInterface {}
        set paintableInterface {}
        set overlayPaintable {}
        set tempWait 0
        set inputToGameKeyMapping {}
        set gameRunnable {}
        set progressPaintable {}
        set isSingleKeyRepeatableProcessing false
        set NONE {}
        set gameKeyEventFactory {}
        set SET_STATE {}
        set baseGameStatistics {}
    }
    method initFields_StartCanvas {} {
        my jset basicColorFactory [::BasicColorFactory::getInstance]
        my jset features [::Features::getInstance]
        my jset openGLFeatureFactory [::OpenGLFeatureFactory::getInstance]
        my jset myCommandsFactory [::MyCommandsFactory::getInstance]
        my jset gameAdStateFactory [::GameAdStateFactory::getInstance]
        my jset gameStateFactory [::GameStateFactory::getInstance]
        my jset gameInputStrings [::GameInputStrings::getInstance]
        my jset formUtil [::FormUtil::getInstance]
        my jset basicGameDemoPaintable [::StatePaintableFactory::getInstance]
        my jset specialAnimationInterface [::SpecialAnimation::getInstance]
        my jset paintedSpecialAnimationInterface [::SpecialAnimation::getInstance]
        my jset fullScreenUtil [::FullScreenUtil::getInstance]
        my jset highScoresHelper [::HighScoresHelper new]
        my jset realHighScoresPaintable [::HighScoresPaintable new]
        my jset highScoresPaintable [::NullPaintable::getInstance]
        my jset state 0
        my jset timeDelayHelper [::TimeDelayHelper new 6000]
        
        my jset menuInputProcessor [::NoMenuInputProcessor::getInstance]
        my jset menuForm [::ScrollSelectionForm::getNullScrollSelectionForm]
        
        
        my jset defaultPaintableInterface [::NullPaintable::getInstance]
        my jset paintableInterface [::NullPaintable::getInstance]
        
        my jset tempWait [[::NullWaitGameRunnable::getInstance] jget WAIT]
        my jset inputToGameKeyMapping [[[::PlatformInputMappingFactory::getInstance] getPersistentInputMappingInstance] getInputMapping]
        my jset gameRunnable [::NullWaitGameRunnable::getInstance]
        my jset progressPaintable [::ProgressCanvasFactory::getLazyInstance]
        my jset isSingleKeyRepeatableProcessing [[my jget features] isFeature [[::InputFeatureFactory::getInstance] jget SINGLE_KEY_REPEAT_PRESS]]
        my jset NONE [[::GameKeyFactory::getInstance] jget NONE]
        my jset gameKeyEventFactory [::GameKeyEventFactory::getInstance]
        my jset SET_STATE "setState"
        my jset baseGameStatistics [::GameStatisticsFactory::getInstance]
        return
    }
    
    constructor {abeClientInformation commandListener highScoresFactoryInterface paintable overlayPaintable gameInitializationInterfaceFactoryInterface isContinue} {
        my initDefaults_StartCanvas
        next $commandListener [[::CurrentDisplayableFactory::getInstance] jget DEFAULT_CHILD_NAME_LIST] true
        my initFields_StartCanvas
        my setWait [[::NullWaitGameRunnable::getInstance] jget WAIT]
        my jset gameInitializationInterfaceFactoryInterface $gameInitializationInterfaceFactoryInterface
        [::GameInitializationUtil::getInstance] initDemo $abeClientInformation [self] $gameInitializationInterfaceFactoryInterface
        [::ResizableListenerHandler::getInstance] fireEvent false
        my jset overlayPaintable $overlayPaintable
        my jset highScoresFactoryInterface $highScoresFactoryInterface
        my setDefaultPaintableInterface $paintable
        my setPaintableInterface [my getDefaultPaintableInterface]
        if {$isContinue} {
            my addCommand [[::GameCommandsFactory::getInstance] jget CONTINUE_COMMAND]
        }
        if {[[::ChangedGameFeatureListener::getInstance] isChangedFeature [[::GameFeatureFactory::getInstance] jget SOUND]]} {
            my mediaInit
        }
        [::DisplayChangeEventHandler::getInstance] addListenerInterface [self]
    }
    

    method onEvent {eventObject} {
        ::ForcedLogUtil::log [[::EventStrings::getInstance] jget PERFORMANCE_MESSAGE] [self]
    }
    

    method onDisplayChangeEvent {displayChangeEvent} {
        try {
            set scrollSelectionForm [my getMenuForm]
            if {[expr {$scrollSelectionForm ne {}}]} {
                set formType [[::FormTypeFactory::getInstance] getFormType]
                set rectangle [[my jget formUtil] createFormRectangle]
                $scrollSelectionForm init $rectangle $formType
            }
            [my jget overlayPaintable] init
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget canvasStrings] jget ON_DISPLAY_CHANGE_EVENT] $e
        }
    }
    

    method getCustomCommands {} {
        set gameCommandsFactory [::GameCommandsFactory::getInstance]
        if {[::J2MEUtil::isHTML]} {
            set commandArray [jarrayfrom [list [$gameCommandsFactory jget START_COMMAND] [[::HighScoreCommands::getInstance] jget DISPLAY] [::GameInputMappingCanvas::staticGet_DISPLAY] [$gameCommandsFactory jget DISPLAY_ABOUT]] {ClassOrInterfaceType}]
            return $commandArray
        } else {
            set commandList [::BasicArrayListD new]
            $commandList add [$gameCommandsFactory jget START_COMMAND]
            set inApplicationPurchaseFactory [::InApplicationPurchaseFactory::getInstance]
            if {[$inApplicationPurchaseFactory isEnabled]} {
                set list [[::LockableFeatureFactory::getInstance] getList]
                if {[expr {[expr {[$list size] > 0}] && [expr {![$inApplicationPurchaseFactory isPurchased [$list get 0]]}]}]} {
                    $commandList add [$gameCommandsFactory jget BUY_COMMAND]
                }
            }
            $commandList add [[::HighScoreCommands::getInstance] jget DISPLAY]
            try {
                set isOverScan [[[::OperatingSystemFactory::getInstance] getOperatingSystemInstance] isOverScan]
                if {[::SWTUtil::staticGet_isSWT]} {
                    $commandList add [::GameInputMappingCanvas::staticGet_DISPLAY]
                } elseif {[expr {!$isOverScan}]} {
                    $commandList add [$gameCommandsFactory jget DISPLAY_OPTIONS]
                    $commandList add [$gameCommandsFactory jget DISPLAY_LOAD_FORM]
                    $commandList add [::GameInputMappingCanvas::staticGet_DISPLAY]
                }
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            }
            $commandList add [$gameCommandsFactory jget DISPLAY_ABOUT]
            set commandArray [$commandList toArray]
            return $commandArray
        }
    }
    

    method initCommands {cmdListener} {
        my removeAllCommands
        set commandArray [my getCustomCommands]
        set size [$commandArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            my addCommand [$commandArray get $index]
        }
        ::CustomGameMenuUtil::add [self]
        my setCommandListener $cmdListener
    }
    

    method initPostPaint {} {
    }
    

    method mediaInit {} {
        ::AllBinaryMediaManager::init [::EarlySoundsFactory::getInstance]
    }
    

    method itemStateChanged {item} {
        ::ForcedLogUtil::log [[my jget commonStrings] jget NOT_IMPLEMENTED] [self]
    }
    

    method initMenu {} {
        my close
        my open
    }
    

    method open {} {
        [::BasicMotionGesturesHandler::getInstance] addListenerInterface [my getMenuInputProcessor]
        [::GameKeyEventHandler::getInstance] addListener [my getMenuInputProcessor]
    }
    

    method close {} {
        [::BasicMotionGesturesHandler::getInstance] removeListener [my getMenuInputProcessor]
        [::GameKeyEventHandler::getInstance] removeListener [my getMenuInputProcessor]
    }
    

    method getSourceId {} {
        return [::StartCanvas::staticGet_id]
    }
    

    method keyPressed {keyCode} {
        my keyPressedByDevice $keyCode 0
    }
    

    method keyReleased {keyCode} {
        my keyReleasedByDevice $keyCode 0
    }
    

    method keyRepeated {keyCode} {
        my keyRepeatedByDevice $keyCode 0
    }
    

    method keyPressedByDevice {keyCode deviceId} {
        my addGameKeyEvent $keyCode false
    }
    

    method keyReleasedByDevice {keyCode deviceId} {
        my removeGameKeyEvent $keyCode false
    }
    

    method keyRepeatedByDevice {keyCode deviceId} {
        if {[my jget isSingleKeyRepeatableProcessing]} {
            my addGameKeyEvent $keyCode true
        }
    }
    
    method addGameKeyEvent {args} {
        if {[llength $args] == 2} {
            lassign $args keyCode repeated
        my variable gameInputStrings
        try {
            set gameKey [[my jget inputToGameKeyMapping] getInstanceForCanvas [self] $keyCode]
            if {[expr {$gameKey ne [my jget NONE]}]} {
                set gameKeyEvent [[my jget gameKeyEventFactory] getInstanceForInput [self] $gameKey]
                [::DownGameKeyEventHandler::getInstance] fireEvent $gameKeyEvent
            } else {
                [my jget logUtil] putF [jstr [[[::StringMaker new] append [$gameInputStrings jget NO_KEY]] appendint $keyCode]] [self] [$gameInputStrings jget ADD_KEY_EVENT]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put "Key Event Error" [self] [$gameInputStrings jget ADD_KEY_EVENT] $e
        }
            return
        }
        return [next {*}$args]
    }
    
    method removeGameKeyEvent {args} {
        if {[llength $args] == 2} {
            lassign $args keyCode repeated
        my variable gameInputStrings
        try {
            set gameKey [[my jget inputToGameKeyMapping] getInstanceForCanvas [self] $keyCode]
            if {[expr {$gameKey ne [my jget NONE]}]} {
                set gameKeyEvent [[my jget gameKeyEventFactory] getInstanceForInput [self] $gameKey]
                [::UpGameKeyEventHandler::getInstance] fireEvent $gameKeyEvent
            } else {
                [my jget logUtil] putF [jstr [[[::StringMaker new] append [$gameInputStrings jget NO_KEY]] appendint $keyCode]] [self] [$gameInputStrings jget REMOVE_KEY_EVENT]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put "Key Event Error" [self] [$gameInputStrings jget REMOVE_KEY_EVENT] $e
        }
            return
        }
        return [next {*}$args]
    }
    

    method pause {} {
        my close
        my setPaused true
    }
    

    method unPause {} {
        my open
        my setPaused false
    }
    

    method isPausable {} {
        if {[expr {[[::CurrentDisplayableFactory::getInstance] getUsedRunnable] == [::NullWaitGameRunnable::getInstance]}]} {
            return true
        } else {
            return false
        }
    }
    

    method isGameOver {} {
        [my jget logUtil] putF [jstr [[[::StringMaker new] append [[my jget commonStrings] jget NOT_IMPLEMENTED]] append " since not a game"]] [self] "isGameOver"
        return false
    }
    

    method setLoadStateHashtable {hashtable} {
        [my jget logUtil] putF "Trying to continue a demo lol - only continue a game canvas not the demo" [self] "setLoadStateHashtable"
    }
    

    method getLoadStateHashtable {} {
        [my jget logUtil] putF "Trying to continue a demo lol - only continue a game canvas not the demo" [self] "getLoadStateHashtable"
        return [[my jget stdUtil] jget NULL_TABLE]
    }
    

    method getCurrentStateHashtable {} {
        [my jget logUtil] putF "Trying to save the AI lol" [self] "getCurrentStateHashtable"
        return [[my jget stdUtil] jget NULL_TABLE]
    }
    

    method setHighScoreSubmitted {isNotUsed} {
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        [my jget paintableInterface] paint $graphics
        [my jget paintedSpecialAnimationInterface] paintXY $graphics 0 0
        [my jget highScoresPaintable] paint $graphics
        [my getBasicGameDemoPaintable] paint $graphics
        [my jget overlayPaintable] paint $graphics
        [my jget progressPaintable] paint $graphics
            return
        }
        return [next {*}$args]
    }
    

    method paintThreed {graphics} {
        [my jget paintableInterface] paintThreed $graphics
        [my jget paintedSpecialAnimationInterface] paintThreedXYZ $graphics 0 0 0
    }
    

    method processGameOver {} {
        [my jget logUtil] putF "Not Implemented since not a game" [self] "setGameOver"
    }
    

    method demoStateChange {} {
        my variable highScoresHelper
        set newState [jint [expr {[my jget state] + 1}]]
        if {[expr {$newState > 2}]} {
            set newState 0
        } elseif {[expr {$newState == 2}]} {
            if {[expr {![$highScoresHelper isAnyHighScores]}]} {
                set newState 0
            } else {
                set highScores [$highScoresHelper getNextHighScores]
                if {[expr {$highScores eq [::NullHighScoresSingletonFactory::getInstance]}]} {
                    set newState 0
                } else {
                    [my getRealHighScoresPaintable] setHighScores $highScores
                }
            }
        }
        my setState $newState
        my updateDemoState
    }
    

    method updateDemoState {} {
        my variable paintedSpecialAnimationInterface highScoresPaintable state
        ::PreLogUtil::put [jstr [[::SmallIntegerSingletonFactory::getInstance] createInstance $state]] [self] [my jget SET_STATE]
        [my getBasicGameDemoPaintable] setState $state
        if {[expr {$state == 0}]} {
            my jset highScoresPaintable [::NullPaintable::getInstance]
            my jset paintedSpecialAnimationInterface [my getSpecialAnimationInterface]
            [my getSpecialAnimationInterface] reset
        } elseif {[expr {$state == 1}]} {
            my jset paintedSpecialAnimationInterface [::SpecialAnimation::getInstance]
        } elseif {[expr {$state == 2}]} {
            my jset highScoresPaintable [my getRealHighScoresPaintable]
        }
        set gameAdState [[my jget gameAdStateFactory] getCurrentInstance]
        $gameAdState processPageAdState
    }
    

    method getNextRandom {} {
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
    
    method createGameLayerManager {args} {
        if {[llength $args] == 1} {
            lassign $args randomValue
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
            return
        }
        return [next {*}$args]
    }
    

    method createRunnable {randomLevel} {
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
    

    method createCanvas {} {
        my jset highScoresPaintable [::NullPaintable::getInstance]
        set randomLevel [my getNextRandom]
    }
    

    method start {} {
    }
    

    method preDemoProcess {} {
        [my jget overlayPaintable] update
    }
    
    method process {args} {
        if {[llength $args] == 0} {
        [my getMenuInputProcessor] processInputList
        my preDemoProcess
        if {[expr {[my jget state] == 0}]} {
            set indexedAnimationBehavior [[my getSpecialAnimationInterface] getAnimationBehavior]
            if {[expr {[$indexedAnimationBehavior jget loopIndex] < 1}]} {
                [my jget timeDelayHelper] setStartTimeTNT
            }
            set demoGameMidlet [my getCustomCommandListener]
        }
            return
        }
        return [next {*}$args]
    }
    

    method startDemoGame {} {
    }
    

    method processGame {} {
        [my jget gameRunnable] run
        [my jget specialAnimationInterface] nextFrame
        my process
    }
    

    method run {} {
        my variable features openGLFeatureFactory
        [my jget logUtil] putF [[my jget commonStrings] jget START_RUNNABLE] [self] [[my jget commonStrings] jget RUN]
        try {
            set progressCanvas [::ProgressCanvasFactory::getInstance]
            $progressCanvas addNormalPortion 50 "Demo Thread"
            my setCurrentThread
            my setRunning true
            if {[$features isFeature [[::MainFeatureFactory::getInstance] jget LOAD_ONDEMAND]]} {
                $progressCanvas end
            } else {
                $progressCanvas addNormalPortion 50 "Demo Thread Running"
            }
            [my jget fullScreenUtil] initOnRun [self] [my getCustomCommandListener]
            my initMenu
            my initPostPaint
            my updateDemoState
            if {[$features isDefault [$openGLFeatureFactory jget OPENGL_AS_GAME_THREAD]]} {
                [::OpenGLThreadUtil::getInstance] onResume
            }
            if {[expr {[$features isDefault [$openGLFeatureFactory jget OPENGL_AS_GAME_THREAD]] || [::J2MEUtil::isHTML]}]} {
            } else {
                while {[my isRunning]} {
                    [my jget loopTimeHelper] setStartTimeTNT
                    my processGame
                    my processLoopSleep
                }
                my end
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget RUN] $e
        }
        [my jget logUtil] putF [[my jget commonStrings] jget END_RUNNABLE] [self] [[my jget commonStrings] jget RUN]
    }
    

    method setRunning {running} {
        my [jsupermethod [self class] setRunning] $running
        try {
            if {[expr {[expr {[[my jget features] isDefault [[my jget openGLFeatureFactory] jget OPENGL]] || [::J2MEUtil::isHTML]}] && [expr {!$running}]}]} {
                set currentDisplayableFactory [::CurrentDisplayableFactory::getInstance]
                $currentDisplayableFactory clearRunnable
                my end
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [my jget SET_RUNNING] $e
        }
    }
    

    method end {} {
        my variable baseGameStatistics
        set progressCanvas [::ProgressCanvasFactory::getInstance]
        $baseGameStatistics add [jstr [[[[::StringMaker new] append [::StartCanvas::staticGet_BOT_GAME_STATS]] append [jstr $baseGameStatistics]] append [[::CommonSeps::getInstance] jget NEW_LINE]]]
        $baseGameStatistics init
        if {[[my jget features] isFeature [[::MainFeatureFactory::getInstance] jget LOAD_ONDEMAND]]} {
            $progressCanvas start
        }
        [my jget logUtil] putF "Demo End" [self] [[my jget commonStrings] jget RUN]
        my close
        [::DisplayChangeEventHandler::getInstance] removeListener [self]
    }
    

    method setGameState {gameState} {
    }
    

    method getGameState {} {
        return [[my jget gameStateFactory] jget PLAYING_GAME_STATE]
    }
    

    method getState {} {
        return [my jget state]
    }
    

    method setState {state} {
        my jset state $state
    }
    

    method isHighScoreSubmitted {} {
        [my jget logUtil] putF "Wow the AI got a high score!" [self] "isHighScoreSubmitted"
        return false
    }
    

    method getRealHighScoresPaintable {} {
        return [my jget realHighScoresPaintable]
    }
    

    method setSpecialAnimationInterface {specialAnimationInterface} {
        $specialAnimationInterface setFrame 0
        my jset specialAnimationInterface $specialAnimationInterface
    }
    

    method getSpecialAnimationInterface {} {
        return [my jget specialAnimationInterface]
    }
    

    method setPaintableInterface {paintableInterface} {
        my jset paintableInterface $paintableInterface
    }
    

    method getPaintableInterface {} {
        return [my jget paintableInterface]
    }
    

    method setDefaultPaintableInterface {defaultPaintableInterface} {
        my jset defaultPaintableInterface $defaultPaintableInterface
    }
    

    method getDefaultPaintableInterface {} {
        return [my jget defaultPaintableInterface]
    }
    

    method getHighScoresFactoryInterface {} {
        return [my jget highScoresFactoryInterface]
    }
    

    method setMenuInputProcessor {menuInputProcessor} {
        my jset menuInputProcessor $menuInputProcessor
    }
    

    method getMenuInputProcessor {} {
        return [my jget menuInputProcessor]
    }
    

    method getMenuForm {} {
        return [my jget menuForm]
    }
    

    method setMenuForm {menuForm} {
        my jset menuForm $menuForm
    }
    

    method isInitialized {} {
        return [my jget initialized]
    }
    

    method getOverlayPaintable {} {
        return [my jget overlayPaintable]
    }
    

    method setBasicGameDemoPaintable {basicGameDemoPaintable} {
        my jset basicGameDemoPaintable $basicGameDemoPaintable
    }
    

    method getBasicGameDemoPaintable {} {
        return [my jget basicGameDemoPaintable]
    }
    

    method setTempWait {tempWait} {
        my jset tempWait $tempWait
    }
    

    method getTempWait {} {
        return [my jget tempWait]
    }
    

    method isSingleThread {} {
        return [expr {[[::OpenGLFeatureUtil::getInstance] isAnyThreed] || [::SWTUtil::staticGet_isSWT]}]
    }
    

    method isRunningInAnotherThread {} {
        set features [::Features::getInstance]
        set openGLFeatureFactory [::OpenGLFeatureFactory::getInstance]
        if {[$features isDefault [$openGLFeatureFactory jget OPENGL_AS_GAME_THREAD]]} {
            return true
        } else {
            return [my isRunning]
        }
    }
    

    method getGameInitializationInterfaceFactoryInterface {} {
        return [my jget gameInitializationInterfaceFactoryInterface]
    }
    

    method getTitle {} {
        return [my [jsupermethod [self class] getTitle]]
    }
    

    method isPaused {} {
        return [my [jsupermethod [self class] isPaused]]
    }
    

    method getType {} {
        return [my [jsupermethod [self class] getType]]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.StartCanvas} ::StartCanvas {::GameCanvasRunnableInterface ::MenuListener ::DisplayChangeEventListener}

namespace eval ::StartCanvas {
    variable idValue {}
    variable idSet 0
    proc staticGet_id {} {
        variable idValue
        variable idSet
        if {!$idSet} {
            set idSet 1
            set idValue 0
        }
        return $idValue
    }
    proc staticSet_id {value} {
        variable idValue
        variable idSet
        set idSet 1
        set idValue $value
    }
    variable BOT_GAME_STATSValue {}
    variable BOT_GAME_STATSSet 0
    proc staticGet_BOT_GAME_STATS {} {
        variable BOT_GAME_STATSValue
        variable BOT_GAME_STATSSet
        if {!$BOT_GAME_STATSSet} {
            set BOT_GAME_STATSSet 1
            set BOT_GAME_STATSValue "Bot Game Statistics: "
        }
        return $BOT_GAME_STATSValue
    }
    proc staticSet_BOT_GAME_STATS {value} {
        variable BOT_GAME_STATSValue
        variable BOT_GAME_STATSSet
        set BOT_GAME_STATSSet 1
        set BOT_GAME_STATSValue $value
    }
}



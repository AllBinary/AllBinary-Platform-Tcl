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
# package org.allbinary.graphics.canvas.transition.progress
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RunnableCanvas ::Processor}

if {[info object isa class ::ProgressCanvas]} {
    oo::define ::ProgressCanvas superclass ::RunnableCanvas
} else {
oo::class create ::ProgressCanvas {
    superclass ::RunnableCanvas
}
}

oo::define ::ProgressCanvas {
    method initDefaults_ProgressCanvas {} {
        my variable hasPainted backgroundBasicColor GAUGE_PAINTABLE maxValue gauge TEXT updateMyFontProcessor myFontProcessor allbinaryMidlet value text background paintable inProgress IN_GAME_PROCESSOR inGameProcessor progressEndListener backgroundLabel START_BACKGROUND ADD_PORTION ADD_EARLY_PORTION
        set hasPainted false
        set backgroundBasicColor {}
        set GAUGE_PAINTABLE {}
        set maxValue 0.0
        set gauge {}
        set TEXT {}
        set updateMyFontProcessor {}
        set myFontProcessor {}
        set allbinaryMidlet {}
        set value 0.0
        set text {}
        set background false
        set paintable {}
        set inProgress false
        set IN_GAME_PROCESSOR {}
        set inGameProcessor {}
        set progressEndListener {}
        set backgroundLabel {}
        set START_BACKGROUND {}
        set ADD_PORTION {}
        set ADD_EARLY_PORTION {}
    }
    method initFields_ProgressCanvas {} {
        
        
        my jset GAUGE_PAINTABLE [::ProgressPaintable new [self]]
        my jset maxValue 100.0
        
        my jset TEXT [[my jget commonStrings] jget LOADING]
        my jset updateMyFontProcessor [::UpdateMyFontProcessor new [self]]
        my jset myFontProcessor [my jget updateMyFontProcessor]
        my jset allbinaryMidlet [::AllBinaryMidlet::getNullInstance]
        
        my jset text [my jget TEXT]
        my jset background true
        my jset paintable [my jget GAUGE_PAINTABLE]
        my jset inProgress false
        my jset IN_GAME_PROCESSOR [::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 new]
        my jset inGameProcessor [::Processor::getInstance]
        my jset progressEndListener [::ProgressEndListener::staticGet_instance]
        my jset backgroundLabel "Background AI Game Loading..."
        my jset START_BACKGROUND "startBackground"
        my jset ADD_PORTION "addPortion"
        my jset ADD_EARLY_PORTION "addEarlyPortion"
        return
    }
    
    constructor {title backgroundBasicColor foregroundBasicColor} {
        my initDefaults_ProgressCanvas
        next [::NullCommandListener::staticGet_NULL_COMMAND_LISTENER] [[::CanvasStrings::getInstance] jget EMPTY_CHILD_NAME_LIST] false
        my initFields_ProgressCanvas
        my jset backgroundBasicColor $backgroundBasicColor
        my jset gauge [::ABCustomGaugeItem new [[::StringUtil::getInstance] jget EMPTY_STRING] [jint [jd2i [my jget maxValue]]] 0 $backgroundBasicColor $foregroundBasicColor]
    }
    

    method updateMeasurement {graphics} {
        set font [$graphics getFont]
        [my jget gauge] setHeight [jint [expr {[$font getHeight] + 2}]]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args gameMidlet
        my jset allbinaryMidlet $gameMidlet
            return
        }
        return [next {*}$args]
    }
    
    method update {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
            return
        }
        return [next {*}$args]
    }
    

    method initCommands {cmdListener} {
    }
    

    method getMaxValue {} {
        return [my jget maxValue]
    }
    

    method start {} {
        my variable gauge
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget START_METHOD_NAME]
        my setBackground true
        $gauge setHeight 30
        $gauge setLabel [[my jget commonStrings] jget PLEASE_WAIT]
        my setText [my jget TEXT]
        my setValue 0
        my jset inGameProcessor [::Processor::getInstance]
        my jset paintable [my jget GAUGE_PAINTABLE]
        my jset inProgress true
    }
    

    method startBackground {background} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [my jget START_BACKGROUND]
        my setBackground $background
        my jset myFontProcessor [my jget updateMyFontProcessor]
        [my jget gauge] setLabel [my jget backgroundLabel]
        my setText [my jget TEXT]
        my setValue 0
        my jset inGameProcessor [::Processor::getInstance]
        my jset paintable [my jget GAUGE_PAINTABLE]
    }
    

    method endActual {} {
        [my jget allbinaryMidlet] commandAction [[::GameCommandsFactory::getInstance] jget SHOW_GAME_CANVAS] [::NullCanvas::staticGet_NULL_CANVAS]
        my jset inProgress false
        my inGame
    }
    

    method inGame {} {
        [my jget progressEndListener] onEndEvent
        my jset inGameProcessor [my jget IN_GAME_PROCESSOR]
    }
    

    method end {} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget END_METHOD_NAME]
        [my jget gauge] setValue [my getMaxValue]
        my endActual
        my jset paintable [::NullPaintable::getInstance]
    }
    

    method endFromInitialLazyLoadingComplete {} {
        [my jget progressEndListener] onEndEvent
        [my jget gauge] setValue [my getMaxValue]
        my jset inGameProcessor [my jget IN_GAME_PROCESSOR]
    }
    

    method isInGame {} {
        if {[expr {[my jget inGameProcessor] eq [my jget IN_GAME_PROCESSOR]}]} {
            return true
        }
        return false
    }
    

    method endIfPaintedSinceStart {} {
    }
    

    method addEarlyPortion {value text index} {
        my variable gauge
        my setText [jstr [[[::StringMaker new] append $text] append [jstr [[::SmallIntegerSingletonFactory::getInstance] getAt $index]]]]
        $gauge setValue [expr {[$gauge getValue] + [expr {[my getMaxValue] / [expr {double($value)}]}]}]
    }
    

    method addPortion {value text index} {
        my variable gauge
        my setText [jstr [[[::StringMaker new] append $text] append [jstr [[::SmallIntegerSingletonFactory::getInstance] getAt $index]]]]
        ::PreLogUtil::put [my jget text] [self] [my jget ADD_PORTION]
        $gauge setValue [expr {[$gauge getValue] + [expr {[my getMaxValue] / [expr {double($value)}]}]}]
    }
    

    method addNormalPortion {value text} {
        my variable gauge
        if {[expr {[my jget text] ne $text}]} {
            ::PreLogUtil::put $text [self] [my jget ADD_PORTION]
        }
        my setText $text
        $gauge setValue [expr {[$gauge getValue] + [expr {[my getMaxValue] / [expr {double($value)}]}]}]
    }
    

    method setValue {value} {
        my jset value [expr {double($value)}]
        [my jget gauge] setValue [expr {double($value)}]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        [my jget paintable] paint $graphics
            return
        }
        return [next {*}$args]
    }
    

    method paint2 {graphics} {
        [my jget myFontProcessor] process $graphics
        $graphics setColor [junbox [my jget backgroundBasicColor] intValue]
        $graphics fillRect 0 0 [[my jget displayInfo] getLastWidth] [[my jget displayInfo] getLastHeight]
        [my jget gauge] paintXY $graphics 0 0
        my jset hasPainted true
    }
    

    method paintThreed {graphics} {
    }
    

    method getValue {} {
        return [my jget value]
    }
    

    method setText {text} {
        my jset text $text
    }
    

    method getText {} {
        return [my jget text]
    }
    

    method setBackground {background} {
        my jset background $background
    }
    

    method isBackground {} {
        return [my jget background]
    }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.ProgressCanvas} ::ProgressCanvas {::PaintableInterface ::UpdateMyFontInterface}

namespace eval ::ProgressCanvas {
}

if {[info object isa class ::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1]} {
    oo::define ::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 superclass ::Processor
} else {
oo::class create ::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 {
    superclass ::Processor
}
}

oo::define ::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 {
    method initDefaults_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 {} {
        my variable pathFindingThreadPool
        set pathFindingThreadPool {}
    }
    method initFields_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 {} {
            
        return
    }
        
    constructor {} {
        my initDefaults_ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1
            next
            my jset pathFindingThreadPool [::PathFindingThreadPool::getInstance]
        }
        
        method process {args} {
        if {[llength $args] == 0} {
            [my jget pathFindingThreadPool] runAPriorityTask
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1} ::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1

namespace eval ::ProgressCanvas_ProgressCanvas_Anon_IN_GAME_PROCESSOR_1 {
}



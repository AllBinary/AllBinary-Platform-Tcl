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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryGameLayer ::GameInputProcessor ::GameInputProcessor ::GameInputProcessor ::GameInputProcessor ::GameInputProcessor ::GameInputProcessor}

if {[info object isa class ::TestingInputSingleton]} {
    oo::define ::TestingInputSingleton superclass ::AllBinaryGameLayer
} else {
oo::class create ::TestingInputSingleton {
    superclass ::AllBinaryGameLayer
}
}

oo::define ::TestingInputSingleton {
    method initDefaults_TestingInputSingleton {} {
        my jset inputProcessorArray {}
        my jset testInputPaintable {}
    }
    method initFields_TestingInputSingleton {} {
        my jset inputProcessorArray [jarray [[::InputFactory::getInstance] jget MAX] {} {ClassOrInterfaceType}]
        my jset testInputPaintable [::NullPaintable::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_TestingInputSingleton
        next [[::StringUtil::getInstance] jget EMPTY_STRING] [::RectangleFactory::staticGet_SINGLETON] [::ViewPosition::getInstanceD]
        my initFields_TestingInputSingleton
        ::GameInputProcessorUtil::init [my jget inputProcessorArray]
    }
    

    method initInputProcessors {} {
    }
    

    method initInputProcessorsForTestInput {aTestInputInterface} {
        set testInputInterface $aTestInputInterface
        my jset testInputPaintable $testInputInterface
        [my jget inputProcessorArray] set [::Canvas::staticGet_UP] [::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 new $testInputInterface]
        [my jget inputProcessorArray] set [::Canvas::staticGet_DOWN] [::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 new $testInputInterface]
        [my jget inputProcessorArray] set [::Canvas::staticGet_LEFT] [::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 new $testInputInterface]
        [my jget inputProcessorArray] set [::Canvas::staticGet_RIGHT] [::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 new $testInputInterface]
        [my jget inputProcessorArray] set [::Canvas::staticGet_KEY_NUM7] [::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 new $testInputInterface]
        [my jget inputProcessorArray] set [::Canvas::staticGet_KEY_NUM9] [::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 new $testInputInterface]
        ::GameInputProcessorUtil::init [my jget inputProcessorArray]
    }
    

    method processInputList {allbinaryLayerManager list} {
        set key 0
        set gameKeyEvent {}
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set gameKeyEvent [[$list jget objectArray] get $index]
            set key [$gameKeyEvent getKey]
            [[my jget inputProcessorArray] get $key] processEvent $allbinaryLayerManager [::GameKeyEvent::staticGet_NONE]
        }
    }
    

    method processInput {allbinaryLayerManager} {
        my processInputList $allbinaryLayerManager [my getGameKeyEventList]
        [my getGameKeyEventList] clear
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        [my jget testInputPaintable] paint $graphics
            return
        }
        return [next {*}$args]
    }
    

    method implmentsGameInputInterface {} {
        return true
    }
}
jregisterclass {org.allbinary.game.input.TestingInputSingleton} ::TestingInputSingleton {::GameInputInterface}

namespace eval ::TestingInputSingleton {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TestingInputSingleton new]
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
        return [::TestingInputSingleton::staticGet_instance]
    }
}

if {[info object isa class ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1]} {
    oo::define ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 superclass ::GameInputProcessor
} else {
oo::class create ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 {
    superclass ::GameInputProcessor
}
}

oo::define ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 {
    method initDefaults_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 {} {
        my jset testInputInterface {}
    }
    method initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 {} {
            
        return
    }
        
    constructor {testInputInterface} {
        my initDefaults_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1
            next
            my initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1
            my jset testInputInterface $testInputInterface
        }
        

        method processEvent {allbinaryLayerManager gameKeyEvent} {
            [my jget testInputInterface] up
        }
}
jregisterclass {org.allbinary.game.input.TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1} ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1

namespace eval ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 {
}

if {[info object isa class ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2]} {
    oo::define ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 superclass ::GameInputProcessor
} else {
oo::class create ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 {
    superclass ::GameInputProcessor
}
}

oo::define ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 {
    method initDefaults_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 {} {
        my jset testInputInterface {}
    }
    method initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 {} {
            
        return
    }
        
    constructor {testInputInterface} {
        my initDefaults_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2
            next
            my initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2
            my jset testInputInterface $testInputInterface
        }
        

        method processEvent {allbinaryLayerManager gameKeyEvent} {
            [my jget testInputInterface] down
        }
}
jregisterclass {org.allbinary.game.input.TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2} ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2

namespace eval ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 {
}

if {[info object isa class ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3]} {
    oo::define ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 superclass ::GameInputProcessor
} else {
oo::class create ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 {
    superclass ::GameInputProcessor
}
}

oo::define ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 {
    method initDefaults_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 {} {
        my jset testInputInterface {}
    }
    method initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 {} {
            
        return
    }
        
    constructor {testInputInterface} {
        my initDefaults_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3
            next
            my initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3
            my jset testInputInterface $testInputInterface
        }
        

        method processEvent {allbinaryLayerManager gameKeyEvent} {
            [my jget testInputInterface] left
        }
}
jregisterclass {org.allbinary.game.input.TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3} ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3

namespace eval ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 {
}

if {[info object isa class ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4]} {
    oo::define ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 superclass ::GameInputProcessor
} else {
oo::class create ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 {
    superclass ::GameInputProcessor
}
}

oo::define ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 {
    method initDefaults_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 {} {
        my jset testInputInterface {}
    }
    method initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 {} {
            
        return
    }
        
    constructor {testInputInterface} {
        my initDefaults_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4
            next
            my initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4
            my jset testInputInterface $testInputInterface
        }
        

        method processEvent {allbinaryLayerManager gameKeyEvent} {
            [my jget testInputInterface] right
        }
}
jregisterclass {org.allbinary.game.input.TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4} ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4

namespace eval ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 {
}

if {[info object isa class ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5]} {
    oo::define ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 superclass ::GameInputProcessor
} else {
oo::class create ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 {
    superclass ::GameInputProcessor
}
}

oo::define ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 {
    method initDefaults_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 {} {
        my jset testInputInterface {}
    }
    method initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 {} {
            
        return
    }
        
    constructor {testInputInterface} {
        my initDefaults_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5
            next
            my initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5
            my jset testInputInterface $testInputInterface
        }
        

        method processEvent {allbinaryLayerManager gameKeyEvent} {
            [my jget testInputInterface] strafeLeft
        }
}
jregisterclass {org.allbinary.game.input.TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5} ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5

namespace eval ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 {
}

if {[info object isa class ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6]} {
    oo::define ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 superclass ::GameInputProcessor
} else {
oo::class create ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 {
    superclass ::GameInputProcessor
}
}

oo::define ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 {
    method initDefaults_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 {} {
        my jset testInputInterface {}
    }
    method initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 {} {
            
        return
    }
        
    constructor {testInputInterface} {
        my initDefaults_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6
            next
            my initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6
            my jset testInputInterface $testInputInterface
        }
        

        method processEvent {allbinaryLayerManager gameKeyEvent} {
            [my jget testInputInterface] strafeRight
        }
}
jregisterclass {org.allbinary.game.input.TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6} ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6

namespace eval ::TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 {
}



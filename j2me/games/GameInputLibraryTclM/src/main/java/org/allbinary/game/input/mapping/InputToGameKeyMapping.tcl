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
# package org.allbinary.game.input.mapping
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::InputMapping}

if {[info object isa class ::InputToGameKeyMapping]} {
    oo::define ::InputToGameKeyMapping superclass ::InputMapping
} else {
oo::class create ::InputToGameKeyMapping {
    superclass ::InputMapping
}
}

oo::define ::InputToGameKeyMapping {
    method initDefaults_InputToGameKeyMapping {} {
        my jset gameKeyFactory {}
        my jset mappedGameKeys {}
        my jset platformToGameKeyMapping {}
        my jset negativePlatformToGameKeyMapping {}
    }
    method initFields_InputToGameKeyMapping {} {
        my jset gameKeyFactory [::GameKeyFactory::getInstance]
        my jset mappedGameKeys [jarrayfrom [list [[my jget gameKeyFactory] jget UP] [[my jget gameKeyFactory] jget DOWN] [[my jget gameKeyFactory] jget LEFT] [[my jget gameKeyFactory] jget RIGHT]] {ClassOrInterfaceType}]
        my jset platformToGameKeyMapping [jarray [[::InputFactory::getInstance] jget MAX] {} {ClassOrInterfaceType}]
        my jset negativePlatformToGameKeyMapping [jarray 0 {} {ClassOrInterfaceType}]
        return
    }
    
    
    constructor {} {
        my initDefaults_InputToGameKeyMapping
        next
        my initFields_InputToGameKeyMapping
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        my clear
    }
    

    method clear {} {
        for {set index [jint [expr {[[my jget platformToGameKeyMapping] length] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            [my jget platformToGameKeyMapping] set $index [[my jget gameKeyFactory] jget NONE]
        }
    }
    

    method removeAll {} {
        my [jsupermethod [self class] removeAll]
        my clear
    }
    

    method addMapping {inputToGameKeyMapping} {
        for {set index [jint [expr {[$inputToGameKeyMapping getMaxMappable] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set input [$inputToGameKeyMapping getInstance $index]
            if {[expr {$input ne [[my jget gameKeyFactory] jget NONE]}]} {
                my addAll $input [$inputToGameKeyMapping getMappedInput $input]
            }
        }
    }
    
    method addAll {args} {
        if {[llength $args] == 2} {
            lassign $args input list
        for {set index [jint [expr {[$list size] - 1}]]} {[expr {$index >= 0}]} {jpostincr index -1} {
            set mappedToInput [[$list jget objectArray] get $index]
            my add $input $mappedToInput
        }
            return
        }
        return [next {*}$args]
    }
    
    method add {args} {
        if {[llength $args] == 2} {
            lassign $args input mappedToInput
        my [jsupermethod [self class] add] $input $mappedToInput
        my set $input $mappedToInput
            return
        }
        return [next {*}$args]
    }
    
    method remove {args} {
        if {[llength $args] == 2} {
            lassign $args input mappedToInput
        [my jget logUtil] putF [jstr [[[[[::StringMaker new] append [[::CommonLabels::getInstance] jget START_LABEL]] append [[::StringUtil::getInstance] toString1 $input]] append " == "] append [[::StringUtil::getInstance] toString1 $mappedToInput]]] [self] "InputToGameKeyMapping::remove"
        my [jsupermethod [self class] remove] $input $mappedToInput
        my set $input [[my jget gameKeyFactory] jget NONE]
            return
        }
        return [next {*}$args]
    }
    
    method set {args} {
        if {[llength $args] == 2} {
            lassign $args input mappedToInput
        set id [$mappedToInput getId]
        if {[expr {[expr {$id >= 0}] && [expr {$id < [[my jget platformToGameKeyMapping] length]}]}]} {
            [my jget platformToGameKeyMapping] set $id $input
        }
            return
        }
        return [next {*}$args]
    }
    

    method getMaxMappable {} {
        return [[my jget platformToGameKeyMapping] length]
    }
    

    method getReverseInstance {id} {
        set list [::BasicArrayListD new]
        set inputFactory [::InputFactory::getInstance]
        for {set index 0} {[expr {$index < [[my jget platformToGameKeyMapping] length]}]} {jpostincr index 1} {
            if {[expr {[[[my jget platformToGameKeyMapping] get $index] getId] == $id}]} {
                set input [$inputFactory getInstanceById $index]
                if {[expr {$input ne {}}]} {
                    $list add $input
                }
            }
        }
        return $list
    }
    

    method initGameKey {canvas gameKey} {
        set key [$canvas getKeyCode [$gameKey getId]]
        if {[expr {[expr {$key < 0}] && [expr {[expr {-$key}] < [[my jget negativePlatformToGameKeyMapping] length]}]}]} {
            [my jget negativePlatformToGameKeyMapping] set [expr {-$key}] $gameKey
        } elseif {[expr {$key > 0}]} {
            if {[expr {[[my jget platformToGameKeyMapping] get $key] eq [[my jget gameKeyFactory] jget NONE]}]} {
                [my jget platformToGameKeyMapping] set $key $gameKey
            }
        } else {
            ::PreLogUtil::putOE [jstr [[[[::StringMaker new] append [jstr $gameKey]] append [[::CommonSeps::getInstance] jget COLON_SEP]] appendint $key]] [self] [[my jget commonStrings] jget INIT] [jexception Exception {}]
        }
    }
    

    method getSmallestCanvasGameKeyCode {canvas} {
        set nextKey 0
        set smallestKey 0
        for {set index [[my jget mappedGameKeys] length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            set nextKey [$canvas getKeyCode [[[my jget mappedGameKeys] get $index] getId]]
            if {[expr {$nextKey < $smallestKey}]} {
                set smallestKey $nextKey
            }
        }
        return $smallestKey
    }
    
    method init {args} {
        if {[llength $args] == 1} {
            lassign $args canvas
        try {
            set negativePlatformToGameKeyMapping [jarray 0 {} {ClassOrInterfaceType}]
            set smallestKey [my getSmallestCanvasGameKeyCode $canvas]
            if {[expr {$smallestKey < 0}]} {
                jpostincr smallestKey -1
                if {[expr {$smallestKey < [expr {-256}]}]} {
                    set smallestKey [expr {-256}]
                }
                set negativePlatformToGameKeyMapping [jarray [expr {-$smallestKey}] {} {ClassOrInterfaceType}]
                for {set index [$negativePlatformToGameKeyMapping length]} {[expr {[jpreincr index -1] >= 0}]} {} {
                    $negativePlatformToGameKeyMapping set $index [[my jget gameKeyFactory] jget NONE]
                }
                my jset negativePlatformToGameKeyMapping $negativePlatformToGameKeyMapping
            }
            for {set index [[my jget mappedGameKeys] length]} {[expr {[jpreincr index -1] >= 0}]} {} {
                my initGameKey $canvas [[my jget mappedGameKeys] get $index]
            }
        } on error {t jcatchOptions} {
            set t [jcaughtThrowable $t $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget INIT] $t
        }
            return
        }
        return [next {*}$args]
    }
    

    method getInstanceForCanvas {canvas id} {
        if {[expr {[expr {$id >= 0}] && [expr {$id < [[my jget platformToGameKeyMapping] length]}]}]} {
            return [[my jget platformToGameKeyMapping] get $id]
        } elseif {[expr {[expr {$id < 0}] && [expr {[expr {-$id}] < [[my jget negativePlatformToGameKeyMapping] length]}]}]} {
            return [[my jget negativePlatformToGameKeyMapping] get [expr {-$id}]]
        } else {
            return [[my jget gameKeyFactory] jget NONE]
        }
    }
    

    method getInstance {id} {
        if {[expr {[expr {$id >= 0}] && [expr {$id < [[my jget platformToGameKeyMapping] length]}]}]} {
            return [[my jget platformToGameKeyMapping] get $id]
        } elseif {[expr {[expr {$id < 0}] && [expr {[expr {-$id}] < [[my jget negativePlatformToGameKeyMapping] length]}]}]} {
            return [[my jget negativePlatformToGameKeyMapping] get [expr {-$id}]]
        } else {
            return [[my jget gameKeyFactory] jget NONE]
        }
    }
}
jregisterclass {org.allbinary.game.input.mapping.InputToGameKeyMapping} ::InputToGameKeyMapping

namespace eval ::InputToGameKeyMapping {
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
    proc getNullInstance {} {
        if {[expr {[::InputToGameKeyMapping::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::InputToGameKeyMapping::staticSet_instance [::InputToGameKeyMapping new]
        }
        return [::InputToGameKeyMapping::staticGet_instance]
    }
}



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
# package org.allbinary.graphics.form
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ScrollCurrentSelectionForm}

if {[info object isa class ::CommandCurrentSelectionForm]} {
    oo::define ::CommandCurrentSelectionForm superclass ::ScrollCurrentSelectionForm
} else {
oo::class create ::CommandCurrentSelectionForm {
    superclass ::ScrollCurrentSelectionForm
}
}

oo::define ::CommandCurrentSelectionForm {
    method initDefaults_CommandCurrentSelectionForm {} {
        my jset selectedAnimationArray {}
        my jset unSelectedAnimationArray {}
    }
    method initFields_CommandCurrentSelectionForm {} {
        my jset selectedAnimationArray [jarray 16 {} {ClassOrInterfaceType}]
        my jset unSelectedAnimationArray [jarray 16 {} {ClassOrInterfaceType}]
        return
    }
    
    constructor {title items border moveForSmallScreen backgroundBasicColor foregroundBasicColor} {
        my initDefaults_CommandCurrentSelectionForm
        next $title $items [::ItemPaintableFactory::getInstance] $border [expr {-3}] $moveForSmallScreen $backgroundBasicColor $foregroundBasicColor
        my initFields_CommandCurrentSelectionForm
        my initAnimations
        my addAll $items
    }
    

    method updateMeasurement {graphics} {
        my updateAll $graphics [my getAllitems]
        my [jsupermethod [self class] updateMeasurement] $graphics
    }
    

    method initAnimations {} {
        set nullAnimation [[::NullAnimationFactory::getFactoryInstance] getInstance 0]
        for {set index [[my jget selectedAnimationArray] length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [my jget selectedAnimationArray] set $index $nullAnimation
        }
        for {set index [[my jget unSelectedAnimationArray] length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [my jget unSelectedAnimationArray] set $index $nullAnimation
        }
    }
    

    method addAll {items} {
        for {set index [$items length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            my addAt $index [$items get $index]
        }
    }
    

    method addAt {index item} {
        set basicColorFactory [::BasicColorFactory::getInstance]
        set buttonColor [$basicColorFactory jget TRANSPARENT_GREY]
        set selectedButtonColor [$basicColorFactory jget TRANSPARENT_RED]
        set width [$item getMinimumWidth]
        set height [$item getMinimumHeight]
        set adjustedBorder 3
        set offset [expr {-[expr {[my jget halfBorder] + $adjustedBorder}]}]
        set rectWidth [expr {[expr {$width + [my jget border]}] - $adjustedBorder}]
        set rectHeight [expr {[expr {$height + [my jget border]}] - $adjustedBorder}]
        if {[expr {[::J2MEUtil::isJ2ME] || [::J2MEUtil::isHTML]}]} {
            [my jget selectedAnimationArray] set $index [::RectangleAdjustedAnimation new $rectWidth $rectHeight $offset $offset $selectedButtonColor]
        } else {
            [my jget selectedAnimationArray] set $index [::RectangleFilledAdjustedAnimation new $rectWidth $rectHeight $offset $offset $selectedButtonColor]
        }
        set adjustedBorder 4
        if {[expr {[::J2MEUtil::isJ2ME] || [::J2MEUtil::isHTML]}]} {
            [my jget unSelectedAnimationArray] set $index [::RectangleAdjustedAnimation new $rectWidth $rectHeight $offset $offset $buttonColor]
        } else {
            [my jget unSelectedAnimationArray] set $index [::RectangleFilledAdjustedAnimation new $rectWidth $rectHeight $offset $offset $buttonColor]
        }
    }
    

    method updateAll {graphics items} {
        for {set index [$items length]} {[expr {[jpreincr index -1] >= 0}]} {} {
            [$items get $index] preMeasurement $graphics
            my updateAt $index [$items get $index]
        }
    }
    

    method updateAt {index item} {
        set basicColorFactory [::BasicColorFactory::getInstance]
        set buttonColor [$basicColorFactory jget TRANSPARENT_GREY]
        set selectedButtonColor [$basicColorFactory jget TRANSPARENT_RED]
        set width [$item getMinimumWidth]
        set height [$item getMinimumHeight]
        set adjustedBorder 3
        set offset [expr {-[expr {[my jget halfBorder] + $adjustedBorder}]}]
        set rectWidth [expr {[expr {$width + [my jget border]}] - $adjustedBorder}]
        set rectHeight [expr {[expr {$height + [my jget border]}] - $adjustedBorder}]
        if {[expr {[::J2MEUtil::isJ2ME] || [::J2MEUtil::isHTML]}]} {
            set rectangleAdjustedAnimation [[my jget selectedAnimationArray] get $index]
            $rectangleAdjustedAnimation setWidth $rectWidth
            $rectangleAdjustedAnimation setHeight $rectHeight
            $rectangleAdjustedAnimation setOffsetX $offset
            $rectangleAdjustedAnimation setOffsetY $offset
            $rectangleAdjustedAnimation setBasicColorP $selectedButtonColor
        } else {
            set rectangleAdjustedAnimation [[my jget selectedAnimationArray] get $index]
            $rectangleAdjustedAnimation setWidth $rectWidth
            $rectangleAdjustedAnimation setHeight $rectHeight
            $rectangleAdjustedAnimation setOffsetX $offset
            $rectangleAdjustedAnimation setOffsetY $offset
            $rectangleAdjustedAnimation setBasicColorP $selectedButtonColor
        }
        set adjustedBorder 4
        if {[expr {[::J2MEUtil::isJ2ME] || [::J2MEUtil::isHTML]}]} {
            set rectangleAdjustedAnimation [[my jget unSelectedAnimationArray] get $index]
            $rectangleAdjustedAnimation setWidth $rectWidth
            $rectangleAdjustedAnimation setHeight $rectHeight
            $rectangleAdjustedAnimation setOffsetX $offset
            $rectangleAdjustedAnimation setOffsetY $offset
            $rectangleAdjustedAnimation setBasicColorP $buttonColor
        } else {
            set rectangleAdjustedAnimation [[my jget unSelectedAnimationArray] get $index]
            $rectangleAdjustedAnimation setWidth $rectWidth
            $rectangleAdjustedAnimation setHeight $rectHeight
            $rectangleAdjustedAnimation setOffsetX $offset
            $rectangleAdjustedAnimation setOffsetY $offset
            $rectangleAdjustedAnimation setBasicColorP $buttonColor
        }
    }
    

    method getSelectedCommand {} {
        set index [my [jsupermethod [self class] getSelectedIndex]]
        set commandTextItem [my get $index]
        return [$commandTextItem getCommand]
    }
    

    method append {item} {
        set result [my [jsupermethod [self class] append] $item]
        my addAt $result $item
        return $result
    }
    

    method delete {itemNum} {
        my [jsupermethod [self class] delete] $itemNum
    }
    

    method deleteAll {} {
        my initAnimations
        my [jsupermethod [self class] deleteAll]
    }
    

    method insert {itemNum item} {
        my [jsupermethod [self class] insert] $itemNum $item
    }
    
    method set {args} {
        if {[llength $args] == 2} {
            lassign $args itemNum item
        my [jsupermethod [self class] set] $itemNum $item
            return
        }
        return [next {*}$args]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
        [my jget myFontProcessor] process $graphics
        my [jsupermethod [self class] paint] $graphics
            return
        }
        return [next {*}$args]
    }
    
    method paintItem {args} {
        if {[llength $args] == 5} {
            lassign $args graphics index item x y
        [[my jget selectedAnimationArray] get $index] paintXY $graphics $x $y
        return [my [jsupermethod [self class] paintItem] $graphics $index $item $x $y]
            return
        }
        return [next {*}$args]
    }
    

    method paintUnselectedItem {graphics index item x y} {
        [[my jget unSelectedAnimationArray] get $index] paintXY $graphics $x $y
        return [my [jsupermethod [self class] paintUnselectedItem] $graphics $index $item $x $y]
    }
}
jregisterclass {org.allbinary.graphics.form.CommandCurrentSelectionForm} ::CommandCurrentSelectionForm {::UpdateMyFontInterface}

namespace eval ::CommandCurrentSelectionForm {
}



# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomCustomItem}

if {[info object isa class ::ABTextItem]} {
    oo::define ::ABTextItem superclass ::CustomCustomItem
} else {
oo::class create ::ABTextItem {
    superclass ::CustomCustomItem
}
}

oo::define ::ABTextItem {
    method initDefaults_ABTextItem {} {
    }
    method initFields_ABTextItem {} {
        return
    }
    
    constructor {label layout altText backgroundBasicColor foregroundBasicColor} {
        my initDefaults_ABTextItem
        next $label $backgroundBasicColor $foregroundBasicColor
        my initFields_ABTextItem
    }
    

    method keyPressed {keyCode} {
    }
    

    method paintUnselected {graphics x y} {
    }
    

    method getLabelStringComponent {} {
        return [::ABStringComponent::staticGet_NULL_STRING_COMPONENT]
    }
    

    method getMinimumWidth {} {
        return [my [jsupermethod [self class] getMinimumWidth]]
    }
    

    method getMinimumHeight {} {
        return [my [jsupermethod [self class] getMinimumHeight]]
    }
    

    method getLabel {} {
        return [my [jsupermethod [self class] getLabel]]
    }
    

    method paintXY {graphics x y} {
        my [jsupermethod [self class] paintXY] $graphics $x $y
    }
}
jregisterclass {org.allbinary.graphics.form.item.ABTextItem} ::ABTextItem {::ABCustomItemInterface}

namespace eval ::ABTextItem {
}



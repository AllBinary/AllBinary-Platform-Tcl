# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ABTextItem}

if {[info object isa class ::ABTextFieldItem]} {
    oo::define ::ABTextFieldItem superclass ::ABTextItem
} else {
oo::class create ::ABTextFieldItem {
    superclass ::ABTextItem
}
}

oo::define ::ABTextFieldItem {
    method initDefaults_ABTextFieldItem {} {
        my jset font {}
    }
    method initFields_ABTextFieldItem {} {
        
        return
    }
    
    constructor {canvas visitor label value maxSize layout altText font backgroundBasicColor foregroundBasicColor} {
        my initDefaults_ABTextFieldItem
        next $label $layout $altText $backgroundBasicColor $foregroundBasicColor
        my initFields_ABTextFieldItem
        my jset font $font
    }
    

    method getLabel {} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    

    method setLabel {label} {
    }
    

    method getString {} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    

    method setString {string} {
    }
    
    method setFocus {args} {
        if {[llength $args] == 1} {
            lassign $args state
            return
        }
        return [next {*}$args]
    }
    

    method getFontHeight {} {
        return [[my jget font] getHeight]
    }
    

    method setBackgroundBasicColorP {basicColor} {
    }
    

    method setForegroundBasicColorP {basicColor} {
    }
}
jregisterclass {org.allbinary.graphics.form.item.ABTextFieldItem} ::ABTextFieldItem

namespace eval ::ABTextFieldItem {
}



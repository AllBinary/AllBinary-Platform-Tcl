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
# package org.allbinary.graphics.form.item
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ABTextItem}

if {[info object isa class ::CommandTextItem]} {
    oo::define ::CommandTextItem superclass ::ABTextItem
} else {
oo::class create ::CommandTextItem {
    superclass ::ABTextItem
}
}

oo::define ::CommandTextItem {
    method initDefaults_CommandTextItem {} {
        my jset command {}
    }
    method initFields_CommandTextItem {} {
        
        return
    }
    
    constructor {command layout altText backgroundBasicColor foregroundBasicColor} {
        my initDefaults_CommandTextItem
        next [$command getLabel] $layout $altText $backgroundBasicColor $foregroundBasicColor
        my initFields_CommandTextItem
        my jset command $command
    }
    

    method isFocusable {} {
        return true
    }
    

    method getCommand {} {
        return [my jget command]
    }
}
jregisterclass {org.allbinary.graphics.form.item.CommandTextItem} ::CommandTextItem

namespace eval ::CommandTextItem {
}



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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ScrollCurrentSelectionForm}

if {[info object isa class ::PreGameScrollSelectionForm]} {
    oo::define ::PreGameScrollSelectionForm superclass ::ScrollCurrentSelectionForm
} else {
oo::class create ::PreGameScrollSelectionForm {
    superclass ::ScrollCurrentSelectionForm
}
}

oo::define ::PreGameScrollSelectionForm {
    method initFields_PreGameScrollSelectionForm {} {
        return
    }
    

    constructor {title items formPaintableFactory backgroundBasicColor foregroundBasicColor} {
        next $title $items $formPaintableFactory 0 3 false $backgroundBasicColor $foregroundBasicColor
        my initFields_PreGameScrollSelectionForm
    }
    

    method init {rectangle} {
        next $rectangle [[::FormTypeFactory::getInstance] jget TEMP_HORIZONTAL_FORM]
    }
}

namespace eval ::PreGameScrollSelectionForm {
}



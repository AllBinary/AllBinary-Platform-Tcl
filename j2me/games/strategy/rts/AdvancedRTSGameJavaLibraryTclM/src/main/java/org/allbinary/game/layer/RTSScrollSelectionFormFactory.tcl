# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer

if {[info object isa class ::RTSScrollSelectionFormFactory]} {
    oo::define ::RTSScrollSelectionFormFactory superclass ::JObject
} else {
oo::class create ::RTSScrollSelectionFormFactory {
    superclass ::JObject
}
}

oo::define ::RTSScrollSelectionFormFactory {
    method initDefaults_RTSScrollSelectionFormFactory {} {
    }
    method initFields_RTSScrollSelectionFormFactory {} {
        return
    }

    constructor {} {
        my initDefaults_RTSScrollSelectionFormFactory
        next
        my initFields_RTSScrollSelectionFormFactory
    }
    
}
jregisterclass {org.allbinary.game.layer.RTSScrollSelectionFormFactory} ::RTSScrollSelectionFormFactory

namespace eval ::RTSScrollSelectionFormFactory {
    proc getInstance {formLabel items} {
        set basicColorFactory [::BasicColorFactory::getInstance]
        set touchButtonLocationHelper [::TouchButtonLocationHelper new]
        set displayInfo [::DisplayInfoSingleton::getInstance]
        set menuX [jint [expr {[[::CommonButtons::getInstance] jget STANDARD_BUTTON_SIZE] + [$touchButtonLocationHelper getColumnsRemainderHalf]}]]
        set width [jint [expr {[$displayInfo getLastWidth] - [jint [expr {$menuX * 2}]]}]]
        set menuRectangle [::Rectangle new [[::PointFactory::getInstance] createXY $menuX 16] $width [[::CommonButtons::getInstance] jget STANDARD_BUTTON_SIZE]]
        return [::MultipleScrollSelectionHorizontalForm::createForm $formLabel $items $menuRectangle [[::FormTypeFactory::getInstance] jget HORIZONTAL_FORM] 0 [$basicColorFactory jget BLACK] [$basicColorFactory jget WHITE]]
    }
}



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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RTSLayerFormFactory}

if {[info object isa class ::AdvancedRTSLayerFormFactory]} {
    oo::define ::AdvancedRTSLayerFormFactory superclass ::RTSLayerFormFactory
} else {
oo::class create ::AdvancedRTSLayerFormFactory {
    superclass ::RTSLayerFormFactory
}
}

oo::define ::AdvancedRTSLayerFormFactory {
    method initFields_AdvancedRTSLayerFormFactory {} {
        my jset logUtil {}
        my jset scrollSelectionForm {}
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    

    constructor {label itemArrayFactoryInterface} {
        next
        my initFields_AdvancedRTSLayerFormFactory
        set scrollSelectionForm [::ScrollSelectionForm::getNullScrollSelectionForm]
        try {
            set items [$itemArrayFactoryInterface getItems]
            set scrollSelectionForm [::RTSScrollSelectionFormFactory::getInstance $label $items]
        } on error {e} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget CONSTRUCTOR] $e
        }
        my jset scrollSelectionForm $scrollSelectionForm
    }
    

    method getInstance {rtsLayer} {
        return [my jget scrollSelectionForm]
    }
}

namespace eval ::AdvancedRTSLayerFormFactory {
}



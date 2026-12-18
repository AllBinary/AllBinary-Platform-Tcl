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
# package org.allbinary.logic.visual.theme

if {[info object isa class ::ThemePropertiesView]} {
    oo::define ::ThemePropertiesView superclass ::JObject
} else {
oo::class create ::ThemePropertiesView {
    superclass ::JObject
}
}

oo::define ::ThemePropertiesView {
    method initDefaults_ThemePropertiesView {} {
        my variable themeInterface
        set themeInterface {}
    }
    method initFields_ThemePropertiesView {} {
        
        return
    }
    
    constructor {themeInterface} {
        my initDefaults_ThemePropertiesView
        next
        my jset themeInterface $themeInterface
    }
    

    method toXmlNode {document} {
        set node [::ModDomHelper::createNameValueNodes $document [[::ThemeData::getInstance] jget NAME] [[my jget themeInterface] toHashMap]]
        return $node
    }
}
jregisterclass {org.allbinary.logic.visual.theme.ThemePropertiesView} ::ThemePropertiesView {::DomNodeInterface}

namespace eval ::ThemePropertiesView {
}



#
# AllBinary Open License Version 1
# Copyright (c) 2022 AllBinary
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
# package org.allbinary.graphics.displayable.screen

if {[info object isa class ::AboutPaintableFactory]} {
    oo::define ::AboutPaintableFactory superclass ::JObject
} else {
oo::class create ::AboutPaintableFactory {
    superclass ::JObject
}
}

oo::define ::AboutPaintableFactory {
    method initDefaults_AboutPaintableFactory {} {
        my variable paintableArray
        set paintableArray {}
    }
    method initFields_AboutPaintableFactory {} {
        my jset paintableArray [jarrayfrom [list [::NullPaintable::getInstance]] {ClassOrInterfaceType}]
        return
    }
    
    
    constructor {} {
        my initDefaults_AboutPaintableFactory
        next
        my initFields_AboutPaintableFactory
        set INFO [jarrayfrom [list "Built with the" "AllBinary Platform" [[::StringUtil::getInstance] jget EMPTY_STRING] "Comments or Questions:" "support@allbinary.com"] {ClassOrInterfaceType}]
        set DEVELOPERS [jarrayfrom [list "Developed By:" "Travis Berthelot"] {ClassOrInterfaceType}]
        my jset paintableArray [[::AboutPaintable::getInstance $INFO $DEVELOPERS] getPaintableArrayInstance]
    }
}
jregisterclass {org.allbinary.graphics.displayable.screen.AboutPaintableFactory} ::AboutPaintableFactory

namespace eval ::AboutPaintableFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AboutPaintableFactory new]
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
        return [::AboutPaintableFactory::staticGet_instance]
    }
}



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
# package org.allbinary.input.automation.module.generic.constraints
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ImageComparatorConstraints}

if {[info object isa class ::NoImageComparatorConstraints]} {
    oo::define ::NoImageComparatorConstraints superclass ::ImageComparatorConstraints
} else {
oo::class create ::NoImageComparatorConstraints {
    superclass ::ImageComparatorConstraints
}
}

oo::define ::NoImageComparatorConstraints {
    method initDefaults_NoImageComparatorConstraints {} {
    }
    method initFields_NoImageComparatorConstraints {} {
        return
    }
    
    constructor {} {
        next 1
        my setMaxNonMatchingPixelDeltas [::Integer::staticGet_MAX_VALUE]
    }
    

    method isColorAllowed {frame point color} {
        return true
    }
    

    method isImageValid {bufferedImage} {
        return true
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.constraints.NoImageComparatorConstraints} ::NoImageComparatorConstraints

namespace eval ::NoImageComparatorConstraints {
}



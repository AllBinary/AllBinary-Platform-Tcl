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
# package org.allbinary.business.advertisement.area

if {[info object isa class ::AdvertisementAreaConstraints]} {
    oo::define ::AdvertisementAreaConstraints superclass ::JObject
} else {
oo::class create ::AdvertisementAreaConstraints {
    superclass ::JObject
}
}

oo::define ::AdvertisementAreaConstraints {
    method initDefaults_AdvertisementAreaConstraints {} {
        my variable displayInBrowserContraintsInterface twoDimensionConstraintsInterface
        set displayInBrowserContraintsInterface {}
        set twoDimensionConstraintsInterface {}
    }
    method initFields_AdvertisementAreaConstraints {} {
        
        
        return
    }
    
    constructor {document} {
        my initDefaults_AdvertisementAreaConstraints
        next
        set node [::DomSearchHelper::getNode [[::AdvertisementAreaData::getInstance] jget NAME] [$document getChildNodes]]
        my jset displayInBrowserContraintsInterface [::DisplayInBrowserContraints new $node]
        my jset twoDimensionConstraintsInterface [::TwoDimensionalConstraint new $node]
    }
    

    method setDisplayInBrowserContraints {displayInBrowserContraintsInterface} {
        my jset displayInBrowserContraintsInterface $displayInBrowserContraintsInterface
    }
    
    method getTwoDimensionContraints {args} {
        if {[llength $args] == 1} {
            lassign $args twoDimensionConstraintsInterface
        my jset twoDimensionConstraintsInterface $twoDimensionConstraintsInterface
            return
        }
        if {[llength $args] == 0} {
        return [my jget twoDimensionConstraintsInterface]
            return
        }
        return [next {*}$args]
    }
    

    method getDisplayInBrowserContraints {} {
        return [my jget displayInBrowserContraintsInterface]
    }
    
}
jregisterclass {org.allbinary.business.advertisement.area.AdvertisementAreaConstraints} ::AdvertisementAreaConstraints {::AdvertisementAreaConstraintsInterface}

namespace eval ::AdvertisementAreaConstraints {
}



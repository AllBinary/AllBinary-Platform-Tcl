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
# package org.allbinary.game.midlet
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DemoGameMidlet}

if {[info object isa class ::SpecialDemoGameMidlet]} {
    oo::define ::SpecialDemoGameMidlet superclass ::DemoGameMidlet
} else {
oo::class create ::SpecialDemoGameMidlet {
    superclass ::DemoGameMidlet
}
}

oo::define ::SpecialDemoGameMidlet {
    method initDefaults_SpecialDemoGameMidlet {} {
    }
    method initFields_SpecialDemoGameMidlet {} {
        return
    }
    
    constructor {clientInformationFactory licenseLoadingType demoSetupFactory licenseCheckRunnableFactory} {
        my initDefaults_SpecialDemoGameMidlet
        next $clientInformationFactory
        my initFields_SpecialDemoGameMidlet
    }
    

    method initView {} {
    }
    

    method preInit {} {
        [::LicenseServerInitFileUtil new] init
    }
}
jregisterclass {org.allbinary.game.midlet.SpecialDemoGameMidlet} ::SpecialDemoGameMidlet

namespace eval ::SpecialDemoGameMidlet {
}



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
# package org.allbinary.input.automation.module.generic
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbstractInputAutomationFactory}

if {[info object isa class ::GenericModuleFactory]} {
    oo::define ::GenericModuleFactory superclass ::AbstractInputAutomationFactory
} else {
oo::class create ::GenericModuleFactory {
    superclass ::AbstractInputAutomationFactory
}
}

oo::define ::GenericModuleFactory {
    method initDefaults_GenericModuleFactory {} {
    }
    method initFields_GenericModuleFactory {} {
        return
    }
    
    constructor {} {
        next [::GenericModuleFactory::staticGet_NAME] [::GenericModuleConfigurationJPanel new]
    }
    

    method getInstance {} {
        set genericProfile [[my getConfigurationJPanel] getSelectedGenericProfile]
        set inputAutomationActionInterface [::GenericInputAutomationAction new]
        return [::GenericInputAutomationWorker new $inputAutomationActionInterface $genericProfile [::NoMotionRectangleConstraints new] [::NoImageComparatorConstraints new]]
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.GenericModuleFactory} ::GenericModuleFactory

namespace eval ::GenericModuleFactory {
    variable NAMEValue {}
    variable NAMESet 0
    proc staticGet_NAME {} {
        variable NAMEValue
        variable NAMESet
        if {!$NAMESet} {
            set NAMESet 1
            set NAMEValue [string cat "Generic" [::InputAutomationModuleData::staticGet_MODULE_NAME_END]]
        }
        return $NAMEValue
    }
    proc staticSet_NAME {value} {
        variable NAMEValue
        variable NAMESet
        set NAMESet 1
        set NAMEValue $value
    }
}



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
# package org.allbinary.business.context.configuration

if {[info object isa class ::ContextConfigurationInterfaceFactory]} {
    oo::define ::ContextConfigurationInterfaceFactory superclass ::JObject
} else {
oo::class create ::ContextConfigurationInterfaceFactory {
    superclass ::JObject
}
}

oo::define ::ContextConfigurationInterfaceFactory {
    method initDefaults_ContextConfigurationInterfaceFactory {} {
    }
    method initFields_ContextConfigurationInterfaceFactory {} {
        return
    }
    
    
    constructor {} {
        next
    }
    
    method getInstance {args} {
        if {[llength $args] == 1 && [joverload $args {Document}]} {
            lassign $args document
        set contextConfigurationData [::ContextConfigurationData::getInstance]
        set contextConfigurationNode [::DomSearchHelper::getNode [$contextConfigurationData jget NAME] [$document getChildNodes]]
        return [[::ContextConfigurationView new $contextConfigurationNode] getContextConfigurationInterface]
            return
        }
        if {[llength $args] == 1 && [joverload $args {String}]} {
            lassign $args contextName
        set abPath [::ContextConfigurationPathUtil::getAbPath $contextName]
        set contextConfigurationData [::ContextConfigurationData::getInstance]
        set documentString [[::CryptFileReader new [$contextConfigurationData jget UNCRYPTED_EXTENSION] [$contextConfigurationData jget ENCRYPTED_EXTENSION]] get $abPath]
        set document [::DomDocumentHelper::create $documentString]
        return [my getInstance $document]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory} ::ContextConfigurationInterfaceFactory

namespace eval ::ContextConfigurationInterfaceFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ContextConfigurationInterfaceFactory new]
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
        return [::ContextConfigurationInterfaceFactory::staticGet_instance]
    }
}



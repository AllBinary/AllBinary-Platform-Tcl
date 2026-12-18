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
# package org.allbinary.osgi.service

if {[info object isa class ::InputAutomationServiceConsumer]} {
    oo::define ::InputAutomationServiceConsumer superclass ::JObject
} else {
oo::class create ::InputAutomationServiceConsumer {
    superclass ::JObject
}
}

oo::define ::InputAutomationServiceConsumer {
    method initDefaults_InputAutomationServiceConsumer {} {
        my variable logUtil commonStrings osgiServiceUtil registryName bundleContext osgiServiceVisitorInterface
        set logUtil {}
        set commonStrings {}
        set osgiServiceUtil {}
        set registryName {}
        set bundleContext {}
        set osgiServiceVisitorInterface {}
    }
    method initFields_InputAutomationServiceConsumer {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset osgiServiceUtil [::OSGIServiceUtil::getInstance]
        
        
        
        return
    }
    
    constructor {registryName bundleContext osgiServiceVisitorInterface} {
        my initDefaults_InputAutomationServiceConsumer
        next
        my initFields_InputAutomationServiceConsumer
        my setRegistryName $registryName
        my setBundleContext $bundleContext
        my setOsgiServiceVisitorInterface $osgiServiceVisitorInterface
    }
    

    method process {} {
        my variable logUtil commonStrings
        $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget PROCESS]
        set vector [[my jget osgiServiceUtil] getServicesObjectVector [my getBundleContext] [my getServiceReferences]]
        $logUtil putF [string cat [string cat "Processing " [jstr [$vector size]]] " Services"] [self] [$commonStrings jget PROCESS]
        set size [$vector size]
        set osgiServiceInterface {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set osgiServiceInterface [$vector get $index]
            if {[expr {![[my getOsgiServiceVisitorInterface] visit $osgiServiceInterface]}]} {
                ::error [jexception Exception [string cat "Unable to process service: " [jstr $osgiServiceInterface]]]
            }
        }
    }
    

    method getServiceReferences {} {
        return [[my getBundleContext] getServiceReferences [my getRegistryName] {}]
    }
    

    method getBundleContext {} {
        return [my jget bundleContext]
    }
    

    method setBundleContext {aBundleContext} {
        my jset bundleContext $aBundleContext
    }
    

    method getRegistryName {} {
        return [my jget registryName]
    }
    

    method setRegistryName {registryName} {
        my jset registryName $registryName
    }
    

    method getOsgiServiceVisitorInterface {} {
        return [my jget osgiServiceVisitorInterface]
    }
    

    method setOsgiServiceVisitorInterface {osgiServiceVisitorInterface} {
        my jset osgiServiceVisitorInterface $osgiServiceVisitorInterface
    }
}
jregisterclass {org.allbinary.osgi.service.InputAutomationServiceConsumer} ::InputAutomationServiceConsumer

namespace eval ::InputAutomationServiceConsumer {
}



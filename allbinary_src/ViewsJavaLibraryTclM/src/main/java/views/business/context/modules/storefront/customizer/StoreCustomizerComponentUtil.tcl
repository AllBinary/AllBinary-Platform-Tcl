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
# package views.business.context.modules.storefront.customizer

if {[info object isa class ::StoreCustomizerComponentUtil]} {
    oo::define ::StoreCustomizerComponentUtil superclass ::JObject
} else {
oo::class create ::StoreCustomizerComponentUtil {
    superclass ::JObject
}
}

oo::define ::StoreCustomizerComponentUtil {
    method initDefaults_StoreCustomizerComponentUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_StoreCustomizerComponentUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_StoreCustomizerComponentUtil
        next
        my initFields_StoreCustomizerComponentUtil
    }
    
    method generate {args} {
        if {[llength $args] == 2} {
            lassign $args abeClientInformation transformInfoInterface
        my variable logUtil
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "Generating Modified Views For: " [$transformInfoInterface getName]] [self] "generateModifiedViews()"
        }
        set customizerUtil [::CustomizerUtil::getInstance]
        set allCustomizedViews [$customizerUtil getTransformInfoObjectConfigGroupComponentNodes $transformInfoInterface]
        set size [$allCustomizedViews size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextTransformInfoInterface [$allCustomizedViews get $index]
            set allViewsToBeModified [$customizerUtil getTransformInfoObjectConfigComponentNodesToCustomize $transformInfoInterface $nextTransformInfoInterface]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                $logUtil putF [string cat "View or component that was modified by a Customizer: " [$nextTransformInfoInterface getName]] [self] "generateModifiedViews()"
            }
            my generate $abeClientInformation $transformInfoInterface $allViewsToBeModified
        }
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
            return
        }
        if {[llength $args] == 3} {
            lassign $args abeClientInformation transformInfoInterface allViewsToBeModifiedVector
        set customizerUtil [::CustomizerUtil::getInstance]
        set size [$allViewsToBeModifiedVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set nextTransformInfoInterface [$allViewsToBeModifiedVector get $index]
            set specifiedTransformInfoInterface [$customizerUtil getTransformInfoInterfaceToCustomize $transformInfoInterface $nextTransformInfoInterface]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                [my jget logUtil] putF [string cat "Retrieved: " [$specifiedTransformInfoInterface getName]] [self] "generateModifiedViews()"
            }
            [::TransformGeneratorUtil::getInstance] generate $abeClientInformation $nextTransformInfoInterface $specifiedTransformInfoInterface
        }
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil} ::StoreCustomizerComponentUtil

namespace eval ::StoreCustomizerComponentUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::StoreCustomizerComponentUtil new]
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
        return [::StoreCustomizerComponentUtil::staticGet_instance]
    }
}



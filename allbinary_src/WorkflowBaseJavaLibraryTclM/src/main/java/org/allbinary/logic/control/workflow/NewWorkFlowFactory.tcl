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
# package org.allbinary.logic.control.workflow

if {[info object isa class ::NewWorkFlowFactory]} {
    oo::define ::NewWorkFlowFactory superclass ::JObject
} else {
oo::class create ::NewWorkFlowFactory {
    superclass ::JObject
}
}

oo::define ::NewWorkFlowFactory {
    method initDefaults_NewWorkFlowFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_NewWorkFlowFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_NewWorkFlowFactory
        next
        my initFields_NewWorkFlowFactory
    }
    
    method getInstance {args} {
        if {[llength $args] == 3} {
            lassign $args abeClientInformation hashMap pageContext
        my variable logUtil
        try {
            set className [$hashMap get [::DynamicObjectData::staticGet_NAME]]
            set params [jarray 2 {} {ClassOrInterfaceType}]
            set classes [jarray 2 {} {ClassOrInterfaceType}]
            $classes set 0 [jclassname $hashMap]
            $classes set 1 [[::AbeFactory::getInstance] getClass $abeClientInformation "javax.servlet.jsp.PageContext"]
            $params set 0 $hashMap
            $params set 1 $pageContext
            set anyType [[::AbeFactory::getInstance] getInstance $abeClientInformation $className $classes $params]
            return [::WorkFlowWrapper new $anyType]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [self] "getInstance(HashMap)" $e
            }
            ::error $e
        }
            return
        }
        if {[llength $args] == 2} {
            lassign $args abeClientInformation className
        my variable logUtil
        try {
            set stringUtil [::StringUtil::getInstance]
            if {[expr {[expr {$className ne {}}] && [expr {[jcompareto $className [$stringUtil jget EMPTY_STRING]] != 0}]}]} {
                set anyType [[::AbeFactory::getInstance] getInstance $abeClientInformation $className {} {}]
                return [::WorkFlowWrapper new $anyType]
            } else {
                ::error [jexception Exception "No WorkFlow ClassName"]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET_INSTANCE] $e
            }
            ::error $e
        }
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.logic.control.workflow.NewWorkFlowFactory} ::NewWorkFlowFactory

namespace eval ::NewWorkFlowFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::NewWorkFlowFactory new]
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
        return [::NewWorkFlowFactory::staticGet_instance]
    }
}



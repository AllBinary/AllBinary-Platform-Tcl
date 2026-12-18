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
# package taghelpers.transform.info
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ModifyTable}

if {[info object isa class ::TransformInfoRequestHelper]} {
    oo::define ::TransformInfoRequestHelper superclass ::ModifyTable
} else {
oo::class create ::TransformInfoRequestHelper {
    superclass ::ModifyTable
}
}

oo::define ::TransformInfoRequestHelper {
    method initDefaults_TransformInfoRequestHelper {} {
        my variable logUtil transformInfoInterface
        set logUtil {}
        set transformInfoInterface {}
    }
    method initFields_TransformInfoRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {propertiesHashMap pageContext} {
        my initDefaults_TransformInfoRequestHelper
        next
        my initFields_TransformInfoRequestHelper
        my jset transformInfoInterface [::TransformInfoHttpStoreNoManipulation new $propertiesHashMap $pageContext]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "Updated Successfully"
            set hashMapData [[my jget transformInfoInterface] toHashMap]
            [::TransformInfoEntityBuilder::getInstance] update $hashMapData
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "update()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to update storefronts table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method insert {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "Added TransformInfo Successfully"
            set values [[my jget transformInfoInterface] toVector]
            [::TransformInfoEntityBuilder::getInstance] insert $values
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "insert()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to add storefronts table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "insert()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set success "Delete Successfully"
            [::TransformInfoEntityBuilder::getInstance] delete [[my jget transformInfoInterface] getKey]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "delete()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to delete storefronts table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "delete()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {taghelpers.transform.info.TransformInfoRequestHelper} ::TransformInfoRequestHelper

namespace eval ::TransformInfoRequestHelper {
}



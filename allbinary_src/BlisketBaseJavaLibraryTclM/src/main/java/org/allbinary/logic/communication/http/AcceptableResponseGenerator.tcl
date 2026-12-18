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
# package org.allbinary.logic.communication.http

if {[info object isa class ::AcceptableResponseGenerator]} {
    oo::define ::AcceptableResponseGenerator superclass ::JObject
} else {
oo::class create ::AcceptableResponseGenerator {
    superclass ::JObject
}
}

oo::define ::AcceptableResponseGenerator {
    method initDefaults_AcceptableResponseGenerator {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_AcceptableResponseGenerator {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_AcceptableResponseGenerator
        next
        my initFields_AcceptableResponseGenerator
    }
    

    method get {httpServletRequest} {
        my variable logUtil
        set commonStrings [::CommonStrings::getInstance]
        try {
            set acceptableResponseUtil [::AcceptableResponseUtil::getInstance]
            set acceptable [$httpServletRequest getHeader "accept"]
            set result [$acceptableResponseUtil getTagName 0]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTP]]} {
                $logUtil putF [string cat "Request Type: " $acceptable] [self] [$commonStrings jget GET]
            }
            if {[expr {$acceptable ne {}}]} {
                set size [$acceptableResponseUtil size]
                for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                    if {[expr {[jcompareto $acceptable [$acceptableResponseUtil get $index]] == 0}]} {
                        set result [$acceptableResponseUtil getTagName $index]
                    }
                }
            }
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTP]]} {
                $logUtil putF [string cat "Response Type: " $result] [self] [$commonStrings jget GET]
            }
            return $result
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget HTTPERROR]]} {
                $logUtil put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget GET] $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.communication.http.AcceptableResponseGenerator} ::AcceptableResponseGenerator

namespace eval ::AcceptableResponseGenerator {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AcceptableResponseGenerator new]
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
        return [::AcceptableResponseGenerator::staticGet_instance]
    }
}



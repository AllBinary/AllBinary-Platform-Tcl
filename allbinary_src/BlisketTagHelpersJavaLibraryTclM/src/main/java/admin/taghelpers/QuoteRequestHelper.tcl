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
# package admin.taghelpers
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ModifyTable}

#TWB - Am I missing the correct Quote Request? Probably not
if {[info object isa class ::QuoteRequestHelper]} {
    oo::define ::QuoteRequestHelper superclass ::ModifyTable
} else {
oo::class create ::QuoteRequestHelper {
    superclass ::ModifyTable
}
}

oo::define ::QuoteRequestHelper {
    method initDefaults_QuoteRequestHelper {} {
        my variable logUtil weblisketSession storeFrontInterface quoteRequest
        set logUtil {}
        set weblisketSession {}
        set storeFrontInterface {}
        set quoteRequest {}
    }
    method initFields_QuoteRequestHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        return
    }
    
    constructor {hashMap pageContext} {
        my initDefaults_QuoteRequestHelper
        next
        my initFields_QuoteRequestHelper
        set request [$pageContext getRequest]
        my jset weblisketSession [::WeblisketSession new $hashMap $pageContext]
        my jset quoteRequest [::QuoteRequest new [[my jget weblisketSession] getUserName] $request]
        set storeName [$hashMap get [[::StoreFrontData::getInstance] jget NAME]]
        if {[expr {$storeName ne {}}]} {
            my jset storeFrontInterface [::StoreFrontFactory::getInstance $storeName]
        }
    }
    

    method isValid {} {
        return [[my jget quoteRequest] isValid]
    }
    

    method validationInfo {} {
        return [[my jget quoteRequest] validationInfo]
    }
    
    method insert {args} {
        if {[llength $args] == 0} {
        my variable logUtil
        try {
            set values [[my jget quoteRequest] toVector]
            [[::QuoteRequestEntityFactory::getInstance] getQuoteRequestEntityInstance] insert $values
            set success "New QuoteRequest Successfully added to the QuoteRequest Table"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "add()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to add QuoteRequest"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "add()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method update {args} {
        if {[llength $args] == 0} {
        my variable logUtil quoteRequest
        try {
            set values [$quoteRequest toHashMap]
            [[::QuoteRequestEntityFactory::getInstance] getQuoteRequestEntityInstance] update [$quoteRequest getUserName] $values
            set success "New QuoteRequest Successfully updated"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGS]]} {
                $logUtil putF $success [self] "update()"
            }
            return $success
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error "Failed to update QuoteRequest"
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                $logUtil put [[my jget commonStrings] jget EXCEPTION] [self] "update()" $e
            }
            return $error
        }
            return
        }
        return [next {*}$args]
    }
    
    method delete {args} {
        if {[llength $args] == 0} {
        return [[my jget commonStrings] jget NOT_IMPLEMENTED]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {admin.taghelpers.QuoteRequestHelper} ::QuoteRequestHelper

namespace eval ::QuoteRequestHelper {
}



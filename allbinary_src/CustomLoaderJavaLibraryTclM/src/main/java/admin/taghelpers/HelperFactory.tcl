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

if {[info object isa class ::HelperFactory]} {
    oo::define ::HelperFactory superclass ::JObject
} else {
oo::class create ::HelperFactory {
    superclass ::JObject
}
}

oo::define ::HelperFactory {
    method initDefaults_HelperFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_HelperFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {} {
        my initDefaults_HelperFactory
        next
        my initFields_HelperFactory
    }
    
    
    
    
}
jregisterclass {admin.taghelpers.HelperFactory} ::HelperFactory

namespace eval ::HelperFactory {
    proc getInstance {args} {
        if {[llength $args] == 5 && [joverload $args {AbeClientInformationInterface String String HashMap HttpServletRequest}]} {return [getInstance_overload0 {*}$args]}
        if {[llength $args] == 5 && [joverload $args {AbeClientInformationInterface String String HashMap PageContext}]} {return [getInstance_overload1 {*}$args]}
        if {[llength $args] == 6} {return [getInstance_overload2 {*}$args]}
        if {[llength $args] == 3} {return [getInstance_overload3 {*}$args]}
        if {[llength $args] ni {5 5 6 3}} {::error [jexception NoSuchMethodError "getInstance with [llength $args] arguments"]}
        ::error "No matching overload for getInstance"
    }
    proc getInstance_overload0 {abeClientInformation factoryName className hashMap httpServletRequest} {
        set logUtil [::LogUtil::getInstance]
        try {
            set params [jarray 2 {} {ClassOrInterfaceType}]
            set classes [jarray 2 {} {ClassOrInterfaceType}]
            set abeFactory [::AbeFactory::getInstance]
            $classes set 0 [jclassname $hashMap]
            $classes set 1 [$abeFactory getClass $abeClientInformation "javax.servlet.http.HttpServletRequest"]
            $params set 0 $hashMap
            $params set 1 $httpServletRequest
            set anyType [$abeFactory getInstance $abeClientInformation $className $classes $params]
            return $anyType
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set error [string cat [string cat [string cat "Failed To Get Instance Args: HashMap=" [jstr $hashMap]] " HttpServletRequest="] [jstr $httpServletRequest]]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                $logUtil put $error [string cat $factoryName "->HelperFactory"] "getInstance(String, String, HashMap, PageContext)" $e
            }
            ::error $e
        }
    }
    proc getInstance_overload1 {abeClientInformation factoryName className hashMap pageContext} {
        set logUtil [::LogUtil::getInstance]
        try {
            set params [jarray 2 {} {ClassOrInterfaceType}]
            set classes [jarray 2 {} {ClassOrInterfaceType}]
            set abeFactory [::AbeFactory::getInstance]
            $classes set 0 [jclassname $hashMap]
            $classes set 1 [$abeFactory getClass $abeClientInformation "javax.servlet.jsp.PageContext"]
            $params set 0 $hashMap
            $params set 1 $pageContext
            set anyType [$abeFactory getInstance $abeClientInformation $className $classes $params]
            return $anyType
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                set error [string cat [string cat [string cat "Failed To Get Instance Args: HashMap=" [jstr $hashMap]] " PageContext="] [jstr $pageContext]]
                $logUtil put $error [string cat $factoryName "->HelperFactory"] "getInstance(String, String, HashMap, PageContext)" $e
            }
            ::error $e
        }
    }
    proc getInstance_overload2 {abeClientInformation factoryName className hashMap specialhashMap pageContext} {
        set logUtil [::LogUtil::getInstance]
        try {
            set params [jarray 3 {} {ClassOrInterfaceType}]
            set classes [jarray 3 {} {ClassOrInterfaceType}]
            set abeFactory [::AbeFactory::getInstance]
            $classes set 0 [jclassname $hashMap]
            $classes set 1 [jclassname $specialhashMap]
            $classes set 2 [$abeFactory getClass $abeClientInformation "javax.servlet.jsp.PageContext"]
            $params set 0 $hashMap
            $params set 1 $specialhashMap
            $params set 2 $pageContext
            set anyType [$abeFactory getInstance $abeClientInformation $className $classes $params]
            return $anyType
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                set error [string cat [string cat [string cat "Failed To Get Instance Args: HashMap=" [jstr $hashMap]] " PageContext="] [jstr $pageContext]]
                $logUtil put $error [string cat $factoryName "->HelperFactory"] "getInstance(String, String, HashMap, PageContext)" $e
            }
            ::error $e
        }
    }
    proc getInstance_overload3 {abeClientInformation factoryName className} {
        set logUtil [::LogUtil::getInstance]
        try {
            set anyType [[::AbeFactory::getInstance] getInstance $abeClientInformation $className]
            return $anyType
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORYERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [string cat $factoryName "->HelperFactory"] "getInstance(String, String, HashMap, PageContext)" $e
            }
            ::error $e
        }
    }
}



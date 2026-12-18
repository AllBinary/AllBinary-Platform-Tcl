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

if {[info object isa class ::MultipartRequestParamForwardHelper]} {
    oo::define ::MultipartRequestParamForwardHelper superclass ::JObject
} else {
oo::class create ::MultipartRequestParamForwardHelper {
    superclass ::JObject
}
}

oo::define ::MultipartRequestParamForwardHelper {
    method initDefaults_MultipartRequestParamForwardHelper {} {
        my variable logUtil pageContext requestMapInterface page command paramVector
        set logUtil {}
        set pageContext {}
        set requestMapInterface {}
        set page {}
        set command {}
        set paramVector {}
    }
    method initFields_MultipartRequestParamForwardHelper {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        return
    }
    
    constructor {parentHelperTag page command paramVector pageContext} {
        my initDefaults_MultipartRequestParamForwardHelper
        next
        my initFields_MultipartRequestParamForwardHelper
        my jset pageContext $pageContext
        my jset page $page
        my jset command $command
        my jset paramVector $paramVector
        my jset requestMapInterface [[::InventoryItemViewParentTagHelper::getInstance] getRequestMapInterface $parentHelperTag]
    }
    

    method forward {} {
        try {
            if {[my shouldForward]} {
                set params [my getParams]
                set stringBuffer [::StringMaker new]
                $stringBuffer append [my jget page]
                $stringBuffer append $params
                [my jget pageContext] forward [jstr $stringBuffer]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] "forward()" $e
            }
        }
    }
    

    method getParams {} {
        my variable paramVector
        set commonSeps [::CommonSeps::getInstance]
        set AMP [$commonSeps jget AMPERSAND]
        set QUESTION [$commonSeps jget QUESTION]
        set EQUALS [$commonSeps jget EQUALS]
        set hashMap [[my jget requestMapInterface] getRequestHashMap]
        set stringBuffer [::StringMaker new]
        set size [$paramVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set key [$paramVector get $index]
            set value [$hashMap get $key]
            if {[expr {$index != 0}]} {
                $stringBuffer append $AMP
            } else {
                $stringBuffer append $QUESTION
            }
            $stringBuffer append $key
            $stringBuffer append $EQUALS
            $stringBuffer append $value
        }
        return [jstr $stringBuffer]
    }
    

    method shouldForward {} {
        my variable command
        set hashMap [[my jget requestMapInterface] getRequestHashMap]
        set requestCommand [$hashMap get [::GLOBALS2::staticGet_ADMINCOMMAND]]
        if {[expr {[[::StringValidationUtil::getInstance] isEmpty $command] || [expr {[expr {![[::StringValidationUtil::getInstance] isEmpty $requestCommand]}] && [expr {[jcompareto $command $requestCommand] == 0}]}]}]} {
            return true
        }
        return false
    }
}
jregisterclass {admin.taghelpers.MultipartRequestParamForwardHelper} ::MultipartRequestParamForwardHelper

namespace eval ::MultipartRequestParamForwardHelper {
}



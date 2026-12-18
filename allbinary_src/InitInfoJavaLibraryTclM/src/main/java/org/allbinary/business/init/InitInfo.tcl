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
# package org.allbinary.business.init

if {[info object isa class ::InitInfo]} {
    oo::define ::InitInfo superclass ::JObject
} else {
oo::class create ::InitInfo {
    superclass ::JObject
}
}

oo::define ::InitInfo {
    method initDefaults_InitInfo {} {
        my variable TESTING MAINPATH TESTHTMLPATH testing mainPath testHtmlPath hasRead
        set TESTING {}
        set MAINPATH {}
        set TESTHTMLPATH {}
        set testing {}
        set mainPath {}
        set testHtmlPath {}
        set hasRead false
    }
    method initFields_InitInfo {} {
        my jset TESTING "TESTING"
        my jset MAINPATH "MAINPATH"
        my jset TESTHTMLPATH "TESTHTMLPATH"
        my jset testing {}
        my jset mainPath {}
        my jset testHtmlPath {}
        my jset hasRead false
        return
    }
    
    
    constructor {} {
        my initDefaults_InitInfo
        next
        my initFields_InitInfo
    }
    
    method set {args} {
        if {[llength $args] == 0} {
        try {
            set initInfoEntity [::InitInfoEntity new]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADER]]} {
                ::PreLogUtil::put "created entity" "InitInfo" "set()"
            }
            if {[expr {![$initInfoEntity is]}]} {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADER]]} {
                    ::PreLogUtil::put "adding" "InitInfo" "set()"
                }
                $initInfoEntity add
            } else {
                if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADER]]} {
                    ::PreLogUtil::put "update" "InitInfo" "set()"
                }
                $initInfoEntity update
            }
            my jset hasRead false
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                ::PreLogUtil::putOE "error" "InitInfo" "set()" $e
            }
        }
            return
        }
        if {[llength $args] == 1} {
            lassign $args hashMap
        try {
            my jset testing [$hashMap get [my jget TESTING]]
            my jset mainPath [::AbPath new [$hashMap get [my jget MAINPATH]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
            my jset testHtmlPath [::AbPath new [$hashMap get [my jget TESTHTMLPATH]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                ::PreLogUtil::putOE "error" "InitInfo" "set()" $e
            }
        }
            return
        }
        return [next {*}$args]
    }
    
    

    method get {} {
        try {
            my jset testing {}
            my jset mainPath {}
            my jset testHtmlPath {}
            set initInfoEntity [::InitInfoEntity new]
            $initInfoEntity get
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                ::PreLogUtil::putOE "error" "InitInfo" "set()" $e
            }
            return
        }
    }
    

    method setHasRead {value} {
        my jset hasRead $value
    }
    

    method updateIfNeeded {} {
        my variable hasRead
        try {
            if {[expr {!$hasRead}]} {
                my jset hasRead true
                my get
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                ::PreLogUtil::putOE "error" "InitInfo" "updateIfNeeded()" $e
            }
            return
        }
    }
    

    method isTesting {} {
        try {
            my updateIfNeeded
            return [[::BooleanUtil::getInstance] getFromString [my jget testing]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                ::PreLogUtil::putOE "error" "InitInfo" "updateIfNeeded()" $e
            }
            return false
        }
    }
    

    method getTesting {} {
        my updateIfNeeded
        return [my jget testing]
    }
    

    method getTestHtmlPath {} {
        my variable testHtmlPath
        my updateIfNeeded
        if {[expr {$testHtmlPath ne {}}]} {
            return [jstr $testHtmlPath]
        } else {
            return {}
        }
    }
    

    method getMainPath {} {
        my variable mainPath
        my updateIfNeeded
        if {[expr {$mainPath ne {}}]} {
            return [jstr $mainPath]
        } else {
            return {}
        }
    }
    

    method setTesting {value} {
        my jset testing $value
    }
    

    method setTestHtmlPath {value} {
        my jset testHtmlPath $value
    }
    

    method setMainPath {value} {
        my jset mainPath $value
    }
    

    method isMainPathValid {abPath} {
        return true
    }
    

    method isTestHtmlPathValid {abPath} {
        return true
    }
    

    method isTestingValid {testing} {
        return [[::BooleanUtil::getInstance] isStringBoolean $testing]
    }
    

    method toHashMap {} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [my jget TESTING] [my getTesting]
        $hashMap put [my jget MAINPATH] [my getMainPath]
        $hashMap put [my jget TESTHTMLPATH] [my getTestHtmlPath]
        return $hashMap
    }
}
jregisterclass {org.allbinary.business.init.InitInfo} ::InitInfo

namespace eval ::InitInfo {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::InitInfo new]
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
        return [::InitInfo::staticGet_instance]
    }
}



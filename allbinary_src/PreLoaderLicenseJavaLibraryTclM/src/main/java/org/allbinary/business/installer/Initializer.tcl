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
# package org.allbinary.business.installer

if {[info object isa class ::Initializer]} {
    oo::define ::Initializer superclass ::JObject
} else {
oo::class create ::Initializer {
    superclass ::JObject
}
}

oo::define ::Initializer {
    method initDefaults_Initializer {} {
        my variable logUtil userJdbcDriver userName userUserName userPassword userSchema userServer userPort historyJdbcDriver historyName historyUserName historyPassword historySchema historyServer historyPort logJdbcDriver logName logUserName logPassword logSchema logServer logPort inventoryJdbcDriver inventoryName inventoryUserName inventoryPassword inventorySchema inventoryServer inventoryPort staticPagesJdbcDriver staticPagesName staticPagesUserName staticPagesPassword staticPagesSchema staticPagesServer staticPagesPort
        set logUtil {}
        set userJdbcDriver {}
        set userName {}
        set userUserName {}
        set userPassword {}
        set userSchema {}
        set userServer {}
        set userPort {}
        set historyJdbcDriver {}
        set historyName {}
        set historyUserName {}
        set historyPassword {}
        set historySchema {}
        set historyServer {}
        set historyPort {}
        set logJdbcDriver {}
        set logName {}
        set logUserName {}
        set logPassword {}
        set logSchema {}
        set logServer {}
        set logPort {}
        set inventoryJdbcDriver {}
        set inventoryName {}
        set inventoryUserName {}
        set inventoryPassword {}
        set inventorySchema {}
        set inventoryServer {}
        set inventoryPort {}
        set staticPagesJdbcDriver {}
        set staticPagesName {}
        set staticPagesUserName {}
        set staticPagesPassword {}
        set staticPagesSchema {}
        set staticPagesServer {}
        set staticPagesPort {}
    }
    method initFields_Initializer {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_Initializer
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Map}]} {
                lassign $jctorArgs map
                lappend jctorCalls [list jctor_Initializer_1 {*}$jctorArgs]
                next 
                my initFields_Initializer
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs initHashMap
                lappend jctorCalls [list jctor_Initializer_2 {*}$jctorArgs]
                next 
                my initFields_Initializer
                break
            }
            ::error "No matching Initializer constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_Initializer_1 {map} {
        set stringBuffer [::StringMaker new]
        set hashMap [[::StdUtil::getInstance] createHashMap]
        set keys [$map keySet]
        set keyArray [$keys toArray]
        set size [$keyArray length]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set key [$keyArray get $index]
            set values [$map get $key]
            $hashMap put [jstringfrom $key] [jstringfrom [$values get 0]]
            $stringBuffer delete 0 [$stringBuffer length]
            $stringBuffer append "key: "
            $stringBuffer append $key
            $stringBuffer append " Value: "
            $stringBuffer append [$values get 0]
            [my jget logUtil] putF [jstr $stringBuffer] [self] "getFormData()"
        }
        my getFormData $hashMap
    }
    
    method jctor_Initializer_2 {initHashMap} {
        my getFormData $initHashMap
    }
    

    method getFormData {hashMap} {
        try {
            set initializerData [::InitializerData::getInstance]
            my jset userJdbcDriver [$hashMap get [$initializerData jget CUSTOMERJDBCDRIVER]]
            my jset userName [$hashMap get [$initializerData jget CUSTOMERNAME]]
            my jset userUserName [$hashMap get [$initializerData jget CUSTOMERUSERNAME]]
            my jset userPassword [$hashMap get [$initializerData jget CUSTOMERPASSWORD]]
            my jset userSchema [$hashMap get [$initializerData jget CUSTOMERSCHEMA]]
            my jset userServer [$hashMap get [$initializerData jget CUSTOMERSERVER]]
            my jset userPort [$hashMap get [$initializerData jget CUSTOMERPORT]]
            my jset historyJdbcDriver [$hashMap get [$initializerData jget HISTORYJDBCDRIVER]]
            my jset historyName [$hashMap get [$initializerData jget HISTORYNAME]]
            my jset historyUserName [$hashMap get [$initializerData jget HISTORYUSERNAME]]
            my jset historyPassword [$hashMap get [$initializerData jget HISTORYPASSWORD]]
            my jset historySchema [$hashMap get [$initializerData jget HISTORYSCHEMA]]
            my jset historyServer [$hashMap get [$initializerData jget HISTORYSERVER]]
            my jset historyPort [$hashMap get [$initializerData jget HISTORYPORT]]
            my jset logJdbcDriver [$hashMap get [$initializerData jget LOGJDBCDRIVER]]
            my jset logName [$hashMap get [$initializerData jget LOGNAME]]
            my jset logUserName [$hashMap get [$initializerData jget LOGUSERNAME]]
            my jset logPassword [$hashMap get [$initializerData jget LOGPASSWORD]]
            my jset logSchema [$hashMap get [$initializerData jget LOGSCHEMA]]
            my jset logServer [$hashMap get [$initializerData jget LOGSERVER]]
            my jset logPort [$hashMap get [$initializerData jget LOGPORT]]
            my jset inventoryJdbcDriver [$hashMap get [$initializerData jget INVENTORYJDBCDRIVER]]
            my jset inventoryName [$hashMap get [$initializerData jget INVENTORYNAME]]
            my jset inventoryUserName [$hashMap get [$initializerData jget INVENTORYUSERNAME]]
            my jset inventoryPassword [$hashMap get [$initializerData jget INVENTORYPASSWORD]]
            my jset inventorySchema [$hashMap get [$initializerData jget INVENTORYSCHEMA]]
            my jset inventoryServer [$hashMap get [$initializerData jget INVENTORYSERVER]]
            my jset inventoryPort [$hashMap get [$initializerData jget INVENTORYPORT]]
            my jset staticPagesJdbcDriver [$hashMap get [$initializerData jget STATICPAGESJDBCDRIVER]]
            my jset staticPagesName [$hashMap get [$initializerData jget STATICPAGESNAME]]
            my jset staticPagesUserName [$hashMap get [$initializerData jget STATICPAGESUSERNAME]]
            my jset staticPagesPassword [$hashMap get [$initializerData jget STATICPAGESPASSWORD]]
            my jset staticPagesSchema [$hashMap get [$initializerData jget STATICPAGESSCHEMA]]
            my jset staticPagesServer [$hashMap get [$initializerData jget STATICPAGESSERVER]]
            my jset staticPagesPort [$hashMap get [$initializerData jget STATICPAGESPORT]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put "Unable to get form data" [self] "getFormData()" $e
        }
    }
    

    method isJdbcDriverValid {jdbcDriverClassPathString} {
        try {
            [::Class::forName $jdbcDriverClassPathString] newInstance
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget PRELOADERERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put [$commonStrings jget EXCEPTION] [self] [$commonStrings jget IS_VALID] $e
            }
            return false
        }
    }
    

    method isValid {} {
        set isValid true
        if {[expr {![my isJdbcDriverValid [my jget userJdbcDriver]]}]} {
            set isValid false
        }
        set stringValidationUtil [::StringValidationUtil::getInstance]
        if {[expr {![$stringValidationUtil isValidRequired [my jget userName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAXDB]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget userUserName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAX]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget userPassword] [::Initializer::staticGet_MINPASSWORD] [::Initializer::staticGet_MAX]]}]} {
            set isValid false
        }
        if {[expr {![my isJdbcDriverValid [my jget historyJdbcDriver]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget historyName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAXDB]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget historyUserName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAX]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget historyPassword] [::Initializer::staticGet_MINPASSWORD] [::Initializer::staticGet_MAX]]}]} {
            set isValid false
        }
        if {[expr {![my isJdbcDriverValid [my jget logJdbcDriver]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget logName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAXDB]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget logUserName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAX]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget logPassword] [::Initializer::staticGet_MINPASSWORD] [::Initializer::staticGet_MAX]]}]} {
            set isValid false
        }
        if {[expr {![my isJdbcDriverValid [my jget inventoryJdbcDriver]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget inventoryName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAXDB]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget inventoryUserName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAX]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget inventoryPassword] [::Initializer::staticGet_MINPASSWORD] [::Initializer::staticGet_MAX]]}]} {
            set isValid false
        }
        if {[expr {![my isJdbcDriverValid [my jget staticPagesJdbcDriver]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget staticPagesName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAXDB]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget staticPagesUserName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAX]]}]} {
            set isValid false
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget staticPagesPassword] [::Initializer::staticGet_MINPASSWORD] [::Initializer::staticGet_MAX]]}]} {
            set isValid false
        }
        return $isValid
    }
    

    method getJdbcDriverValidationInfo {jdbcDriver} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "The JDBC driver ("
        $stringBuffer append $jdbcDriver
        $stringBuffer append ") you have provided is not valid.<br/>"
        return [jstr $stringBuffer]
    }
    

    method getJdbcDriverSolutionInfo {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>"
        $stringBuffer append "1. A JDBC driver you specified is not in your classpath.<br/>"
        $stringBuffer append "Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>"
        $stringBuffer append "Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>"
        $stringBuffer append "Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>"
        $stringBuffer append "2. The JDBC driver you specified does not exit.<br/>"
        $stringBuffer append "Solution: Get a JDBC driver. <br/>"
        $stringBuffer append "3. The JDBC driver you specified is not valid.<br/>"
        $stringBuffer append "Solution: Use a valid JDBC driver.<p/>"
        return [jstr $stringBuffer]
    }
    

    method getInvalidInfo {} {
        my variable userJdbcDriver historyJdbcDriver logJdbcDriver inventoryJdbcDriver staticPagesJdbcDriver
        set isJdbcDriversValid true
        set stringBuffer [::StringMaker new]
        if {[expr {![my isJdbcDriverValid $userJdbcDriver]}]} {
            set isJdbcDriversValid false
            $stringBuffer append [my getJdbcDriverValidationInfo $userJdbcDriver]
        }
        set stringValidationUtil [::StringValidationUtil::getInstance]
        if {[expr {![$stringValidationUtil isValidRequired [my jget userName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAXDB]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "User db name should be < " [jstr [::Initializer::staticGet_MAXDB]]] " and > "] [jstr [::Initializer::staticGet_MIN]]] " characters in length.<br />"]
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget userUserName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAX]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "User db username should be < " [jstr [::Initializer::staticGet_MAX]]] " and > "] [jstr [::Initializer::staticGet_MIN]]] " characters in length.<br />"]
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget userPassword] [::Initializer::staticGet_MINPASSWORD] [::Initializer::staticGet_MAX]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "User DB password should be < " [jstr [::Initializer::staticGet_MAX]]] " and > "] [jstr [::Initializer::staticGet_MINPASSWORD]]] " characters in length.<br />"]
        }
        if {[expr {![my isJdbcDriverValid $historyJdbcDriver]}]} {
            set isJdbcDriversValid false
            $stringBuffer append [my getJdbcDriverValidationInfo $historyJdbcDriver]
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget historyName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAXDB]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "History db should be < " [jstr [::Initializer::staticGet_MAXDB]]] " and > "] [jstr [::Initializer::staticGet_MIN]]] " characters in length.<br />"]
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget historyUserName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAX]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "History db username should be < " [jstr [::Initializer::staticGet_MAX]]] " and > "] [jstr [::Initializer::staticGet_MIN]]] " characters in length.<br />"]
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget historyPassword] [::Initializer::staticGet_MINPASSWORD] [::Initializer::staticGet_MAX]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "History db password should be < " [jstr [::Initializer::staticGet_MAX]]] " and > "] [jstr [::Initializer::staticGet_MINPASSWORD]]] " characters in length.<br />"]
        }
        if {[expr {![my isJdbcDriverValid $logJdbcDriver]}]} {
            set isJdbcDriversValid false
            $stringBuffer append [my getJdbcDriverValidationInfo $logJdbcDriver]
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget logName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAXDB]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "Log db should be < " [jstr [::Initializer::staticGet_MAXDB]]] " and > "] [jstr [::Initializer::staticGet_MIN]]] " characters in length.<br />"]
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget logUserName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAX]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "Log db username should be < " [jstr [::Initializer::staticGet_MAX]]] " and > "] [jstr [::Initializer::staticGet_MIN]]] " characters in length.<br />"]
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget logPassword] [::Initializer::staticGet_MINPASSWORD] [::Initializer::staticGet_MAX]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "Log db password should be < " [jstr [::Initializer::staticGet_MAX]]] " and > "] [jstr [::Initializer::staticGet_MINPASSWORD]]] " characters in length.<br />"]
        }
        if {[expr {![my isJdbcDriverValid $inventoryJdbcDriver]}]} {
            set isJdbcDriversValid false
            $stringBuffer append [my getJdbcDriverValidationInfo $inventoryJdbcDriver]
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget inventoryName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAXDB]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "Inventory db should be < " [jstr [::Initializer::staticGet_MAXDB]]] " and > "] [jstr [::Initializer::staticGet_MIN]]] " characters in length.<br />"]
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget inventoryUserName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAX]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "Inventory db username should be < " [jstr [::Initializer::staticGet_MAX]]] " and > "] [jstr [::Initializer::staticGet_MIN]]] " characters in length.<br />"]
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget inventoryPassword] [::Initializer::staticGet_MINPASSWORD] [::Initializer::staticGet_MAX]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "Inventory DB password should be < " [jstr [::Initializer::staticGet_MAX]]] " and > "] [jstr [::Initializer::staticGet_MINPASSWORD]]] " characters in length.<br />"]
        }
        if {[expr {![my isJdbcDriverValid $staticPagesJdbcDriver]}]} {
            set isJdbcDriversValid false
            $stringBuffer append [my getJdbcDriverValidationInfo $staticPagesJdbcDriver]
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget staticPagesName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAXDB]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "Static Pages db should be < " [jstr [::Initializer::staticGet_MAXDB]]] " and > "] [jstr [::Initializer::staticGet_MIN]]] " characters in length.<br />"]
        }
        if {[expr {![$stringValidationUtil isValidRequired [my jget staticPagesUserName] [::Initializer::staticGet_MIN] [::Initializer::staticGet_MAX]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "Static Pages db username should be < " [jstr [::Initializer::staticGet_MAX]]] " and > "] [jstr [::Initializer::staticGet_MIN]]] " characters in length.<br />"]
        }
        if {[expr {![$stringValidationUtil isValidNotRequired [my jget staticPagesPassword] [::Initializer::staticGet_MINPASSWORD] [::Initializer::staticGet_MAX]]}]} {
            $stringBuffer append [string cat [string cat [string cat [string cat "Static Pages DB password should be < " [jstr [::Initializer::staticGet_MAX]]] " and > "] [jstr [::Initializer::staticGet_MINPASSWORD]]] " characters in length.<br />"]
        }
        if {[expr {!$isJdbcDriversValid}]} {
            $stringBuffer append [my getJdbcDriverSolutionInfo]
        }
        return [jstr $stringBuffer]
    }
    

    method set {} {
        my variable logUtil
        $logUtil putF "Creating DB connection files" [self] "set()"
        set userDbInitInfo [::UserDbInitInfo new false]
        $userDbInitInfo setJdbcDriver [my jget userJdbcDriver]
        $userDbInitInfo setName [my jget userName]
        $userDbInitInfo setUserName [my jget userUserName]
        $userDbInitInfo setPassword [my jget userPassword]
        $userDbInitInfo setSchema [my jget userSchema]
        $userDbInitInfo setServer [my jget userServer]
        $userDbInitInfo setPort [my jget userPort]
        $userDbInitInfo setHasRead true
        $userDbInitInfo write
        set historyDbInitInfo [::HistoryDbInitInfo new false]
        $historyDbInitInfo setJdbcDriver [my jget historyJdbcDriver]
        $historyDbInitInfo setName [my jget historyName]
        $historyDbInitInfo setUserName [my jget historyUserName]
        $historyDbInitInfo setPassword [my jget historyPassword]
        $historyDbInitInfo setSchema [my jget historySchema]
        $historyDbInitInfo setServer [my jget historyServer]
        $historyDbInitInfo setPort [my jget historyPort]
        $historyDbInitInfo setHasRead true
        $historyDbInitInfo write
        set logDbInitInfo [::LogDbInitInfo new false]
        $logDbInitInfo setJdbcDriver [my jget logJdbcDriver]
        $logDbInitInfo setName [my jget logName]
        $logDbInitInfo setUserName [my jget logUserName]
        $logDbInitInfo setPassword [my jget logPassword]
        $logDbInitInfo setSchema [my jget logSchema]
        $logDbInitInfo setServer [my jget logServer]
        $logDbInitInfo setPort [my jget logPort]
        $logDbInitInfo setHasRead true
        $logDbInitInfo write
        set staticPagesDbInitInfo [::StaticPagesDbInitInfo new false]
        $staticPagesDbInitInfo setJdbcDriver [my jget staticPagesJdbcDriver]
        $staticPagesDbInitInfo setName [my jget staticPagesName]
        $staticPagesDbInitInfo setUserName [my jget staticPagesUserName]
        $staticPagesDbInitInfo setPassword [my jget staticPagesPassword]
        $staticPagesDbInitInfo setSchema [my jget staticPagesSchema]
        $staticPagesDbInitInfo setServer [my jget staticPagesServer]
        $staticPagesDbInitInfo setPort [my jget staticPagesPort]
        $staticPagesDbInitInfo setHasRead true
        $staticPagesDbInitInfo write
        set inventoryDbInitInfo [::InventoryDbInitInfo new false]
        $inventoryDbInitInfo setJdbcDriver [my jget inventoryJdbcDriver]
        $inventoryDbInitInfo setName [my jget inventoryName]
        $inventoryDbInitInfo setUserName [my jget inventoryUserName]
        $inventoryDbInitInfo setPassword [my jget inventoryPassword]
        $inventoryDbInitInfo setSchema [my jget inventorySchema]
        $inventoryDbInitInfo setServer [my jget inventoryServer]
        $inventoryDbInitInfo setPort [my jget inventoryPort]
        $inventoryDbInitInfo setHasRead true
        $inventoryDbInitInfo write
        $logUtil putF "Created DB connection files" [self] "set()"
    }
}
jregisterclass {org.allbinary.business.installer.Initializer} ::Initializer

namespace eval ::Initializer {
    variable MAXDBValue {}
    variable MAXDBSet 0
    proc staticGet_MAXDB {} {
        variable MAXDBValue
        variable MAXDBSet
        if {!$MAXDBSet} {
            set MAXDBSet 1
            set MAXDBValue 30
        }
        return $MAXDBValue
    }
    proc staticSet_MAXDB {value} {
        variable MAXDBValue
        variable MAXDBSet
        set MAXDBSet 1
        set MAXDBValue $value
    }
    variable MAXValue {}
    variable MAXSet 0
    proc staticGet_MAX {} {
        variable MAXValue
        variable MAXSet
        if {!$MAXSet} {
            set MAXSet 1
            set MAXValue 16
        }
        return $MAXValue
    }
    proc staticSet_MAX {value} {
        variable MAXValue
        variable MAXSet
        set MAXSet 1
        set MAXValue $value
    }
    variable MINValue {}
    variable MINSet 0
    proc staticGet_MIN {} {
        variable MINValue
        variable MINSet
        if {!$MINSet} {
            set MINSet 1
            set MINValue 4
        }
        return $MINValue
    }
    proc staticSet_MIN {value} {
        variable MINValue
        variable MINSet
        set MINSet 1
        set MINValue $value
    }
    variable MINPASSWORDValue {}
    variable MINPASSWORDSet 0
    proc staticGet_MINPASSWORD {} {
        variable MINPASSWORDValue
        variable MINPASSWORDSet
        if {!$MINPASSWORDSet} {
            set MINPASSWORDSet 1
            set MINPASSWORDValue 0
        }
        return $MINPASSWORDValue
    }
    proc staticSet_MINPASSWORD {value} {
        variable MINPASSWORDValue
        variable MINPASSWORDSet
        set MINPASSWORDSet 1
        set MINPASSWORDValue $value
    }
}



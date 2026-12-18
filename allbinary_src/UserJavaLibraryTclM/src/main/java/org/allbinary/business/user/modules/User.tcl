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
# package org.allbinary.business.user.modules

if {[info object isa class ::User]} {
    oo::define ::User superclass ::JObject
} else {
oo::class create ::User {
    superclass ::JObject
}
}

oo::define ::User {
    method initDefaults_User {} {
        my variable logUtil userName prefixName firstName lastName middleName suffixName company positionAtCompany mainEmail secondaryEmail homePhone cellPhone workPhone otherContact electronicDevice fax role encryption secret password enable permissions userConfigurationInterface
        set logUtil {}
        set userName {}
        set prefixName {}
        set firstName {}
        set lastName {}
        set middleName {}
        set suffixName {}
        set company {}
        set positionAtCompany {}
        set mainEmail {}
        set secondaryEmail {}
        set homePhone {}
        set cellPhone {}
        set workPhone {}
        set otherContact {}
        set electronicDevice {}
        set fax {}
        set role {}
        set encryption {}
        set secret {}
        set password {}
        set enable {}
        set permissions {}
        set userConfigurationInterface {}
    }
    method initFields_User {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_User
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 0} {
                lappend jctorCalls [list jctor_User_1 {*}$jctorArgs]
                next 
                my initFields_User
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HttpServletRequest}]} {
                lassign $jctorArgs request
                lappend jctorCalls [list jctor_User_2 {*}$jctorArgs]
                next 
                my initFields_User
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs userHashMap
                lappend jctorCalls [list jctor_User_3 {*}$jctorArgs]
                next 
                my initFields_User
                break
            }
            ::error "No matching User constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_User_1 {} {
        my jset userConfigurationInterface [::UserConfigurationInterfaceFactory::getInstance]
        my jset password [::Password new [[::StringUtil::getInstance] jget EMPTY_STRING]]
    }
    
    method jctor_User_2 {request} {
        my getFormData [[::RequestParams new $request] toHashMap]
        my jset userConfigurationInterface [::UserConfigurationInterfaceFactory::getInstance [my getRole]]
    }
    
    method jctor_User_3 {userHashMap} {
        my getFormData $userHashMap
        my jset userConfigurationInterface [::UserConfigurationInterfaceFactory::getInstance [my getRole]]
    }
    

    method getFormData {userHashMap} {
        my variable userName permissions
        my jset userName [[::UserName new $userHashMap] get]
        set stringUtil [::StringUtil::getInstance]
        set passwordString [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_PASSWORD]]]
        set stringValidationUtil [::StringValidationUtil::getInstance]
        if {[expr {[$stringValidationUtil isEmpty $userName] && [$stringValidationUtil isEmpty $passwordString]}]} {
            my jset userName [$stringUtil getNonNull [$userHashMap get [::WeblisketSessionData::staticGet_REMOVABLEUSERNAME]]]
            set passwordString [$stringUtil getNonNull [$userHashMap get [::WeblisketSessionData::staticGet_REMOVABLEPASSWORD]]]
        }
        set encryption [$stringUtil getNonNull [$userHashMap get [[::EntryData::getInstance] jget ENCRYPTION]]]
        set secret [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_SECRET]]]
        my jset password [::Password new $passwordString]
        my jset prefixName [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_PREFIXNAME]]]
        my jset firstName [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_FIRSTNAME]]]
        my jset lastName [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_LASTNAME]]]
        my jset middleName [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_MIDDLENAME]]]
        my jset suffixName [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_SUFFIXNAME]]]
        my jset company [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_COMPANY]]]
        my jset positionAtCompany [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_POSITIONATCOMPANY]]]
        my jset mainEmail [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_MAINEMAIL]]]
        my jset secondaryEmail [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_SECONDARYEMAIL]]]
        my jset homePhone [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_HOMEPHONE]]]
        my jset cellPhone [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_CELLPHONE]]]
        my jset workPhone [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_WORKPHONE]]]
        my jset otherContact [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_OTHERCONTACT]]]
        my jset electronicDevice [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_ELECTRONICDEVICE]]]
        my jset fax [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_FAX]]]
        my jset role [::UserRoleB::getRole [$userHashMap get [jstr [::UserRoleData::staticGet_NAME]]]]
        my jset permissions [$stringUtil getNonNull [$userHashMap get [::UserData::staticGet_PERMISSIONS]]]
        if {[expr {[expr {![$stringValidationUtil isEmpty $permissions]}] && [expr {[jcompareto $permissions [[::StoreFrontData::getInstance] jget NAME]] == 0}]}]} {
            my jset permissions [$stringUtil getNonNull [$userHashMap get [[::StoreFrontData::getInstance] jget NAME]]]
        } elseif {[expr {$permissions eq {}}]} {
            my jset permissions "No Permissions"
        }
        my jset enable [$stringUtil getNonNull [$userHashMap get [[::EntryData::getInstance] jget ENABLE]]]
    }
    

    method isValid {} {
        my variable mainEmail
        try {
            set valid true
            if {[expr {![junbox [[::UserName::getInstance] isValid [my jget userName]] booleanValue]}]} {
                set valid false
            }
            if {[expr {![junbox [[my jget password] isValid] booleanValue]}]} {
                set valid false
            }
            set stringValidationUtil [::StringValidationUtil::getInstance]
            if {[expr {![$stringValidationUtil isValidRequired [my jget firstName] 1 [::UserData::staticGet_MAXLEN]]}]} {
                set valid false
            }
            if {[expr {![$stringValidationUtil isValidRequired [my jget lastName] 1 [::UserData::staticGet_MAXLEN]]}]} {
                set valid false
            }
            if {[expr {[expr {![$stringValidationUtil isValidRequired $mainEmail 1 [::UserData::staticGet_MAXLEN]]}] || [expr {[jstringfind $mainEmail "@" first] == [expr {-1}]}]}]} {
                set valid false
            }
            return $valid
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VALIDATIONERROR]]} {
                set commonStrings [::CommonStrings::getInstance]
                [my jget logUtil] put "Failed to validate form" [self] [$commonStrings jget IS_VALID] $e
            }
            return false
        }
    }
    

    method validationInfo {} {
        my variable mainEmail
        try {
            set stringValidationUtil [::StringValidationUtil::getInstance]
            set stringBuffer [::StringMaker new]
            $stringBuffer append [::UserName::getValidationInfo [my jget userName]]
            $stringBuffer append [[my jget password] getValidationInfo]
            if {[expr {![$stringValidationUtil isValidRequired [my jget firstName] 1 [::UserData::staticGet_MAXLEN]]}]} {
                $stringBuffer append "Please enter a valid First Name.<br />"
            }
            if {[expr {![$stringValidationUtil isValidRequired [my jget lastName] 1 [::UserData::staticGet_MAXLEN]]}]} {
                $stringBuffer append "Please enter a valid Last Name.<br />"
            }
            if {[expr {[expr {![$stringValidationUtil isValidRequired $mainEmail 1 [::UserData::staticGet_MAXLEN]]}] || [expr {[jstringfind $mainEmail "@" first] == [expr {-1}]}]}]} {
                $stringBuffer append "Please enter a valid email address.<br />"
            }
            return [jstr $stringBuffer]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget SQLTAGSERROR]]} {
                [my jget logUtil] put "Failed to generate validation error info" [self] "validationInfo()" $e
            }
            return "Error Validating Form"
        }
    }
    

    method setUserName {value} {
        my jset userName $value
    }
    

    method setPrefixName {value} {
        my jset prefixName $value
    }
    

    method setFirstName {value} {
        my jset firstName $value
    }
    

    method setLastName {value} {
        my jset lastName $value
    }
    

    method setMiddleName {value} {
        my jset middleName $value
    }
    

    method setSuffixName {value} {
        my jset suffixName $value
    }
    

    method setCompany {value} {
        my jset company $value
    }
    

    method setPositionAtCompany {value} {
        my jset positionAtCompany $value
    }
    

    method setMainEmail {value} {
        my jset mainEmail $value
    }
    

    method setSecondaryEmail {value} {
        my jset secondaryEmail $value
    }
    

    method setHomePhone {value} {
        my jset homePhone $value
    }
    

    method setCellPhone {value} {
        my jset cellPhone $value
    }
    

    method setWorkPhone {value} {
        my jset workPhone $value
    }
    

    method setOtherContact {value} {
        my jset otherContact $value
    }
    

    method setElectronicContact {value} {
        my jset electronicDevice $value
    }
    

    method setFax {value} {
        my jset fax $value
    }
    

    method setRole {role} {
        my jset role $role
    }
    

    method setPermissions {value} {
        my jset permissions $value
    }
    

    method setEncryption {value} {
        my jset encryption $value
    }
    

    method setSecret {value} {
        my jset secret $value
    }
    

    method setPassword {value} {
        [my jget password] set $value
    }
    

    method enable {} {
        my setEnable "Yes"
    }
    

    method disable {} {
        my setEnable "No"
    }
    

    method setEnable {enable} {
        my jset enable $enable
    }
    

    method getUserName {} {
        return [my jget userName]
    }
    

    method getPrefixName {} {
        return [my jget prefixName]
    }
    

    method getFirstName {} {
        return [my jget firstName]
    }
    

    method getLastName {} {
        return [my jget lastName]
    }
    

    method getMiddleName {} {
        return [my jget middleName]
    }
    

    method getSuffixName {} {
        return [my jget suffixName]
    }
    

    method getCompany {} {
        return [my jget company]
    }
    

    method getPositionAtCompany {} {
        return [my jget positionAtCompany]
    }
    

    method getMainEmail {} {
        return [my jget mainEmail]
    }
    

    method getSecondaryEmail {} {
        return [my jget secondaryEmail]
    }
    

    method getHomePhone {} {
        return [my jget homePhone]
    }
    

    method getCellPhone {} {
        return [my jget cellPhone]
    }
    

    method getWorkPhone {} {
        return [my jget workPhone]
    }
    

    method getOtherContact {} {
        return [my jget otherContact]
    }
    

    method getElectronicContact {} {
        return [my jget electronicDevice]
    }
    

    method getFax {} {
        return [my jget fax]
    }
    

    method getRole {} {
        return [my jget role]
    }
    

    method getPermissions {} {
        return [my jget permissions]
    }
    

    method getEncryption {} {
        return [my jget encryption]
    }
    

    method getSecret {} {
        return [my jget secret]
    }
    

    method getPassword {} {
        return [[my jget password] get]
    }
    

    method toVector {} {
        set values [::BasicArrayListD new]
        $values add [my jget userName]
        $values add [my jget prefixName]
        $values add [my jget firstName]
        $values add [my jget lastName]
        $values add [my jget middleName]
        $values add [my jget suffixName]
        $values add [my jget company]
        $values add [my jget positionAtCompany]
        $values add [my jget mainEmail]
        $values add [my jget secondaryEmail]
        $values add [my jget homePhone]
        $values add [my jget cellPhone]
        $values add [my jget workPhone]
        $values add [my jget otherContact]
        $values add [my jget electronicDevice]
        $values add [my jget fax]
        $values add [jstr [my getRole]]
        set userConfigurationDomDocumentMapping [::UserConfigurationDomDocumentMapping new [my getUserConfigurationInterface]]
        $values add [$userConfigurationDomDocumentMapping toDomDocumentString]
        $values add [my jget permissions]
        $values addAllList [[my jget password] toVector [my jget secret]]
        $values add [my jget enable]
        set calendar [::Calendar::getInstance]
        set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
        $values add $time
        $values add $time
        return $values
    }
    

    method toHashMap {} {
        set values [[::StdUtil::getInstance] createHashMap]
        $values put [::UserData::staticGet_USERNAME] [my jget userName]
        $values put [::UserData::staticGet_PREFIXNAME] [my jget prefixName]
        $values put [::UserData::staticGet_FIRSTNAME] [my jget firstName]
        $values put [::UserData::staticGet_LASTNAME] [my jget lastName]
        $values put [::UserData::staticGet_MIDDLENAME] [my jget middleName]
        $values put [::UserData::staticGet_SUFFIXNAME] [my jget suffixName]
        $values put [::UserData::staticGet_COMPANY] [my jget company]
        $values put [::UserData::staticGet_POSITIONATCOMPANY] [my jget positionAtCompany]
        $values put [::UserData::staticGet_MAINEMAIL] [my jget mainEmail]
        $values put [::UserData::staticGet_SECONDARYEMAIL] [my jget secondaryEmail]
        $values put [::UserData::staticGet_HOMEPHONE] [my jget homePhone]
        $values put [::UserData::staticGet_CELLPHONE] [my jget cellPhone]
        $values put [::UserData::staticGet_WORKPHONE] [my jget workPhone]
        $values put [::UserData::staticGet_OTHERCONTACT] [my jget otherContact]
        $values put [::UserData::staticGet_ELECTRONICDEVICE] [my jget electronicDevice]
        $values put [::UserData::staticGet_FAX] [my jget fax]
        if {[expr {[my getRole] ne {}}]} {
            $values put [jstr [::UserRoleData::staticGet_NAME]] [jstr [my getRole]]
        }
        set userConfigurationDomDocumentMapping [::UserConfigurationDomDocumentMapping new [my getUserConfigurationInterface]]
        $values put [::UserData::staticGet_CONFIGURATION] [$userConfigurationDomDocumentMapping toDomDocumentString]
        $values put [::UserData::staticGet_PERMISSIONS] [my jget permissions]
        $values putAll [[my jget password] toHashMap [my jget secret]]
        $values put [[::EntryData::getInstance] jget ENABLE] [my jget enable]
        set calendar [::Calendar::getInstance]
        set time [jstringfrom [jstr [$calendar getTimeInMillis]]]
        $values put [[::EntryData::getInstance] jget LASTMODIFIED] $time
        return $values
    }
    

    method toPasswordHashMap {} {
        return [[my jget password] toHashMap [my jget secret]]
    }
    

    method validateSession {weblisketSession} {
        $weblisketSession setAuthenticated
        $weblisketSession setRole [my getRole]
        $weblisketSession setUserName [my getUserName]
    }
    

    method updateSession {weblisketSession} {
    }
    

    method isSessionValid {} {
        return true
    }
    

    method getKey {} {
        return [my jget userName]
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method getUserConfigurationInterface {} {
        return [my jget userConfigurationInterface]
    }
    

    method setUserConfigurationInterface {userConfigurationInterface} {
        my jset userConfigurationInterface $userConfigurationInterface
    }
}
jregisterclass {org.allbinary.business.user.modules.User} ::User {::UserInterface}

namespace eval ::User {
}



# Generated Code Do Not Modify
# package org.allbinary.business.advertisement
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AdConfiguration}

if {[info object isa class ::AppNameLicensingAdConfiguration]} {
    oo::define ::AppNameLicensingAdConfiguration superclass ::AdConfiguration
} else {
oo::class create ::AppNameLicensingAdConfiguration {
    superclass ::AdConfiguration
}
}

oo::define ::AppNameLicensingAdConfiguration {
    method initDefaults_AppNameLicensingAdConfiguration {} {
    }
    method initFields_AppNameLicensingAdConfiguration {} {
        return
    }
    
    constructor {} {
        my initDefaults_AppNameLicensingAdConfiguration
        next [jarrayfrom [list [[::StringUtil::getInstance] jget EMPTY_STRING] [[::StringUtil::getInstance] jget EMPTY_STRING] [[::StringUtil::getInstance] jget EMPTY_STRING]] {ClassOrInterfaceType}]
        my initFields_AppNameLicensingAdConfiguration
    }
}
jregisterclass {org.allbinary.business.advertisement.AppNameLicensingAdConfiguration} ::AppNameLicensingAdConfiguration

namespace eval ::AppNameLicensingAdConfiguration {
}



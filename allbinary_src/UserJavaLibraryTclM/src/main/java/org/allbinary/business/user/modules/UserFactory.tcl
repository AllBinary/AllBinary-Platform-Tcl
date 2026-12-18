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

if {[info object isa class ::UserFactory]} {
    oo::define ::UserFactory superclass ::JObject
} else {
oo::class create ::UserFactory {
    superclass ::JObject
}
}

oo::define ::UserFactory {
    method initDefaults_UserFactory {} {
    }
    method initFields_UserFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method getInstance {hashMap} {
        return [::User new $hashMap]
    }
}
jregisterclass {org.allbinary.business.user.modules.UserFactory} ::UserFactory {::UserFactoryInterface}

namespace eval ::UserFactory {
}



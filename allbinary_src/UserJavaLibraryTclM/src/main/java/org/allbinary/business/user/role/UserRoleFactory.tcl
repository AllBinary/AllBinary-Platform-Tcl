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
# package org.allbinary.business.user.role

if {[info object isa class ::UserRoleFactory]} {
    oo::define ::UserRoleFactory superclass ::JObject
} else {
oo::class create ::UserRoleFactory {
    superclass ::JObject
}
}

oo::define ::UserRoleFactory {
    method initDefaults_UserRoleFactory {} {
        my variable basicUserRoleFactory INSTALLER ADMINISTRATOR CUSTOMER SUBSCRIBERCUSTOMER WHOLESALECUSTOMER STOREMANAGER PRODUCTMANAGER CUSTOMERMANAGER PAYMENTMANAGER ORDERMANAGER WEBMANAGER REVIEWER SHIPPING ADJUSTER WORKFLOWEDITOR WIZARD VIEWEDITOR
        set basicUserRoleFactory {}
        set INSTALLER {}
        set ADMINISTRATOR {}
        set CUSTOMER {}
        set SUBSCRIBERCUSTOMER {}
        set WHOLESALECUSTOMER {}
        set STOREMANAGER {}
        set PRODUCTMANAGER {}
        set CUSTOMERMANAGER {}
        set PAYMENTMANAGER {}
        set ORDERMANAGER {}
        set WEBMANAGER {}
        set REVIEWER {}
        set SHIPPING {}
        set ADJUSTER {}
        set WORKFLOWEDITOR {}
        set WIZARD {}
        set VIEWEDITOR {}
    }
    method initFields_UserRoleFactory {} {
        my jset basicUserRoleFactory [::BasicUserRoleFactory::getInstance]
        my jset INSTALLER [::UserRoleB new [[my jget basicUserRoleFactory] jget INSTALLER] {}]
        my jset ADMINISTRATOR [::UserRoleB new [[my jget basicUserRoleFactory] jget ADMINISTRATOR] [::AdminUserFactory new]]
        my jset CUSTOMER [::UserRoleB new [[my jget basicUserRoleFactory] jget CUSTOMER] [::UserFactory new]]
        my jset SUBSCRIBERCUSTOMER [::UserRoleB new [[my jget basicUserRoleFactory] jget SUBSCRIBERCUSTOMER] [::SubscriberUserFactory new]]
        my jset WHOLESALECUSTOMER [::UserRoleB new [[my jget basicUserRoleFactory] jget WHOLESALECUSTOMER] [::WholesaleUserFactory new]]
        my jset STOREMANAGER [::UserRoleB new [[my jget basicUserRoleFactory] jget STOREMANAGER] [::StoreAdminUserFactory new]]
        my jset PRODUCTMANAGER [::UserRoleB new [[my jget basicUserRoleFactory] jget PRODUCTMANAGER] [::ProductStoreAdminUserFactory new]]
        my jset CUSTOMERMANAGER [::UserRoleB new [[my jget basicUserRoleFactory] jget CUSTOMERMANAGER] [::CustomerStoreAdminUserFactory new]]
        my jset PAYMENTMANAGER [::UserRoleB new [[my jget basicUserRoleFactory] jget PAYMENTMANAGER] [::PaymentStoreAdminUserFactory new]]
        my jset ORDERMANAGER [::UserRoleB new [[my jget basicUserRoleFactory] jget ORDERMANAGER] [::OrderStoreAdminUserFactory new]]
        my jset WEBMANAGER [::UserRoleB new [[my jget basicUserRoleFactory] jget WEBMANAGER] [::WebStoreAdminUserFactory new]]
        my jset REVIEWER [::UserRoleB new [[my jget basicUserRoleFactory] jget REVIEWER] [::ReviewOrderStoreAdminUserFactory new]]
        my jset SHIPPING [::UserRoleB new [[my jget basicUserRoleFactory] jget SHIPPING] [::ShipOrderStoreAdminUserFactory new]]
        my jset ADJUSTER [::UserRoleB new [[my jget basicUserRoleFactory] jget ADJUSTER] [::AdjustOrderStoreAdminUserFactory new]]
        my jset WORKFLOWEDITOR [::UserRoleB new [[my jget basicUserRoleFactory] jget WORKFLOWEDITOR] [::WorkflowEditorWebStoreAdminUserFactory new]]
        my jset WIZARD [::UserRoleB new [[my jget basicUserRoleFactory] jget WIZARD] [::WizardWebStoreAdminUserFactory new]]
        my jset VIEWEDITOR [::UserRoleB new [[my jget basicUserRoleFactory] jget VIEWEDITOR] [::ViewEditorWebStoreAdminUserFactory new]]
        return
    }

    constructor {} {
        my initDefaults_UserRoleFactory
        next
        my initFields_UserRoleFactory
    }
    
}
jregisterclass {org.allbinary.business.user.role.UserRoleFactory} ::UserRoleFactory

namespace eval ::UserRoleFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::UserRoleFactory new]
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
        return [::UserRoleFactory::staticGet_instance]
    }
}



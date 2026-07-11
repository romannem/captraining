using { managed, cuid, Country, Currency } from '@sap/cds/common';
namespace my.captraining;
using { my.captraining.types } from './types';

entity Employee: managed, cuid {
    key ID : UUID;
    firstName : String(20);
    lastName : String(10);
    email : String;
    phone : Integer;
    country : Country;
    currency : Currency;
    company : Association to Company;    // one -to one assocation
    country1 : Association to Countrys;

}

entity Company1 : managed {        // managed one -to association
key companyID : types.companyID;
    companyName: types.companyName;
    countryName : localized String;
    companies : Association to many Employee on companies.company = $self;  // many to one association

}

entity Company {
    key ID : UUID;
    companies : Association to Employee on companies.ID = company_ID;   // unmanaged assiciation
    company_ID : type of Company : ID;
}

entity Contacts : cuid, managed {       // unmanaged association with foreign key
    company : Association to many Employee on company_ID = company.ID;
    company_ID : type of Company : ID;

}

entity Countrys : cuid, managed {
    parent: Association to Countrys;
    children : Composition of many Countrys on children.parent = $self;

}

 entity SalesOrder: managed {
    key ID : UUID;
    salesNumber : Integer;
    customerName : localized String(20);
    customerCode : localized String(10);
    customerAdress : localized String(50);
    salesItem : Composition of many SalesItems on salesItem.items = $self;      //strict Association
}

entity SalesItems: managed {
    key ID : UUID;
    itemCategory : String;
    is_Available : Boolean;
    itemCreationDate : Date;
    items : Association to one SalesOrder;  // non-strict Association

}


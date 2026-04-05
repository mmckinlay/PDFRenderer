import { LightningElement, api, wire } from 'lwc';
import { FlowNavigationNextEvent } from 'lightning/flowSupport';
import { CurrentPageReference } from 'lightning/navigation';

export default class QuickActionGetter extends LightningElement {
@api quickActionAPIName = '';
@api name = 'Quick Action Getter';
 @wire(CurrentPageReference)
 getStateParameters(currentPageReference) {        
     //if the page is a quick action, get quick action API name
     if(currentPageReference.type === 'standard__quickAction') {
         this.quickActionAPIName = currentPageReference.attributes.apiName;
         console.log(this.quickActionAPIName); //Account.Flow_Test

     }
     //progress to next element in flow
     const navigateNextEvent = new FlowNavigationNextEvent();
     this.dispatchEvent(navigateNextEvent);
    }

}
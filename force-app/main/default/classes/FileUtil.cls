public class FileUtil {

    public static Id insertContentVersion(Blob content, String cvTitle, String filename) {
		ContentVersion objCV = new ContentVersion(
    		Title = cvTitle,
    		PathOnClient = filename,
    		VersionData = content 
		);
		insert objCV;
		return objCV.id;        
    }
    
    public static List<Id> insertContentVersionAndLink(Blob content, String cvTitle, String filename, List<Id> ids) {
		List<Id> result = new List<Id>();
        Id contentVersionId = insertContentVersion(content, cvTitle, filename);
		ContentVersion objCV = [SELECT ContentDocumentId FROM ContentVersion WHERE Id =:contentVersionId];
		List<ContentDocumentLink> links = new List<ContentDocumentLink>();
		for (Id nextId: Ids) {
			if (nextId != null) {
				ContentDocumentLink objCDL = new ContentDocumentLink(
    				ContentDocumentId = objCV.ContentDocumentId,
    				LinkedEntityId = nextId,
    				Visibility = 'AllUsers');
				links.add(objCDL);
			}
		}
		insert links;
		for (ContentDocumentLink link: links) {
			result.add(link.Id);
		}               
		return result;
    }
}
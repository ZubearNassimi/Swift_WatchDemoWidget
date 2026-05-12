import Foundation

struct Activity: Codable{
    var activityName: String?
    
    init(){
        self.activityName = "unknown"
    }
    
    init(activity: String){
        self.activityName = activity
    }
    
    enum ActivityKeys: String, CodingKey{
        case activity
    }
    
    init(from decoder: Decoder) throws {
        let mainContainer = try decoder.container(keyedBy: ActivityKeys.self)
        self.activityName = try mainContainer.decodeIfPresent(String?.self, forKey: .activity) ?? "Nothing to suggest. Sit back and relax"
    }
    
    func encode(to encoder: Encoder) throws {
        //nothing to encode
    }
}

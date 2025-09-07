import Foundation
import Ignite

@main
struct IgniteWebsite {
    static func main() async {
        var site = MacSimSite()

        do {
            try await site.publish()
        } catch {
            print(error.localizedDescription)
        }
    }
}

struct MacSimSite: Site {
    var name = "MacSim"
    var titleSuffix = ""
    var url = URL(static: "https://www.macsim.app")
    var builtInIconsEnabled = true

    var author = "Peter Zegelin"

    var homePage = MacSim()
    var layout = MainLayout()
    
    var lightTheme: (any Theme)? = nil
    
    var staticPages: [any StaticPage]{
        Rondo()
        Support()
        Resources()
        Blog()
    }
    
    var articlePages: [any ArticlePage]{
        Post()
    }
}

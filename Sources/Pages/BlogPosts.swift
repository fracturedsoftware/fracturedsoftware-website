import Foundation
import Ignite


struct Blog: StaticPage {
    @Environment(\.articles) var content
    var title = "fracturedSoftware"
    var layout = BlogLayout()

    var body: some HTML {
        let articles = content.all.sorted(by: { $0.date > $1.date }).prefix(5)
        
        List{
            ForEach(articles){ article in
                ArticlePreview(article: article)
            }
        }.margin(.leading, -32)
    }
}


struct Post: ArticlePage{
    @Environment(\.articles) var posts
    var layout = BlogLayout()
           
    var body: some HTML {
        let date: Date = article.date
        let dateString = date.formatted(Date.FormatStyle().day().month().year())
        
        let articles = posts.all.sorted(by: { $0.date < $1.date })
        let index = articles.firstIndex(where: {$0.path == article.path })!
        
        let previousPost = index > 0 ? articles[index - 1] : nil
        let nextPost = index < articles.count - 1 ? articles[index + 1] : nil
        
        Section{
            if let previousPost{
                Link("Previous Post", target: previousPost.path)//.margin(.leading, -10)
            }
            if let nextPost{
                Link("Next Post", target: nextPost.path)
            }
        }.class("d-flex justify-content-between align-items-center p-2")
                
        Section{
            Text(article.title)
                .font(.title3).fontWeight(.thin)
            Text(article.subtitle ?? "")
                .font(.title6)
            Text(dateString)
            Text(article.text)
        }.margin(.bottom).margin(.top,20).margin(.leading, 10)
    }
}

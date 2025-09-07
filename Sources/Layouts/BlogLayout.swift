import Foundation
import Ignite


struct BlogLayout: Layout {
    @Environment(\.articles) var content

    var body: some Document {
        Head{
            /// Add css for the page layout
            MetaLink(href: "/css/blog.css", rel: .stylesheet)
        }
        Body {
            let articles = content.all.sorted(by: { $0.date > $1.date })
            Section{
                WebsiteHeader()
                Grid(alignment: .top){
                    content
                        .width(8)
                    
                    /// Sidebar
                    Section{
                        Card{
                            List{
                                Link("Home", target: "/blog")
                            }.style(.listStyle, "none").margin(.bottom, .none)
                        }header: {
                            "Pages"
                        }.margin(.bottom)
                        Card{
                            let topArticles = articles.filter{ $0.metadata["top_post"] != nil }.prefix(5)
                            List {
                                ForEach(topArticles) { content in
                                    ListItem{
                                        Link(content)
                                    }
                                }
                            }.style(.listStyle, "none").margin(.bottom, .none)
                        }header: {
                            "Top Posts"
                        }.margin(.bottom)
                        Card{
                            List {
                                ForEach(articles.prefix(5)){ content in
                                    ListItem{
                                        Link(content)//.plainLink()
                                    }
                                }
                            }.style(.listStyle, "none").margin(.bottom, .none)
                        }header: {
                            "Recent Posts"
                        }.margin(.bottom)
                    }
                }
                WebsiteFooter()
            }.padding([.leading,.trailing], 100)
        }
    }
}

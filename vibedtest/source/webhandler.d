import vibe.vibe;

@path("/foobar")
class WebHandler
{
    string[string] items;

    void getIndex(HTTPServerResponse res)
    {
        auto items = this.items;
        res.render!("index.dt", items);
    }

    void postItem(HTTPServerRequest req, string name, string value, HTTPServerResponse res)
    {
        items[name] = value;
        res.redirect("/foobar/index");
    }

    void getItem(string name, HTTPServerResponse res)
    {
        res.writeBody("<html><body>Item named " ~ name ~ " is " ~ items[name] ~ "<br><a href='/foobar/index'>Home</a></body></html>", "text/html");
    }

}

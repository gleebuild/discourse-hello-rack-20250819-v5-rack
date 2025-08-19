# frozen_string_literal: true
# name: discourse-hello-rack-20250819-v5-rack
# about: Adds /hello via a Rack endpoint and a header button
# version: 0.5.0
# authors: GleeBuild + ChatGPT
# required_version: 3.0.0

enabled_site_setting :hello_header_button_enabled
register_asset "stylesheets/common/hello.scss"

after_initialize do
  # Pure Rack endpoint — bulletproof against autoload/namespacing issues
  hello_app = proc do |env|
    body = "<div class='wrap'><div class='container'><section class='hello-page'><h1>hello</h1><p>Rendered by Rack endpoint.</p></section></div></div>"
    [200, { "Content-Type" => "text/html; charset=utf-8" }, [body]]
  end

  Discourse::Application.routes.append do
    get "/hello" => hello_app
  end
end

# Be sure to restart your server when you modify this file.

LinksBlog::Application.config.session_store :cookie_store, key: '_links_blog_session', secure: Rails.env.production?, httponly: true

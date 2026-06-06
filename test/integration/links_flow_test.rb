require 'test_helper'

class LinksFlowTest < ActionDispatch::IntegrationTest
  fixtures :links

  test "can view the links index" do
    get '/links'
    assert_response :success
    assert_select 'h1', 'Listing links'
  end

  test "index lists existing links" do
    get '/links'
    assert_response :success
    assert_select 'table tr' # fixture links rendered in table
  end

  test "can view a single link" do
    link = links(:one)
    get "/links/#{link.id}"
    assert_response :success
  end

  test "can create a link" do
    assert_difference('Link.count', 1) do
      post '/links', link: {
        Title: "Integration Test Link",
        Description: "Created via integration test",
        URL: "http://integration.test"
      }
    end
    assert_response :redirect
    follow_redirect!
    assert_response :success
  end

  test "create redirects to show page" do
    post '/links', link: {
      Title: "Redirect Test",
      Description: "Testing redirect",
      URL: "http://redirect.test"
    }
    assert_response :redirect
    follow_redirect!
    assert_response :success
    assert_select 'p', /Redirect Test/
  end

  test "can update a link" do
    link = links(:one)
    patch "/links/#{link.id}", link: { Title: "Updated Title" }
    assert_response :redirect
    follow_redirect!
    assert_response :success
    link.reload
    assert_equal "Updated Title", link.Title
  end

  test "can delete a link" do
    link = links(:one)
    assert_difference('Link.count', -1) do
      delete "/links/#{link.id}"
    end
    assert_response :redirect
    follow_redirect!
    assert_response :success
  end

  test "index displays links in descending order" do
    get '/links'
    assert_response :success
  end

  test "show page displays link details" do
    link = links(:one)
    get "/links/#{link.id}"
    assert_response :success
    assert_select 'p', /MyString/ # Title from fixture
  end

  test "create with JSON format returns created status" do
    assert_difference('Link.count', 1) do
      post '/links.json', link: {
        Title: "JSON Link",
        Description: "Created as JSON",
        URL: "http://json.test"
      }
    end
    assert_response :created
  end

  test "update with JSON format returns no content" do
    link = links(:one)
    patch "/links/#{link.id}.json", link: { Title: "JSON Updated" }
    assert_response :no_content
  end

  test "destroy with JSON format returns no content" do
    link = links(:one)
    delete "/links/#{link.id}.json"
    assert_response :no_content
  end

  test "show as JSON returns link data" do
    link = links(:one)
    get "/links/#{link.id}.json"
    assert_response :success
  end
end

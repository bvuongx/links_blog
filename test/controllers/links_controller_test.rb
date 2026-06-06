require 'test_helper'

class LinksControllerTest < ActionController::TestCase
  setup do
    @link = links(:one)
  end

  test "should get index" do
    get :index
    assert_response :success
    assert_not_nil assigns(:links)
  end

  test "index assigns links ordered by created_at DESC" do
    get :index
    links = assigns(:links)
    assert_not_nil links
    if links.size > 1
      links.each_cons(2) do |a, b|
        assert a.created_at >= b.created_at, "Links should be ordered DESC by created_at"
      end
    end
  end

  test "should get new" do
    get :new
    assert_response :success
  end

  test "should create link" do
    assert_difference('Link.count') do
      post :create, link: { Date: @link.Date, Description: @link.Description, Title: @link.Title, URL: @link.URL }
    end

    assert_redirected_to link_path(assigns(:link))
  end

  test "create sets flash notice" do
    post :create, link: { Title: "Flash Test", URL: "http://flash.test" }
    assert_equal 'Link was successfully created.', flash[:notice]
  end

  test "create as JSON returns created status" do
    post :create, format: :json, link: { Title: "JSON Link", URL: "http://json.test" }
    assert_response :created
  end

  test "should show link" do
    get :show, id: @link
    assert_response :success
  end

  test "show assigns the requested link" do
    get :show, id: @link
    assert_equal @link, assigns(:link)
  end

  test "should get edit" do
    get :edit, id: @link
    assert_response :success
  end

  test "should update link" do
    patch :update, id: @link, link: { Date: @link.Date, Description: @link.Description, Title: @link.Title, URL: @link.URL }
    assert_redirected_to link_path(assigns(:link))
  end

  test "update sets flash notice" do
    patch :update, id: @link, link: { Title: "Updated Flash" }
    assert_equal 'Link was successfully updated.', flash[:notice]
  end

  test "update as JSON returns no content" do
    patch :update, id: @link, format: :json, link: { Title: "JSON Update" }
    assert_response :no_content
  end

  test "update persists changes" do
    patch :update, id: @link, link: { Title: "Persisted Title" }
    @link.reload
    assert_equal "Persisted Title", @link.Title
  end

  test "should destroy link" do
    assert_difference('Link.count', -1) do
      delete :destroy, id: @link
    end

    assert_redirected_to links_path
  end

  test "destroy as JSON returns no content" do
    delete :destroy, id: @link, format: :json
    assert_response :no_content
  end

  test "destroy removes the link from database" do
    link_id = @link.id
    delete :destroy, id: @link
    assert_raises(ActiveRecord::RecordNotFound) { Link.find(link_id) }
  end

  test "show JSON format returns success" do
    get :show, id: @link, format: :json
    assert_response :success
  end

  test "index JSON format returns success" do
    get :index, format: :json
    assert_response :success
  end
end

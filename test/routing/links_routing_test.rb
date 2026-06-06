require 'test_helper'

class LinksRoutingTest < ActionController::TestCase
  test "routes GET /links to links#index" do
    assert_routing '/links', controller: 'links', action: 'index'
  end

  test "routes GET /links/new to links#new" do
    assert_routing '/links/new', controller: 'links', action: 'new'
  end

  test "routes POST /links to links#create" do
    assert_routing({ method: 'post', path: '/links' },
                   { controller: 'links', action: 'create' })
  end

  test "routes GET /links/1 to links#show" do
    assert_routing '/links/1', controller: 'links', action: 'show', id: '1'
  end

  test "routes GET /links/1/edit to links#edit" do
    assert_routing '/links/1/edit', controller: 'links', action: 'edit', id: '1'
  end

  test "routes PATCH /links/1 to links#update" do
    assert_routing({ method: 'patch', path: '/links/1' },
                   { controller: 'links', action: 'update', id: '1' })
  end

  test "routes PUT /links/1 to links#update" do
    assert_routing({ method: 'put', path: '/links/1' },
                   { controller: 'links', action: 'update', id: '1' })
  end

  test "routes DELETE /links/1 to links#destroy" do
    assert_routing({ method: 'delete', path: '/links/1' },
                   { controller: 'links', action: 'destroy', id: '1' })
  end
end

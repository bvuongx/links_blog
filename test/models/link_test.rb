require 'test_helper'

class LinkTest < ActiveSupport::TestCase
  test "can create a link with valid attributes" do
    link = Link.new(
      Title: "Ruby Docs",
      Description: "Official Ruby documentation",
      URL: "https://ruby-doc.org"
    )
    assert link.save, "Should save a link with valid attributes"
  end

  test "can create a link without any attributes" do
    link = Link.new
    assert link.save, "Model has no validations, so blank links are allowed"
  end

  test "Title is stored correctly" do
    link = Link.create!(Title: "Test Title")
    assert_equal "Test Title", link.Title
  end

  test "Description is stored correctly" do
    link = Link.create!(Description: "A detailed description")
    assert_equal "A detailed description", link.Description
  end

  test "URL is stored correctly" do
    link = Link.create!(URL: "http://example.com")
    assert_equal "http://example.com", link.URL
  end

  test "timestamps are set on create" do
    link = Link.create!(Title: "Timestamped")
    assert_not_nil link.created_at
    assert_not_nil link.updated_at
  end

  test "updated_at changes on update" do
    link = Link.create!(Title: "Original")
    original_updated_at = link.updated_at

    sleep(0.1)
    link.update!(Title: "Updated")

    assert_not_equal original_updated_at, link.updated_at
  end

  test "can find link by id" do
    link = Link.create!(Title: "Findable", URL: "http://find.me")
    found = Link.find(link.id)
    assert_equal link, found
  end

  test "can destroy a link" do
    link = Link.create!(Title: "Deletable")
    link_id = link.id
    link.destroy

    assert_raises(ActiveRecord::RecordNotFound) do
      Link.find(link_id)
    end
  end

  test "can update a link" do
    link = Link.create!(Title: "Before")
    link.update!(Title: "After")
    link.reload
    assert_equal "After", link.Title
  end

  test "all returns all links" do
    initial_count = Link.count
    Link.create!(Title: "Link 1")
    Link.create!(Title: "Link 2")
    assert_equal initial_count + 2, Link.all.count
  end

  test "ordering by created_at DESC works" do
    Link.delete_all
    old_link = Link.create!(Title: "Old")
    sleep(0.1)
    new_link = Link.create!(Title: "New")

    ordered = Link.order('created_at DESC')
    assert_equal new_link, ordered.first
    assert_equal old_link, ordered.last
  end

  test "fixtures load correctly" do
    assert_not_nil links(:one)
    assert_not_nil links(:two)
    assert_equal "MyString", links(:one).Title
    assert_equal "AnotherString", links(:two).Title
  end
end

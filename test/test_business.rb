# frozen_string_literal: true

require "test_helper"

class TestBusiness < Minitest::Test
  def setup
    @business = Ig::Business.new(id: "9001", access_token: "suat")
  end

  def test_profile_reads_the_business_name
    Ig::Request.stub(:get, ->(url, params) {
      assert_equal "https://graph.facebook.com/v27.0/9001", url
      assert_equal "id,name", params[:fields]
      assert_equal "suat", params[:access_token]
      { "id" => "9001", "name" => "Client Co" }
    }) do
      assert_equal({ "id" => "9001", "name" => "Client Co" }, @business.profile)
    end
  end

  def test_profile_takes_other_fields
    Ig::Request.stub(:get, ->(_url, params) {
      assert_equal "name", params[:fields]
      { "name" => "Client Co" }
    }) do
      @business.profile(fields: "name")
    end
  end
end

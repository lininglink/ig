# frozen_string_literal: true

module Ig
  # The client's business portfolio a Unified Login token belongs to (see
  # SystemUser#client_business_id). Reading it may need business_management;
  # without it the API raises Ig::HTTPError.
  # https://developers.facebook.com/docs/marketing-api/reference/business
  class Business
    PROFILE_FIELDS = %w[id name].freeze

    attr_reader :id, :access_token

    # @param id [String] the business portfolio ID
    def initialize(id:, access_token:)
      @access_token = access_token
      @id = id
    end

    # GET /<BUSINESS_ID>?fields=id,name
    def profile(fields: PROFILE_FIELDS)
      Request.get(Ig.graph_url(id), fields: Array(fields).join(","), access_token: access_token)
    end
  end
end

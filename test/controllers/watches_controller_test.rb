# frozen_string_literal: true

require 'test_helper'

class WatchesControllerTest < ActionDispatch::IntegrationTest
  test 'should get index' do
    watches_size = watches.size
    get watches_url
    assert_response :success
    assert_select 'div.watch-card', watches_size
  end
end

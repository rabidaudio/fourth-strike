# frozen_string_literal: true

class TracksController < ApplicationController
  before_action :raise_unless_admin!, except: [:show]

  def show
    @track = Track.find(params[:id])

    raise ActiveRecord::RecordNotFound if @track.hidden? && !admin?
  end
end

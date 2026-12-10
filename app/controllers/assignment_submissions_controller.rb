class AssignmentSubmissionsController < ApplicationController
  before_action :set_assignment, :only => [:index]
  before_action :set_assignment_submission, only: %i[show]

  def index
    @assignment_submissions = @assignment.submissions
  end

  def show
  end

  private

    def set_assignment
      @assignment = Assignment.find(params[:assignment_id])
    end

    def set_assignment_submission
      @assignment_submission = AssignmentSubmission.find(params.expect(:id))
    end
end

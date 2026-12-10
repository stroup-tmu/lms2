class Main::AssignmentSubmissionsController < ApplicationController
  before_action :set_assignment, :only => [:index, :new, :create]
  before_action :set_assignment_submission, only: %i[ show edit update destroy ]

  # GET /assignment_submissions or /assignment_submissions.json
  def index
    @assignment_submissions = @assignment.submissions
  end

  # GET /assignment_submissions/1 or /assignment_submissions/1.json
  def show
  end

  # GET /assignment_submissions/new
  def new
    @assignment_submission = AssignmentSubmission.new
  end

  # GET /assignment_submissions/1/edit
  def edit
  end

  def create
    @assignment_submission = AssignmentSubmission.new(assignment_submission_params)
    @assignment_submission.assignment = @assignment

    respond_to do |format|
      if @assignment_submission.save
        format.html { redirect_to @assignment_submission, notice: "Assignment submission was successfully created." }
        format.json { render :show, status: :created, location: @assignment_submission }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @assignment_submission.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /assignment_submissions/1 or /assignment_submissions/1.json
  def update
    respond_to do |format|
      if @assignment_submission.update(assignment_submission_params)
        format.html { redirect_to @assignment_submission, notice: "Assignment submission was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @assignment_submission }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @assignment_submission.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /assignment_submissions/1 or /assignment_submissions/1.json
  def destroy
    @assignment_submission.destroy!

    respond_to do |format|
      format.html { redirect_to assignment_assignment_submissions_path(@assignment_submission.assignment), notice: "Assignment submission was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    def set_assignment
      @assignment = Assignment.find(params[:assignment_id])
    end

    # Use callbacks to share common setup or constraints between actions.
    def set_assignment_submission
      @assignment_submission = AssignmentSubmission.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def assignment_submission_params
      params.expect(assignment_submission: [ :student_id, :text, :complete ])
    end
end

class StudentsController < ApplicationController
  before_action :set_student, only: %i[ show edit update destroy ]

  # GET /students or /students.json
  def index
    @students = Student.includes(:sections).all
    respond_to do |format|
      format.html
      format.json { render json: @students.as_json(
        include: { 
          sections: { 
            include: { 
              course: { 
                include: { prefix: { only: :name } },
                only: :number 
              }
            },
            only: [:id, :name]
          }
        }
      )}
    end
  end

  # GET /students/1 or /students/1.json
  def show
  end

  # GET /students/new
  def new
    @student = Student.new
  end

  # GET /students/1/edit
  def edit
  end

  # POST /students or /students.json
  def create
    @student = Student.new(student_params)

  respond_to do |format|
    if @student.save
      format.html { redirect_to student_url(@student), notice: "Student was successfully created." }
      format.json { render json: @student.as_json(
        include: { 
          sections: { 
            include: { 
              course: { 
                include: { prefix: { only: :name } },
                only: :number 
              }
            },
            only: [:id, :name]
          }
        }
      ), status: :created }
    else
      format.html { render :new, status: :unprocessable_entity }
      format.json { render json: @student.errors, status: :unprocessable_entity }
    end
  end
end

  # PATCH/PUT /students/1 or /students/1.json
  def update
    respond_to do |format|
    if @student.update(student_params)
      format.html { redirect_to student_url(@student), notice: "Student was successfully updated." }
      format.json { render json: @student.as_json(
        include: { 
          sections: { 
            include: { 
              course: { 
                include: { prefix: { only: :name } },
                only: :number 
              }
            },
            only: [:id, :name]
          }
        }
      )}
    else
      format.html { render :edit, status: :unprocessable_entity }
      format.json { render json: @student.errors, status: :unprocessable_entity }
    end
  end
end

  # DELETE /students/1 or /students/1.json
  def destroy
    @student.destroy!

    respond_to do |format|
      format.html { redirect_to students_path, notice: "Student was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    def set_student
      @student = Student.find(params.expect(:id))
    end

    def student_params
      params.require(:student).permit(:name, section_ids: [])
    end
end

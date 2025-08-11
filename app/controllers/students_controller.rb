class StudentsController < ApplicationController
  def index
    @students = Student.all
  end

  #this session is creating new student object which is empty in new.html
  def new 
    @student =Student.new
  end


  #To show the data in show.html

  def show
    @student= Student.find(params[:id])
  end

  #To edit the record
  def edit
    @student= Student.find(params[:id])
  end

  #To update the records
  def update
    @student= Student.find(params[:id])
    if @student.update(student_params)
      redirect_to students_path
    else
      render :edit
    end
  end

  #Delete

  def destroy
    @student= Student.find(params[:id])
    @student.destroy
    flash[:alert] = "Student was successfully deleted."
    redirect_to students_path
  end

  #this section below here is to save the data in db
  def create
  @student = Student.new(student_params)
    
    if @student.save
     redirect_to students_path, notice: 'Student has been added'
    else
     render :new
    end
  end

  private
  def student_params #all the data from the form will come from the form will be inside this param
    params.require(:student).permit(:fname, :lname, :address, :email, :contact_number, :Birth_date)
  end

end
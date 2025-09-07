class CreateCourse
  include Interactor

  def call
    context.fail!(error: "Name is required") if context.name.blank?

    course = Course.new(name: context.name)

    if course.save
      context.course = course
    else
      context.fail!(error: course.errors.full_messages.to_sentence)
    end
  end
end

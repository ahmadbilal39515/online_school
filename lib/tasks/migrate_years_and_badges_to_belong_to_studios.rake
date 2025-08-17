task :change_years_and_badges_now_belong_to_studios => :environment do
  puts "Populate studio attribute for Years... 🚀"
  Year.where(school_id: nil).destroy_all
  Year.all.each do |y|
    if school = School.find_by(id: y.school_id)
      y.update studio: school.studios.first
    end
  end

  puts "Populate studio for Badges... 🚀"
  Badge.all.each do |b|
    if school = School.find_by(id: b.school_id)
      b.update studio: school.studios.find_by(weekly_tracker: "middle")
    end
  end
  puts "Studio associations added successfully 🎉🎉🎉🎉"
end

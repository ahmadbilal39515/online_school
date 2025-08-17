desc "Start import"
task :merge_end_date_and_graduated_at_for_studio_enrollments => :environment do
  puts "Start Merging... 🚀"
  StudioEnrollment.all.each do |s|
    s.update(end_date: s.end_date.presence || s.graduated_at)
  end
end

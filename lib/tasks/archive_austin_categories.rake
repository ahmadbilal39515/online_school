desc "Start import"
task :archive_smart_methods => :environment do
  puts "Start Archiving... 🚀"
  ms_archived_method_ids = [1005, 1021, 1022, 995, 994, 993, 996, 1006, 1007, 1011, 1023, 1025, 1034, 1071, 1073, 1055]
  lp_archived_method_ids = [1013, 1017, 1015, 1014]
  SmartMethod.where(id: ms_archived_method_ids).update_all(archived_at: Time.now)
end

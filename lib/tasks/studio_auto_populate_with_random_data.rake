desc "Mask Austin Studios"
task :mask_austin_studios => :environment do
  School.find(School::MAIN_CAMPUS_ID).studios.each do |studio|
    studio.users.each do |user|
      user.update first_name: HarryPotterNameGenerator.new.first_name, last_name: HarryPotterNameGenerator.new.last_name
    end
  end
end

desc "New studio with random data"
task :new_studio_with_random_data => :environment do
  Studio.transaction do
    studio = Studio.find_by(random_id: "c10982c4")
    Time.zone = studio.time_zone
    puts "Cloning #{ studio.name } 🐑"
    user = User.find(1041)

    new_studio = Studio.create studio.dup.attributes.merge(name: "Copy of #{ studio.name }")
    categories = studio.categories.map { |c| Category.create c.dup.attributes.merge(studio: new_studio) }
    badges = studio.badges.map { |badge| BadgeCloner.new(studio: new_studio, user: user, badge: badge, category: new_studio.categories.find_by(name: badge.category_name)).clone }

    users = []
    100.times do |i|
      u = User.create! first_name: ["Harry", "Hermione", "Ron", "Neville", "Draco", "Severus", "Rubeus", "Ginny", "Newt", "Luna", "Nagini", "Sirius", "Lily", "Albus Percival Wulfric Brian"].sample,
        last_name: "Test #{ i }",
        role: "student",
        email: "test_user_#{i}@example.com",
        auth0_uid: "test_uid_#{ i }"
        school_enrollment = SchoolEnrollment.create!(school: new_studio.school, user: u)
        school_enrollment.studio_enrollments.create!(studio: new_studio)
      users << u
    end
    puts "Created #{users.size} users 👩‍🎤"

    studio_challenges = Challenge.where(studio: new_studio)
    submissions = []
    (studio_challenges.size * users.size * 0.6).to_int.times do |i|
      submission = Submission.create challenge: studio_challenges.sample, user: users.sample,
      content: [
        "<div>https://docs.google.com/document/d/1R64G1JfVclx75vSDd0nIxrFCdCvxp394ktBftE_O1Ms/edit?usp=sharing<br><br>https://docs.google.com/document/d/13sXsURnm4FHQjwA3EeGcAXxdCgglecQxAFlqLdpXVzc/edit?usp=sharing</div>",
        "<div>our team was not prepared... David and I had already read and Thabo was not done so we had Kate read her myth.</div>",
        "<div>okay<br><br></div>",
        "<ul><li><strong>What is good procrastination? And bad procrastination? </strong>&nbsp;Good procrastination is to postpone your work for the better. Bad procrastination is to never take action into your work and only postpone it to last minute. I think that sometimes its good to postpone work so that you can have social relationships. I also believe that procrastination can be bad because if you quite a lot you will get like the hobby to do it. I think that procrastination can be good and bad</li><li><strong>What is your work ethic?</strong> I think that MY work ethic is okay. Because I finish my work with excellence. I think that my work ethic can improve because sometimes I quite. I think I can also improve in not going slow because I can't manage to move fast in pressure. I am going to go faster next session because I will not be procrastinated.</li><li><strong>Describe a healthy relationship with goals and deadlines. What does it look like?</strong> I think that if you put effort into you goals and deadlines you are having a healthy relationship. I now for a fact that goal are hard to get to but is it really healthy to spend a lot of time into your goals and deadlines.&nbsp; When I think of a healthy&nbsp; relationship with goals and deadlines, I think of ACHIEVEMENTS.&nbsp; When I think of a healthy&nbsp; relationship with goals and deadlines, I think of NOT GIVING UP and ACCOMPLISHMENTS. I like more when I have a healthy relationship than a bad one.</li><li><strong>What is the relationship between your happiness and procrastination?</strong> I think that the relationship between your happiness and procrastination is to do social stuff but at the same time work hard on your priorities.&nbsp; I also believe that happiness can come from working and accomplishing your goals (not quitting). I now for a fact that procrastination can be good or bad, but I think that you should use it as you think is correct. I think that procrastination can become a habbit so I am trying to avoid it. I think that they relate!</li></ul><div><br></div><div><br></div>",
        "<div>Our team didn't meet and was not prepared. Braylee and Bo had already read, Thabo was not done, and Sarah wasn't here so I read my myth.&nbsp;</div>",
        "<div>Merriam Webster:<br><br>synchronously: happening, existing, or arising at precisely the same time<br>procrastination: to put off intentionally the doing of something that should be done<br><br></div>",
        "<div>Here is a link to the google doc:<br><br>https://docs.google.com/document/d/1dtGvWMx2ZQaUwZMdfzgEXtnEZkOFKW6WjAZkL7XwY6M/edit?usp=sharing</div>",
        "<div><strong>opus: </strong>A separate composition or set of compositions by a particular composer, usually ordered by date of publication<strong><br>sumerian: </strong>Summer<strong><br>pseudonym: </strong>An unreal name, especially one used by an author<strong><br>errand: </strong>A short journey undertaken in order to deliver or collect something<strong><br>mildest: </strong>A severe punishment<strong><br>empirically: </strong>By means of observation or experience rather than theory or pure logic<strong><br>dutifully: </strong>In a conscientious or obedient manner<strong><br>conversely: </strong>Introducing a statement or idea which reverses one that has just been made or referred to<strong><br>dilute: </strong>Make (a liquid) thinner or weaker by adding water or another solvent to it<strong><br>thus: </strong>As a result or consequence of this; therefore</div>",
        "<div>done<br><br></div>"
      ].sample
      submissions << submission
    end

    puts "Created #{submissions.size} submissions ✏️"
  end
end

desc 'Counter cache for project has many tasks'

task challenge_submissions_reset_counters: :environment do
  Challenge.find_each do |c|
    Challenge.reset_counters c.id, :submissions
  end
end

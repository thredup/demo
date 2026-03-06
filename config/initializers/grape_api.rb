# Grape API files are manually required because Zeitwerk defers loading
# and routes.rb needs the API constant available at draw time.
Rails.autoloaders.main.ignore(Rails.root.join("app/api"))

Dir[Rails.root.join("app/api/**/*.rb")]
  .sort_by { |f| [-f.count("/"), File.basename(f) == "base.rb" ? 1 : 0] }
  .each { |f| require f }

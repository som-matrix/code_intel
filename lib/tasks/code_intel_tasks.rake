# desc "Explaining what the task does"

if Rake::Task.task_defined?("assets:precompile")
    Rake::Task["assets:precompile"].enhance do
      Rake::Task["code_intel:tailwindcss:build"].invoke
    end
end

namespace :code_intel do
  namespace :tailwindcss do
    desc "Build Tailwind CSS for CodeIntel Engine"
    task build: :environment do
      # use relative paths from the engine root
      input_path = "app/assets/tailwind/code_intel/application.css"
      output_path = "app/assets/builds/code_intel/tailwind.css"

      # ensure the output directory exists
      FileUtils.mkdir_p(CodeIntel::Engine.root.join("app/assets/builds/code_intel"))

      command = [
        Tailwindcss::Ruby.executable,
        "-i", input_path,
        "-o", output_path
      ]

      # change to the engine's root directory before running the command"
      Dir.chdir(CodeIntel::Engine.root) do
        system(*command, exception: true)
      end
    end

    desc "Watch and buld Tailwind css for code_intel Engine"
    task watch: :environment do
      # use relative paths from the engine root
      input_path = "app/assets/tailwind/code_intel/application.css"
      output_path = "app/assets/builds/code_intel/tailwind.css"

      # ensure the output directory exists
      FileUtils.mkdir_p(CodeIntel::Engine.root.join("app/assets/builds/code_intel"))

      command = [
        Tailwindcss::Ruby.executable,
        "-i", input_path,
        "-o", output_path,
        "-w"
      ]

      # change to the engine's root directory before running the command"
      Dir.chdir(CodeIntel::Engine.root) do
        system(*command, exception: true)
      end
    end
  end
end

# frozen_string_literal: true

# Rake tasks for the rawfeed commands. Each one runs the same code as `bundle exec rawfeed <command>`,
# so they never drift from the CLI. For commands with options, use npm (`npm run <command> -- <options>`)
# or bin/rawfeed.
require "rawfeed"

RAWFEED_TASKS = {
  "create:draft" => "Create a draft for a post",
  "create:page" => "Create a page",
  "create:pixel" => "Create a pixel",
  "post:draft" => "Move a draft to the posts",
  "list:posts" => "List the posts",
  "post:list" => "List the posts",
  "restore:resume" => "Restore the resume page",
  "restore:donate" => "Restore the donation page",
  "restore:contact" => "Restore the contact page",
  "restore:licenses" => "Restore the licenses page",
  "home:about" => "Set the home page as the about page",
  "home:blog" => "Set the home page as the blog",
  "blog:enable" => "Enable the blog",
  "blog:disable" => "Disable the blog",
  "pixels:enable" => "Enable the pixels",
  "pixels:disable" => "Disable the pixels",
  "ai:status" => "Show which AI agents are installed and logged in"
}.freeze

RAWFEED_TASKS.each do |command, description|
  space, name = command.split(":")
  namespace space do
    desc description
    task name do
      Rawfeed::CLI.run([command])
    end
  end
end

# Older name of restore:resume.
namespace :create do
  task resume: "restore:resume"
end

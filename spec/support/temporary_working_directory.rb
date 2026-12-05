# frozen_string_literal: true

require "tmpdir"

RSpec.shared_context "with a temporary working directory" do
  around do |example|
    Dir.mktmpdir("open-topo-rspec-") do |directory|
      Dir.chdir(directory) { example.run }
    end
  end

  let(:temp_output_dir) { Dir.pwd }
  let(:fixture_root) { File.expand_path("../fixtures", __dir__) }
end

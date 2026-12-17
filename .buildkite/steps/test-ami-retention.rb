require_relative "ami-retention"

Image = Struct.new(:name, :tags, :creation_date, :last_launched_time)
Tag = Struct.new(:key, :value)
now = Time.utc(2026, 1, 1)

def check(image, now, expected)
  actual = recent_activity(image, now)
  raise "#{image.inspect}: expected #{expected.inspect}, got #{actual.inspect}" unless actual == expected
end

[
  ["buildkite-stack-test", "main", 60],
  ["buildkite-stack-test", "branch", 30],
  ["buildkite-stack-test", "release", 365],
  ["buildkite-stack-test", nil, 365],
  ["buildkite-base-test", "branch", 90],
].each do |name, channel, days|
  tags = channel ? [Tag.new("Channel", channel)] : []
  cutoff = now - days * 86400
  image = Image.new(name, tags, cutoff.iso8601, nil)
  check(image, now, :created_recently)

  image.creation_date = (cutoff - 1).iso8601
  check(image, now, nil)
  image.last_launched_time = cutoff.iso8601
  check(image, now, :launched_recently)
  image.last_launched_time = (cutoff - 1).iso8601
  check(image, now, nil)
end

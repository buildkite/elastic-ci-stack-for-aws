require "time"

def base_image?(image)
  image.name.start_with?("buildkite-base-")
end

def recent_activity(image, now)
  days = if base_image?(image)
    90
  else
    channel = image.tags.find { |tag| tag.key == "Channel" }&.value
    case channel
    when "main" then 60
    when "branch" then 30
    else 365
    end
  end

  cutoff = now - days * 86400
  return :created_recently if DateTime.parse(image.creation_date).to_time >= cutoff
  return :launched_recently if image.last_launched_time && DateTime.parse(image.last_launched_time).to_time >= cutoff
end

CarrierWave.configure do |config|
  config.fog_provider = 'fog/aws'
  config.fog_credentials = {
    provider:              'AWS',
    aws_access_key_id:     ENV["RUSTFS_ACCESS_KEY"],
    aws_secret_access_key: ENV["RUSTFS_SECRET_KEY"],
    region:                'us-east-1',
    endpoint:              ENV["RUSTFS_ENDPOINT"],
    path_style:            true
  }

  config.fog_directory = ENV["RUSTFS_BUCKET"]
  config.fog_public    = true
end


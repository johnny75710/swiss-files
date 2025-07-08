defmodule SwissFiles.Repo do
  use Ecto.Repo,
    otp_app: :swiss_files,
    adapter: Ecto.Adapters.Postgres
end

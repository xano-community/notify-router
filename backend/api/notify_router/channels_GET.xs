// List channels.
query "channels" verb=GET {
  api_group = "NotifyRouter"

  input {
    bool active?
  }

  stack {
    db.query "nr_channel" {
      where = $db.nr_channel.active ==? $input.active
      sort = {key: "asc"}
    } as $channels
  }

  response = $channels
  guid = "oAwqdoAlce60Ed3hM-D6mfQkNtE"
}

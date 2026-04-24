// Create a delivery channel (email, sms, webhook, etc).
query "channels" verb=POST {
  api_group = "NotifyRouter"

  input {
    text key filters=trim|lower
    text name filters=trim
    text channel_type filters=trim|lower
    bool active?=true
    text target_template? filters=trim
    json config?
  }

  stack {
    db.get "nr_channel" {
      field_name = "key"
      field_value = $input.key
    } as $existing

    precondition ($existing == null) {
      error_type = "inputerror"
      error = "Channel key already exists"
    }

    db.add "nr_channel" {
      data = {
        key            : $input.key,
        name           : $input.name,
        channel_type   : $input.channel_type,
        active         : $input.active,
        target_template: $input.target_template,
        config         : $input.config
      }
    } as $channel
  }

  response = $channel
  guid = "GYm1ihU1sfgERcyBz4godyipad4"
}

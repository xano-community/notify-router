// Upsert a user's preference for a topic on a specific channel.
query "preferences" verb=PUT {
  api_group = "NotifyRouter"

  input {
    text user_id filters=trim
    text channel_key filters=trim|lower
    text topic filters=trim|lower
    bool enabled
  }

  stack {
    db.get "nr_channel" {
      field_name = "key"
      field_value = $input.channel_key
    } as $channel

    precondition ($channel != null) {
      error_type = "notfound"
      error = "Channel not found"
    }

    db.query "nr_preference" {
      where = $db.nr_preference.user_id == $input.user_id && $db.nr_preference.channel_id == $channel.id && $db.nr_preference.topic == $input.topic
      return = {type: "single"}
    } as $existing

    conditional {
      if ($existing == null) {
        db.add "nr_preference" {
          data = {
            user_id   : $input.user_id,
            channel_id: $channel.id,
            topic     : $input.topic,
            enabled   : $input.enabled
          }
        } as $pref
      }
      else {
        db.edit "nr_preference" {
          field_name = "id"
          field_value = $existing.id
          data = {
            enabled   : $input.enabled,
            updated_at: now
          }
        } as $pref
      }
    }
  }

  response = $pref
  guid = "nHQc6ZvJEiyKSKkCNoM0P5EKOj0"
}

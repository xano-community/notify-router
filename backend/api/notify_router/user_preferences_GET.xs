// List a user's preferences, enriched with channel info.
query "users/{user_id}/preferences" verb=GET {
  api_group = "NotifyRouter"

  input {
    text user_id filters=trim
  }

  stack {
    db.query "nr_preference" {
      where = $db.nr_preference.user_id == $input.user_id
      sort = {topic: "asc"}
    } as $prefs

    var $enriched { value = [] }

    foreach ($prefs) {
      each as $pref {
        db.get "nr_channel" {
          field_name = "id"
          field_value = $pref.channel_id
        } as $channel

        var $channel_info {
          value = {
            id          : $channel.id,
            key         : $channel.key,
            name        : $channel.name,
            channel_type: $channel.channel_type
          }
        }

        var.update $enriched {
          value = $enriched|push:($pref|set:"channel":$channel_info)
        }
      }
    }
  }

  response = $enriched
  guid = "VSxwJlUcnZGQ8XeF6H23qAvpWN8"
}

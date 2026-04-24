function "nr_dispatch" {
  description = "Route a notification for a user+topic through every active channel they've opted in to. Records a delivery row per channel. Simulates sending (status=sent)."

  input {
    text user_id filters=trim
    text topic filters=trim|lower
    text subject? filters=trim
    text body?
    json metadata?
  }

  stack {
    db.query "nr_channel" {
      where = $db.nr_channel.active == true
    } as $channels

    db.query "nr_preference" {
      where = $db.nr_preference.user_id == $input.user_id && $db.nr_preference.topic == $input.topic && $db.nr_preference.enabled == true
    } as $user_prefs

    var $deliveries { value = [] }
    var $matched_count { value = 0 }

    foreach ($user_prefs) {
      each as $pref {
        db.get "nr_channel" {
          field_name = "id"
          field_value = $pref.channel_id
        } as $channel

        conditional {
          if ($channel != null && $channel.active == true) {
            db.add "nr_delivery" {
              data = {
                user_id   : $input.user_id,
                channel_id: $pref.channel_id,
                topic     : $input.topic,
                subject   : $input.subject,
                body      : $input.body,
                status    : "sent",
                sent_at   : now,
                metadata  : $input.metadata
              }
            } as $delivery

            var.update $deliveries {
              value = $deliveries|push:$delivery
            }
            var.update $matched_count { value = $matched_count + 1 }
          }
        }
      }
    }
  }

  response = {
    user_id            : $input.user_id,
    topic              : $input.topic,
    active_channels    : $channels|count,
    matched_prefs      : $matched_count,
    deliveries_created : $deliveries|count,
    deliveries         : $deliveries
  }
  guid = "kBWd9REe0mCF9R06jiz9kb1dxtw"
}

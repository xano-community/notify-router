// Send a notification. Fans out to every active channel the user has opted into for this topic.
query "notify" verb=POST {
  api_group = "NotifyRouter"

  input {
    text user_id filters=trim
    text topic filters=trim|lower
    text subject? filters=trim
    text body?
    json metadata?
  }

  stack {
    function.run "nr_dispatch" {
      input = {
        user_id : $input.user_id,
        topic   : $input.topic,
        subject : $input.subject,
        body    : $input.body,
        metadata: $input.metadata
      }
    } as $result
  }

  response = $result
  guid = "fZAuuA5wBVATVEpWq48FpA1kbvU"
}

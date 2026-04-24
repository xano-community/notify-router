table "nr_channel" {
  auth = false

  schema {
    int id
    timestamp created_at?=now
    text key filters=trim|lower
    text name filters=trim
    enum channel_type {
      values = ["email", "sms", "push", "webhook", "slack", "in_app"]
    }
    bool active?=true
    text target_template?
    json config?
  }

  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "key", op: "asc"}]}
    {type: "btree", field: [{name: "channel_type"}]}
  ]
  guid = "iu36C_HkzQNqI6qlsKygRHTlSbE"
}

table "nr_preference" {
  auth = false

  schema {
    int id
    timestamp created_at?=now
    timestamp updated_at?
    text user_id filters=trim
    int channel_id {
      table = "nr_channel"
    }
    text topic filters=trim|lower
    bool enabled?=true
  }

  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "user_id"}]}
    {type: "btree", field: [{name: "topic"}]}
    {type: "btree", field: [{name: "channel_id"}]}
  ]
  guid = "D5fw9S2cMEHs6Apsxj7ZnxhN9VI"
}

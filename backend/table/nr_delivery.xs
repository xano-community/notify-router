table "nr_delivery" {
  auth = false

  schema {
    int id
    timestamp created_at?=now
    text user_id filters=trim
    int channel_id {
      table = "nr_channel"
    }
    text topic filters=trim|lower
    text subject? filters=trim
    text body?
    enum status?="queued" {
      values = ["queued", "sent", "failed", "skipped"]
    }
    text error?
    timestamp sent_at?
    json metadata?
  }

  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "user_id"}]}
    {type: "btree", field: [{name: "topic"}]}
    {type: "btree", field: [{name: "status"}]}
    {type: "btree", field: [{name: "created_at", op: "desc"}]}
  ]
  guid = "OqThXZ_doZGLTEDlopf-tr3Ln3A"
}

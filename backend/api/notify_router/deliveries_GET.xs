// List deliveries with filters.
query "deliveries" verb=GET {
  api_group = "NotifyRouter"

  input {
    text user_id? filters=trim
    text topic? filters=trim|lower
    text status? filters=trim|lower
    int page?=1 filters=min:1
    int per_page?=25 filters=min:1|max:200
  }

  stack {
    db.query "nr_delivery" {
      where = $db.nr_delivery.user_id ==? $input.user_id && $db.nr_delivery.topic ==? $input.topic && $db.nr_delivery.status ==? $input.status
      sort = {created_at: "desc"}
      return = {
        type: "list",
        paging: {page: $input.page, per_page: $input.per_page, totals: true}
      }
    } as $deliveries
  }

  response = $deliveries
  guid = "T9ioI1sVKUhP2l5kNd4OEkWiRf4"
}

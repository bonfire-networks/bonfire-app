# `Bonfire.Social.APActivities`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/ap_activities.ex#L1)

A special type of activity object that stores federated JSON data as-is.

This module is used for any object type that isn't recognized or isn't implemented by an extension.
It provides functionality to handle ActivityPub activities, particularly for receiving and creating activities.

# `ap_publish_activity`

# `ap_receive`

Creates an `APActivity` from the given character, activity, and object.

This function handles various patterns of input data to create an APActivity.

## Parameters

  - character: The character (user) creating the activity.
  - activity: The activity data.
  - object: The object data.
  - public: A boolean indicating whether the activity is public (optional).

## Examples

    iex> character = %Character{id: "user123"}
    iex> activity = %{"type" => "Create", "object" => %{"content" => "Hello, world!"}}
    iex> object = %{"type" => "Note"}
    iex> ap_receive(character, activity, object)
    {:ok, %APActivity{}}

    iex> ap_receive(character, activity, object, true)
    {:ok, %APActivity{}}

# `ap_receive_activity`

Receives and processes an ActivityPub activity.

This function is used to handle incoming federated activities.

## Parameters

  - creator: The character (user) associated with the activity.
  - activity: The ActivityPub activity.
  - object: The object associated with the activity.

## Examples

    iex> creator = %Character{id: "user123"}
    iex> activity = %{data: %{"type" => "Create"}}
    iex> object = %{data: %{"type" => "Note", "content" => "Hello, fediverse!"}}
    iex> Bonfire.Social.APActivities.ap_receive_activity(creator, activity, object)
    {:ok, %APActivity{}}

# `federation_module`

Object types we keep whole as an `APActivity` rather than mapping onto a native type, so a custom preview can render the parts a native type would drop.

Claiming a type here beats any other module that handles one of the same document's OTHER types: a `["Note", "Preparation"]` recipe is a `Preparation` we keep whole, not a `Note` with the recipe discarded.

This is also the fallback for any activity type nobody else handles.

# `filter_by_type`

# `filter_exclude_type`

# `preload_nested_objects`

Preloads nested objects referenced by pointer_id, ap_id, or ap_actor_id in APActivity JSON fields.
This function automatically detects ALL fields containing such IDs and bulk loads them to avoid n+1 queries.

# `query_module`

# `reference_nested_objects`

Turns the AP ids that the fields of an object hold into the references the JSON of an APActivity keeps.

The objects nested in an object's fields were stored on their own when it was ingested (`ActivityPub.Federator.NestedObjects`), which left their AP ids in the fields. A reference is what `preload_nested_objects/2` and the cards load the object by: the pointer of the object when it has one, else its ActivityPub id. Which fields hold objects is the document's `@context`'s to say (`ActivityPub.Federator.NestedObjects.Terms`). An id that is not a stored object stays as it is.

# `schema_module`

---

*Consult [api-reference.md](api-reference.md) for complete listing*

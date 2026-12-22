# Events

## Creating an event

1. Go to the events page and select "New event". The event form opens in the composer.

2. Fill in the fields:
   - **Title & Description:** the name of the event and something about what the event is, and who it is for...
   - **Starts:** the date and time it starts. This is required. Bonfire uses your device's time zone for the times you enter. 
   - **Ends:** the date and time it ends, if you want to specify. 
   - **Place:** the name and address of where the event will happen. Bonfire looks up the place, so that the event shows on the events map and can be listed for nearby users. If Bonfire can't find it, the event is still posted, but without a pin on the map. On the event page, the place links to a search for it on OpenStreetMap. For an online event, put its link here instead: the event page shows it as "Online".

3. To add a picture, select "Upload an attachment". If you add more than one, select "Set as cover" on the one to show first. 
Describe each picture in "Describe this file for accessibility".

4. Under "Who can see and attend", pick one:
    - **Open:** anyone can see the event and attend.
    - **Ask to attend:** anyone can see the event, people can request to attend, and you approve who goes on the guestlist.
    - **Local community:** only people on your instance can see the event and attend.
    - **Private:** only the people you invite or mention can see the event and attend.

   For more control, select "Custom boundaries" at the end of the list. Choose who can see the event as for a post, then choose who can attend under "Who can attend":
    - **Anyone:** anyone who can see the event, including people on other servers.
    - **Users of this instance:** only people on your instance.
    - **On request:** anyone can ask to attend, and you approve them.
    - **Invite only:** only the people you invite. You can pick this only if the event isn't shown to everyone or to your whole instance.

   With "Invite only", the "Who can invite" option lets you choose who can invite more people:
   - **Only organisers:** only you and the other organisers.
   - **Organisers and the people they invite:** people you invite can invite others too, but those they invite can't.
   - **Anyone invited:** everyone invited can invite others, who can invite others in turn. You don't control who gets invited.
   - **Anyone who can see it:** everyone who can see the event can invite others to it.

4. **Invite people:** select "Add people" and search and select people or circles. If you pick a circle, everyone in it is invited. You can also invite more people later.

5. Select "Post". A "Posted!" message appears, with a "Show" link to your event.

> **Note:** If you don't see "New event", your instance doesn't allow people to create events. Ask an admin.

### Editing or deleting an event

Open the event's more-actions menu. Select "Edit" to change its title and text, or "Delete" to remove the event.

### What you can't do yet

- An event can have a place or an online link, not both. For an event that has both, put the address in Place and the link in the description.
- After you post an event, "Edit" changes only its title and text. You can't yet change its time, place or who can attend. To change those, delete the event and create it again.
- You can't mark an event as cancelled, but you can delete it.
- You can't yet limit how many people attend or make an event repeat.

## Finding events near you

### Events on a map

On the events page, select the "Map" button next to "List" and "Tiles". The map shows upcoming events that have a place, from your instance and from other servers such as Mobilizon. Each pin opens the event's name and place, with a link to the event. When you move or zoom the map, it shows the events in that area.

You need to be signed in to see the map. If you see "Maps are not set up on this instance", ask an admin. You can change how the map looks with the "Map style" setting.

### Nearby

Use the "Nearby" filter on the events page to see only events close to a place:

1. Type a place and select "Search here", or select "Detect location" to let your browser share where you are. If your profile has a location, Bonfire uses it until you pick another.
2. Under "Distance", pick 10, 25, 50 or 100 km (or miles, if you use imperial units). "Any" turns the filter off.
3. Keep "Include things with no place" on to also see events without a place, such as online ones.

To see nearby events each time you open the events page, set "Events near me" in your settings. This needs a saved location.

## Events with people on other software

Bonfire events work with Mobilizon, Friendica and Gancio, which have events too. Each one handles events a little differently, so what people see depends on where they are.

### Your Bonfire events, seen from other software

- **Mobilizon:** people see your event with its details and can join it. Bonfire accepts them, and they can change their mind. On an "Ask to attend" event, their join comes to you as a request to accept or decline.
- **Friendica:** people can answer going, interested or not going, and take their answer back. If someone on Friendica asks to attend your event, Friendica shows them as attending straight away, before you have approved them.
- **"Private" events** go only to the people you invite. An invited Friendica user can see the event and answer it.
- **"Local community" events** can't be seen from Mobilizon or Friendica, and Bonfire doesn't send them to your followers there.

### RSVPing to events created by other software

- **Mobilizon:** you see the event with its details, its picture and its online link. When you say you are going, the organiser accepts you and Mobilizon lists you as a participant. Mobilizon has no "interested": if you change from going to interested, Mobilizon takes you off its list and only Bonfire keeps you as "interested". If the event asks people to request to attend, your answer stays a request until the organiser decides. If they accept, you are then listed as going. If they decline, the request goes away.
- **Friendica:** you see the event with its details. When you answer going, interested or not going, the organiser sees your answer. If a Friendica user invites you to a private event, only you can see it on Bonfire, and the organiser gets your answer.
- **Gancio:** you see the event with its details, its picture and its online link. Gancio sends nothing back when you answer, so your answer is only kept on Bonfire. Events not yet published on Gancio can't be seen.

#### Who sees your RSVP

When you RSVP or indicate your interest to an event, only its organiser sees it, on Bonfire, Mobilizon and Friendica. Other people don't see your name in the list of attendees.

### Invitations

To invite people to an event you created, open it and select "Invite". Pick people or circles, then select "Send invitations". A circle's members are invited when you send, so people you add to the circle later aren't invited. You can invite people on other servers, such as Friendica, to events hosted on your own Bonfire server. You can't yet invite people to an event created on another server. To bring someone along, ask an organiser to invite them.

The following stb-tester automated script knows how to navigate a set-top box's
double-carousel menu like a human user would: By identifying the current
selection and the target location, then pressing the appropriate keys to
navigate directly to the target.

This script navigates to the BBC iPlayer, then to the 4oD and Demand5 players:

    from players import find_player

    find_player("images/iPlayer-selected.png",
                "images/iPlayer-unselected.png")
    find_player("images/4oD-selected.png",
                "images/4oD-unselected.png")
    find_player("images/Demand5-selected.png",
                "images/Demand5-unselected.png")

(iPlayer-selected.png: <img src="images/find-player/iPlayer-selected.png">  
iPlayer-unselected.png: <img src="images/find-player/iPlayer-unselected.png">)

`find_player` uses the *unselected* image to find the player's location on the
screen, and the *selected* image to know that it has reached the player. [Watch
it in action here](https://vimeo.com/53212708).

The implementation of `find_player` follows, with error-handling and support
for multiple pages removed for simplicity (or see the [full implementation](
players.py)).

Note that "any-player-selected.png" is an image of the blue selection, cropped
such that it will match any player: <img src="images/find-player/any-player-selected.png">

    import time
    import stbt

    def find_player(selected_image, unselected_image):
        """Navigates to the specified player.

        Precondition: In the OnDemand Players screen.

        Uses `unselected_image` to find where the player is on screen;
        navigates there;
        uses `selected_image` to know that it has reached the player.
        """

        while not stbt.match(selected_image):
            target = stbt.match(unselected_image)
            source = stbt.wait_for_match("images/any-player-selected.png")
            stbt.press(_next_key(source.position, target.position))
            _wait_for_selection_to_move(source)

    def _wait_for_selection_to_move(source):
        # Wait for selection to start moving:
        assert stbt.wait_until(
            lambda: stbt.match("images/any-player-selected.png").position
                    != source.position)

        # Wait for selection to stop moving:
        stbt.wait_for_match("images/any-player-selected.png",
                            consecutive_matches=2)

    def _next_key(source, target):
        """Returns the key to press to get closer to the target position."""
        if _less(target.x, source.x):
            return "CURSOR_LEFT"
        if _less(source.y, target.y):
            return "CURSOR_DOWN"
        if _less(target.y, source.y):
            return "CURSOR_UP"
        if _less(source.x, target.x):
            return "CURSOR_RIGHT"

    def _less(a, b, tolerance=20):
        """An implementation of '<' with a tolerance of what is considered equal."""
        return a < (b - tolerance)

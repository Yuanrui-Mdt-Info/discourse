import { click, render } from "@ember/test-helpers";
import { module, test } from "qunit";
import ReviewableQueuedPost from "discourse/components/reviewable/queued-post";
import { setupRenderingTest } from "discourse/tests/helpers/component-test";

module("Integration | Component | Reviewable | QueuedPost", function (hooks) {
  setupRenderingTest(hooks);

  test("a queued video can be previewed with watched words highlighted", async function (assert) {
    const reviewable = {
      payload: {},
      cooked:
        '<p>Flagged</p><div class="video-placeholder-container" data-video-src="/uploads/clip.mp4"></div>',
      reviewable_scores: [
        { reason_type: "watched_word", reason_data: "Flagged" },
      ],
    };

    await render(
      <template><ReviewableQueuedPost @reviewable={{reviewable}} /></template>
    );

    assert.dom(".post-body mark").hasText("Flagged");
    assert.dom(".post-body video").doesNotExist();
    await click(".post-body .video-placeholder-overlay");
    assert
      .dom(".post-body video[controls] source")
      .hasAttribute("src", "/uploads/clip.mp4");
  });
});

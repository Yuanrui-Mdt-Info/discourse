import { withPluginApi } from "discourse/lib/plugin-api";
import { decorateVideoPlaceholders } from "discourse/lib/video-placeholders";

export default {
  initialize(owner) {
    withPluginApi((api) => {
      api.decorateCookedElement(
        (element, helper) => {
          if (helper) {
            decorateVideoPlaceholders(
              element,
              owner.lookup("service:capabilities")
            );
          }
        },
        { onlyStream: true }
      );
    });
  },
};

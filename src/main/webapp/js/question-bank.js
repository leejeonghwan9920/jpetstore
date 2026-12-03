/*
 *    Copyright 2010-2026 the original author or authors.
 *
 *    Licensed under the Apache License, Version 2.0 (the "License");
 *    you may not use this file except in compliance with the License.
 *    You may obtain a copy of the License at
 *
 *       https://www.apache.org/licenses/LICENSE-2.0
 *
 *    Unless required by applicable law or agreed to in writing, software
 *    distributed under the License is distributed on an "AS IS" BASIS,
 *    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 *    See the License for the specific language governing permissions and
 *    limitations under the License.
 */
(function () {
  "use strict";
  var nav = document.querySelector(".LicenseProductNav");
  if (!nav) { return; }
  var storageKey = "jpetstore.questionBank.scroll";
  try {
    var saved = window.sessionStorage.getItem(storageKey);
    window.sessionStorage.removeItem(storageKey);
    if (saved) {
      var position = JSON.parse(saved);
      if (position.url === window.location.pathname + window.location.search
          && Date.now() - position.savedAt < 15000 && Number.isFinite(position.top) && position.top >= 0) {
        window.requestAnimationFrame(function () { window.scrollTo(0, position.top); });
      }
    }
  } catch (ignored) {
    // Navigation still works when this browser disables session storage.
  }
  nav.addEventListener("click", function (event) {
    var link = event.target.closest("a");
    if (!link || event.defaultPrevented || event.button !== 0 || event.ctrlKey || event.metaKey
        || event.shiftKey || event.altKey || link.target === "_blank") { return; }
    var destination = new URL(link.href, window.location.href);
    if (destination.origin !== window.location.origin) { return; }
    try {
      window.sessionStorage.setItem(storageKey, JSON.stringify({
        url: destination.pathname + destination.search,
        top: window.scrollY,
        savedAt: Date.now()
      }));
    } catch (ignored) {
      // Keep ordinary links usable even without browser storage.
    }
  });
}());

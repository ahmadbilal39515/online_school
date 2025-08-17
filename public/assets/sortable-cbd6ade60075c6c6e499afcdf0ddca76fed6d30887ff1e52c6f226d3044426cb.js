$(document).on("turbolinks:load sortable:reload", function() {
  let originalMilestone = null;
  $('.badge_tasks.sortable').sortable({
    connectWith: ".badge_tasks",
    placeholder: 'badge-task-placeholder',
    tolerance: "pointer",
    axis: 'y',
    items: '.badge-task, .launch, .close', // ✅ Support all item types
    handle: '.drag-handle',
    cursor: 'ns-resize',

    start: function(event, ui) {
      ui.placeholder.height(ui.item.outerHeight());
      originalMilestone = ui.item.closest(".milestone");
    },

    update: function(e, ui) {
      if (this === ui.item.parent()[0]) {
        const resource_id = ui.item.data('resource-id');
        const milestone_element = ui.item.closest('.milestone');
        const milestone_id = milestone_element.data('resource-id');
        const badge_id = milestone_element.closest('article').data('resource-id');
        const school_id = milestone_element.data('school-id');
        const studio_id = milestone_element.data('studio-id');
        const position = ui.item.index() + 1;

        let itemType = ui.item.hasClass('badge-task') ? 'badge_task' :
                      ui.item.hasClass('close-challenge') ? 'close' :
                      'launch'; // fallback/default

        const pluralMap = {
          'badge_task': 'badge_tasks',
          'launch': 'launches',
          'close': 'closes'
        };

        const routeSegment = pluralMap[itemType];

        if (!routeSegment) {
          console.error("Unrecognized item type:", itemType);
          return;
        }

        const positionActionUrl = `/schools/${school_id}/studios/${studio_id}/badge_mgmt/badges/${badge_id}/milestones/${milestone_id}/sorting/${resource_id}`;

        const fromMilestoneId = originalMilestone?.data('resource-id');
        const toMilestoneId = milestone_id;


        const payload = {};
        payload[itemType] = {
          position: position,
          from_milestone_id: fromMilestoneId,
          milestone_id: toMilestoneId
        };


        $.ajax({
          type: 'PATCH',
          url: positionActionUrl,
          dataType: 'json',
          contentType: 'application/json',
          data: JSON.stringify(payload), // serialize properly
          headers: {
            'X-CSRF-Token': $('meta[name="csrf-token"]').attr('content')
          },
          success: function(response) {
            console.log(`${itemType} position updated:`, response);
          },
          error: function(xhr) {
            console.error(`Error updating ${itemType} position:`, xhr.responseText);
          }
        });
      }
    },

    stop: function(e, ui) {
      ui.item.removeAttr("style");

      const newMilestone = ui.item.closest(".milestone");

      const updateCount = (milestone) => {
        if (!milestone || milestone.length === 0) return;
        const count = milestone.find(".badge_tasks").children('.badge-task, .launch, .close').length;
        milestone.find(".challenges-trigger--number").text(count);
      };

      updateCount(originalMilestone);
      if (!newMilestone.is(originalMilestone)) updateCount(newMilestone);

      originalMilestone = null;
    }
  });

  // Re-sort the challenges within each .badge_tasks container
  $('.badge_tasks').each(function() {
    const container = $(this);
    const challenges = container.children('.badge-task, .launch, .close');

    if (challenges.length > 0) {
      const sorted = challenges.toArray().sort(function(a, b) {
        const posA = $(a).data('position') || 0;
        const posB = $(b).data('position') || 0;
        return posA - posB;
      });
      sorted.forEach(el => container.append(el));
    } else {
      console.warn("No challenges found in .badge_tasks container.");
    }
  });

  $('.milestones.sortable').sortable({
    connectWith: ".milestone",
    placeholder: 'milestone-placeholder',
    tolerance: "pointer",
    axis: 'y',
    items: '.milestone',
    handle: '.milestone-header .drag-handle',
    cursor: 'ns-resize',
    helper: 'clone',
    start: function(event, ui) {
      ui.placeholder.height(ui.item.outerHeight());
    },
    update: function(e, ui) {
      var milestone_id = ui.item.data('resource-id');
      var action = ui.item.data('position-action');
      var position = ui.item.index() + 1;

      return $.ajax({
        type: 'PATCH',
        beforeSend: function(xhr) {
          xhr.setRequestHeader('X-CSRF-Token', $('meta[name="csrf-token"]').attr('content'))
        },
        url: action,
        dataType: 'json',
        data: {
          milestone: {
            position: position
          }
        }
      });
    }
  });
});

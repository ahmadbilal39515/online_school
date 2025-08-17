$(document).on("turbolinks:load", function () {
  const $table = $(".backend-table");

  if ($table.length) {
    // Show spinner initially for first load
    $("#loading-spinner").show();
    $table.tablesorter({
      theme: "jt",
      widgets: ["filter"],
      widgetOptions: {
        filter_columnFilters: true,
        filter_placeholder: { search: "Search..." },
        filter_reset: ".reset"
      }
    });

    // Determine table type and column configuration
    const tableId = $table.attr('id');
    const isEveryoneTable = tableId === 'everyone-table';
    const tbodyId = isEveryoneTable ? 'everyone-table-body' : 'users-table-body';
    
    const columnKeys = isEveryoneTable ? [
      "first_name",
      "last_name", 
      "email",
      "computed_user_type",
      "main_school_name",
      "computed_primary_studio",
      null
    ] : [
      "first_name",
      "last_name",
      "computed_user_type",
      "computed_primary_studio",
      null
    ];

    // Always use AJAX mode for server-side pagination, sorting, and filtering
    $table.tablesorterPager({
      container: $(".pager"),
      size: 20,
      serverSideSorting: true,
      ajaxUrl: window.location.pathname + "?page={page}&size={size}",

      customAjaxUrl: function (table, url) {
        const filters = $.tablesorter.getFilters(table) || [];
        const sortList = table.config.sortList || [];

        const currentParams = new URLSearchParams(window.location.search);
        const preservedParams = [];

        // Keep important parameters that should persist across AJAX requests
        ['archived', 'context'].forEach(param => {
          if (currentParams.has(param)) {
            preservedParams.push(`${param}=${currentParams.get(param)}`);
          }
        });

        const filterParams = filters
          .map((val, i) => {
            const key = columnKeys[i];
            return key && val ? `${key}=${encodeURIComponent(val)}` : null;
          })
          .filter(Boolean)
          .join("&");

        // Combine all parameters
        const allParams = [...preservedParams];
        if (filterParams) {
          allParams.push(filterParams);
        }

        if (allParams.length > 0) {
          url += (url.includes("?") ? "&" : "?") + allParams.join("&");
        }

        if (sortList.length > 0) {
          const [columnIndex, directionCode] = sortList[0];
          const key = columnKeys[columnIndex];
          const direction = directionCode === 0 ? "asc" : "desc";

          // For everyone table, only allow sorting on basic columns (not computed ones)
          const allowedSortColumns = isEveryoneTable ?
            ["first_name", "last_name", "email"] :
            columnKeys.filter(k => k !== null);

          if (key && allowedSortColumns.includes(key)) {
            url += `&sort=${key}&direction=${direction}`;
          }
        }

        return url;
      },

      ajaxObject: {
        dataType: "json",
        beforeSend: function() {
          // Show loading spinner
          $("#loading-spinner").show();
        },
        complete: function() {
          // Hide loading spinner
          $("#loading-spinner").hide();
        }
      },

      ajaxProcessing: function (data) {
        if (!data || !data.rows) return [0, [], null];
        $(`#${tbodyId}`).html(data.rows);
        return [data.total, [], null];
      },

      output: "{startRow} - {endRow} / {totalRows} users",
      updateArrows: true,
      pageReset: 0
    });

    $table.bind("filterEnd", function () {
      $table.trigger("pageSet", [0]);
      $table.trigger("pageAndSize");
    });
  }
});
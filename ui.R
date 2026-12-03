library(shiny)
library(colourpicker)

fluidPage(

  tags$head(
    tags$style(HTML("
      /* Page background */
      body {
        background: linear-gradient(
          to bottom,
          #a9dced 0%,
          #e8f4f6 35%,
          #ffffff 85%
        );
        background-attachment: fixed;
        color: #405363;
        font-family: Arial, sans-serif;
        padding-bottom: 35px;
      }

      .container-fluid {
        max-width: 1300px;
        margin: 0 auto;
        padding: 25px;
      }

      /* Page title */
      h2 {
        color: #208cb3;
        font-weight: bold;
        margin-bottom: 25px;
        text-shadow: 0 1px 0 white;
      }

      h4 {
        color: #208cb3;
        font-size: 16px;
        font-weight: bold;
        margin-top: 25px;
        margin-bottom: 18px;
      }

      /* Sidebar */
      .well {
        background: linear-gradient(
          to bottom,
          #ffffff,
          #eeeeee
        );
        border: 1px solid #c7d9de;
        border-radius: 22px;
        padding: 24px;
        box-shadow:
          0 8px 22px rgba(62, 104, 120, 0.12),
          inset 0 1px 0 white;
      }

      /* Plot and playback panel */
      .plot-card {
        background: linear-gradient(
          to bottom,
          #ffffff,
          #f4f6f7
        );
        border: 1px solid #c7d9de;
        border-radius: 22px;
        padding: 22px;
        box-shadow:
          0 8px 22px rgba(62, 104, 120, 0.12),
          inset 0 1px 0 white;
      }

      #plot {
        border-radius: 14px;
        overflow: hidden;
        background: white;
        margin-bottom: 20px;
      }

      /* Input labels */
      .control-label {
        color: #5c7280;
        font-size: 13px;
        font-weight: 600;
        margin-bottom: 10px;
      }

      .shiny-input-container {
        max-width: 100%;
        margin-bottom: 22px;
      }

      /* Dropdown menu */
      .selectize-input,
      .selectize-input.full,
      .selectize-input.input-active {
        background: linear-gradient(
          to bottom,
          #e0e4e6,
          #ffffff
        );
        border: 1px solid #c4d0d5;
        border-radius: 20px;
        padding: 10px 14px;
        color: #405363;
        box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.08);
      }

      .selectize-dropdown {
        border: 1px solid #c4d0d5;
        border-radius: 12px;
        overflow: hidden;
      }

      .selectize-dropdown .active {
        background: #e0f3fa;
        color: #187fa5;
      }

      /* Slider track */
      .irs--shiny .irs-line {
        top: 25px;
        height: 12px;
        border: 1px solid #c3cbd0;
        border-radius: 20px;
        background: linear-gradient(
          to bottom,
          #bfc6cb,
          #f5f7f8
        );
        box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.12);
      }

      /* Selected section */
      .irs--shiny .irs-bar {
        top: 25px;
        height: 12px;
        border-top: 1px solid #79b9d0;
        border-bottom: 1px solid #79b9d0;
        background: linear-gradient(
          to bottom,
          #c5efff,
          #66b9d9
        );
      }

      .irs--shiny .irs-bar--single {
        border-radius: 20px 0 0 20px;
      }

      /* Draggable slider knob */
      .irs--shiny .irs-handle {
        top: 20px;
        width: 22px;
        height: 22px;
        border: 1px solid #7eb6c9;
        border-radius: 50%;
        background: linear-gradient(
          to bottom,
          #ffffff 0%,
          #f1f5f6 50%,
          #c6d3d9 100%
        );
        box-shadow:
          0 2px 5px rgba(0, 0, 0, 0.18),
          inset 0 1px 1px white;
      }

      .irs--shiny .irs-handle:hover,
      .irs--shiny .irs-handle.state_hover {
        background: linear-gradient(
          to bottom,
          #ffffff,
          #bce7f6
        );
        border-color: #2699c0;
      }

      /* Current slider value */
      .irs--shiny .irs-single,
      .irs--shiny .irs-from,
      .irs--shiny .irs-to {
        background: #278fb4;
        color: white;
        border-radius: 10px;
        padding: 2px 8px;
        font-size: 11px;
      }

      /* Minimum and maximum labels */
      .irs--shiny .irs-min,
      .irs--shiny .irs-max {
        background: #e8eef1;
        color: #607783;
        border-radius: 8px;
      }

      .irs--shiny .irs-grid-text {
        color: #718590;
        font-size: 10px;
      }

      .irs--shiny .irs-grid-pol {
        background: #c3d3db;
      }

      /* Text fields and color inputs */
      input.form-control {
        border-radius: 20px;
        border: 1px solid #c4d0d5;
        background: linear-gradient(
          to bottom,
          #dce1e4,
          #ffffff
        );
        box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.08);
      }

      /* Play and pause button */
      .btn-default,
      .btn-primary {
        background: linear-gradient(
          to bottom,
          #ffffff 0%,
          #f3f7f8 50%,
          #dce8ed 100%
        );
        color: #208cb3;
        border: 1px solid #9fc8d6;
        border-radius: 22px;
        padding: 10px 25px;
        font-weight: bold;
        box-shadow:
          0 2px 4px rgba(0, 0, 0, 0.10),
          inset 0 1px 0 white;
      }

      .btn-default:hover,
      .btn-primary:hover {
        background: linear-gradient(
          to bottom,
          #ffffff,
          #ccecf8
        );
        color: #126b8d;
        border-color: #5baac7;
      }

      /* Curve description */
      .curve-description {
        padding: 14px;
        margin: 12px 0 20px;
        border: 1px solid #c9e3ec;
        border-radius: 14px;
        background: #edf8fc;
        color: #476575;
        font-size: 13px;
        line-height: 1.6;
      }

      /* Light-gray styling for the two bottom sliders */
      .plot-card .irs--shiny .irs-line {
        background: linear-gradient(
          to bottom,
          #e1e1e1,
          #fafafa
        );
        border-color: #d5d5d5;
        box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.06);
      }

      .plot-card .irs--shiny .irs-bar {
        background: linear-gradient(
          to bottom,
          #eeeeee,
          #c9c9c9
        );
        border-color: #bfbfbf;
      }

      .plot-card .irs--shiny .irs-handle {
        background: linear-gradient(
          to bottom,
          #ffffff,
          #e3e3e3
        );
        border-color: #bcbcbc;
        box-shadow:
          0 2px 4px rgba(0, 0, 0, 0.10),
          inset 0 1px 1px white;
      }

      .plot-card .irs--shiny .irs-handle:hover,
      .plot-card .irs--shiny .irs-handle.state_hover {
        background: linear-gradient(
          to bottom,
          #ffffff,
          #d5d5d5
        );
        border-color: #aaaaaa;
      }

      .plot-card .irs--shiny .irs-single,
      .plot-card .irs--shiny .irs-from,
      .plot-card .irs--shiny .irs-to {
        background: #e2e2e2;
        color: #505050;
      }

      .plot-card .irs--shiny .irs-min,
      .plot-card .irs--shiny .irs-max {
        background: #f0f0f0;
        color: #666666;
      }

      .plot-card .irs--shiny .irs-grid-text {
        color: #777777;
      }

      .plot-card .irs--shiny .irs-grid-pol {
        background: #d5d5d5;
      }

      @media (max-width: 767px) {
        .container-fluid {
          padding: 15px;
        }

        .plot-card {
          padding: 15px;
        }
      }
    "))
  ),

  # Keep the existing time-seeking behavior
  tags$script(HTML("
    $(document).on('shiny:connected', function() {
      var slider = $('#time').data('ionRangeSlider');

      if (!slider) return;

      var originalChange = slider.options.onChange;

      slider.update({
        onChange: function(data) {
          if (originalChange) {
            originalChange.call(this, data);
          }

          Shiny.setInputValue(
            'time_seek',
            data.from,
            {priority: 'event'}
          );
        }
      });
    });
  ")),

  titlePanel("Cycloidal Curves"),

  sidebarLayout(

    sidebarPanel(

      selectInput(
        "type",
        "Curve type",
        choices = c(
          "Hypotrochoid" = "hypo",
          "Epitrochoid" = "epi",
          "Pericycloid"= "peri",
          "Evolvent" = "evol",
          "Cycloid" = "cyc"
        )
      ),
      uiOutput("curve_description"),

      h4("Curve Parameters"),

      sliderInput(
        "R", "Fixed-circle radius (R)",
        min = 1, max = 10, value = 3, step = 0.1
      ),

      sliderInput(
        "r", "Rolling-circle radius (r)",
        min = 0.1, max = 10, value = 1, step = 0.1
      ),

      sliderInput(
        "d", "Tracing-point distance (d)",
        min = 0, max = 10, value = 1, step = 0.1
      ),
      actionButton(
        "make_cycloid",
        "Trace circumference (d = r)"
      ),
      h4("Appearance"),
#Michele's code
      selectInput(
        "art_palette",
        "Quick art palette",
        choices = c(
          "Manual pick" = "manual",
          "Sunset Coral & Navy" = "sunset",
          "Mint & Plum" = "mint_plum",
          "Gold & Teal" = "gold_teal"
        )
      ),
      tags$div(
        class = "art-tip-box",
        tags$strong("Art Tip: "),
        "Pick two colors that contrast so the loops ",
        "and overlapping lines are easy to see while it draws."
      ),#End of Michele's code
      colourInput(
        "circle_color",
        "Rolling circle color",
        value = "#3B82F6",
        showColour = "both"
      ),

      colourInput(
        "curve_color",
        "Traced curve color",
        value = "#E85D75",
        showColour = "both"
      )
    ),

   mainPanel(
    div(
      class = "plot-card",

      plotOutput(
        "plot",
        height = "550px"
      ),

      sliderInput(
        "duration",
        "Duration to complete the entire curve",
        min = 1,
        max = 100,
        value = 10,
        step = 1,
        post = " s",
        width = "100%"
      ),

      sliderInput(
        "time",
        "Time elapsed",
        min = 0,
        max = 10,
        value = 0,
        step = 0.1,
        post = " s",
        width = "100%"
      ),

      actionButton(
        "play_pause",
        "Play",
        icon = icon("play")
      )
    )
  )
)
)

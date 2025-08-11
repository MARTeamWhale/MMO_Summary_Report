
# Helper script to run BaleenWhale_Summary_Report.Rmd

# load packages
library(pacman)
pacman::p_load(here, knitr)

################################################################################ 

# SET PARAMETERS

# required:

year =   #year of survey
ship_name = ""     #name of ship
cruise_no = ""     #cruise number/code
MMO_type = ""     #MMO team setup: Single, Double or Team
laptop_used =     # TRUE or FALSE
tablet_used =     # TRUE or FALSE

################################################################################

# don't need to modify anything below

# define function
render_report = function(
    year,ship_name,cruise_no,MMO_type,laptop_used,tablet_used) {
  
  rmarkdown::render(here("summary_report","MMO_Summary_Report.Rmd"), 
                    params = list(
                      year = year,
                      ship_name = ship_name,
                      cruise_no = cruise_no,
                      MMO_type = MMO_type,
                      laptop_used = laptop_used,
                      tablet_used = tablet_used,
                    ),
                    output_file = paste0(r"(R:\Science\CetaceanOPPNoise\CetaceanOPPNoise_1\Field_Data\)",year,"\\",cruise_no,
                                                "\\MMO\\","MMO_summary_report_", Sys.Date(), ".docx"))
}

# render report based on parameters set above
render_report(year,ship_name,cruise_no,MMO_type,laptop_used,tablet_used)
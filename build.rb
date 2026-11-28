# --------------------------------------------- #
#                   IMPORTS                     #
# --------------------------------------------- #

# --------------------------------------------- #
#                 ARGS PARSING                  #
# --------------------------------------------- #

# --------------------------------------------- #
#          TOOLS AND PATHS MANAGING             #
# --------------------------------------------- #
$ROOT = __dir__

require_relative "conf/paths.rb"
$PATHS = PATHS.get_current_paths()

require_relative "conf/tools.rb"
$TOOLS = TOOLS.get_current_tools()

require_relative "conf/includes.rb"
INCLUDES.include_project_configs()

# --------------------------------------------- #
#                 TARGET CALL                   #
# --------------------------------------------- #
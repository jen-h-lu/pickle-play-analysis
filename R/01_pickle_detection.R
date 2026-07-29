##################################################
# Pickle Play Analysis
# SMT Data Challenge
# Original SMT Data Challenge starter code is not included
# due to competition data restrictions.
#
# Script:
# Automated detection of baseball pickle plays
#
# Description:
# Collapses event-level baseball data into play-level
# sequences and identifies potential rundown events
# based on repeated defensive transitions.
##################################################

library(tidyverse)

# The original SMT starter code is not included
# due to competition data restrictions.
#
# Expected input:
# ball_events data frame containing:
# - game_string
# - play_per_game
# - ball_eventcode

# source("SMT_Data_Starter.R")

# Select Game ----

game_string <- "y1_d143_ADQ_ANI"

# Function for collapsing the ball_events ----

collapse_ball_events <- function(game_string_input = game_string) {
  
  filtered_ball_events <- ball_events %>% 
    filter(game_string == game_string_input) %>% 
    collect()
  
  collapsed_ball_events <- filtered_ball_events %>% 
    # Group by game string and play
    group_by(game_string, play_per_game) %>%
      # Concatenate the event codes for a play together into 1 string
      summarize(event_code_seq = paste(ball_eventcode, collapse = "_")) %>% 
    # Ungroup
    ungroup() %>% 
    # Use those event_code_seq to determine different events
    ## where there's a foul ball
    mutate(foul_ball = case_when(str_detect(event_code_seq, 
                                            # Foul ball sequence
                                            "1_4_5") ~ TRUE,
                                 .default = FALSE),
           ## and when there was a no contact
           no_contact = case_when(str_detect(event_code_seq,
                                             # Pitch-Catch sequence 
                                             "1_2_5") ~ TRUE,
                                  .default = FALSE
           ),
           ## When there's a pitch
           is_pitch = case_when(str_starts(event_code_seq,
                                           "1_") ~ TRUE,
                                .default = FALSE),
           
           ## find pickles
           is_pickle = case_when(str_count(event_code_seq, "_2_3") >= 3 ~ TRUE, 
                                 .default = FALSE),
           
           ## and ball in play
           ball_in_play = case_when(foul_ball ~ FALSE,
                                    no_contact ~ FALSE,
                                    # If it starts with a 6, it's a pickoff
                                    str_starts(event_code_seq,
                                               "6_") ~ FALSE,
                                    # Otherwise, ball is in play
                                    .default = TRUE)
           )
  
  # Return
  return(collapsed_ball_events)
}

# Run the collapse_ball_events function ----

test <- collapse_ball_events(game_string_input = game_string)


game_list <- unique(ball_events$game_string) # get list of all game strings
# apply function collapse_ball_events to each element of game_list, return a data frame
all_games <- map_dfr(game_list, collapse_ball_events) 
pickles <- all_games |>
  filter(is_pickle == TRUE)
# count num of 2_3 throw sequences
pickles <- pickles |>
  mutate(throw_seq_count = str_count(event_code_seq, "_2_3")) |>
  arrange(desc(throw_seq_count))



# Extract player_id pairs for each 2→3 transition in pickle plays

# Look at time stamp -> ball could be acquired and chase the out
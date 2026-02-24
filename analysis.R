# ==============================================================================
# BLACKBAUD CYBERATTACK – Difference-in-Differences Analysis
# ==============================================================================

library(tidyverse)
library(fixest)

# Create folders
dir.create("results", showWarnings = FALSE)
dir.create("figures", showWarnings = FALSE)

# ==============================================================================
# 1. LOAD & PREPARE DATA
# ==============================================================================

df <- read.csv("data.csv") %>%
  rename(
    hospital = Hospital,
    treated  = Attack.Status,
    expense  = Expense,
    year     = Year,
    post     = Expense.After.Attack
  ) %>%
  mutate(
    treated = as.numeric(treated),
    post    = as.numeric(post),
    log_expense = log(expense)
  )

df <- df %>%
  mutate(
    treated = as.numeric(treated),
    post    = as.numeric(post),
    log_expense = log(expense),
    
    treated_f = factor(
      treated,
      levels = c(0, 1),
      labels = c("Control (Not Attacked)", "Treated (Attacked)")
    ),
    
    post_f = factor(
      post,
      levels = c(0, 1),
      labels = c("Pre (2017–2019)", "Post (2020)")
    )
  )
# Sample summary
summary_stats <- df %>%
  group_by(treated, post) %>%
  summarise(
    observations = n(),
    mean_expense = mean(expense),
    .groups = "drop"
  )

write.csv(summary_stats, "results/descriptive_statistics.csv", row.names = FALSE)

# ==============================================================================
# 2. PARALLEL TRENDS CHECK (Pre-period only)
# ==============================================================================

pre_data <- df %>% filter(post == 0)

pre_trend_model <- lm(log_expense ~ year * treated, data = pre_data)

write.csv(
  tidy(pre_trend_model),
  "results/pretrend_test.csv",
  row.names = FALSE
)

# ==============================================================================
# 3. DIFFERENCE-IN-DIFFERENCES MODEL
# ==============================================================================

did_model <- feols(log_expense ~ treated:post | hospital + year, data = df)
library(broom)

results_table <- tidy(did_model) %>%
  mutate(
    term = case_when(
      term == "treated" ~ "Treated",
      term == "post" ~ "Post Period",
      term == "treated:post" ~ "Treatment Effect (DiD)",
      TRUE ~ term
    )
  )

write.csv(results_table,
          "results/did_results.csv",
          row.names = FALSE)


# ==============================================================================
# 4. VISUALIZATIONS
# ==============================================================================

trend_plot <- df %>%
  group_by(year, treated_f) %>%
  summarise(mean_expense = mean(expense), .groups = "drop")

p1 <- ggplot(trend_plot,
             aes(x = year,
                 y = mean_expense / 1e6,
                 color = treated_f,
                 group = treated_f)) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 2.5) +
  geom_vline(xintercept = 2020, linetype = "dashed") +
  labs(
    title = "Healthcare Expenses Before and After Blackbaud Attack",
    x = "Year",
    y = "Average Expense (Millions USD)",
    color = ""
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "bottom",
    plot.title = element_text(face = "bold")
  )

ggsave("figures/parallel_trends.png",
       plot = p1,
       width = 8,
       height = 5,
       bg = "white")

did_plot <- df %>%
  group_by(treated_f, post_f) %>%
  summarise(mean_expense = mean(expense), .groups = "drop")

p2 <- ggplot(did_plot,
             aes(x = post_f,
                 y = mean_expense / 1e6,
                 fill = treated_f)) +
  geom_bar(stat = "identity",
           position = position_dodge(width = 0.7),
           width = 0.6) +
  labs(
    title = "Difference-in-Differences Illustration",
    x = "",
    y = "Average Expense (Millions USD)",
    fill = ""
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "bottom",
    plot.title = element_text(face = "bold")
  )

ggsave("figures/did_visualization.png",
       plot = p2,
       width = 8,
       height = 5,
       bg = "white")
# ==============================================================================
# END
# ==============================================================================
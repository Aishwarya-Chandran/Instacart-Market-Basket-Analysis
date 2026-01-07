
library(tidyverse)


setwd("C:/Users/LOQ/Desktop/Instacart data")


orders <- read_csv("data/orders.csv")
products <- read_csv("data/products.csv")
order_products <- read_csv("data/order_products__prior.csv")


instacart <- order_products %>%
  inner_join(products, by = "product_id") %>%
  inner_join(orders, by = "order_id")


instacart_clean <- instacart %>%
  select(order_id, product_name, order_dow, order_hour_of_day) %>%
  mutate(
    order_dow = as.numeric(order_dow),
    order_hour_of_day = as.numeric(order_hour_of_day)
  )

library(arules)
transactions <-instacart_clean %>%
  group_by(order_id) %>%
  summarise(items = list(product_name)) %>%
  pull(items)
transactions <- as(transactions,"transactions")

summary(transactions)

rules <-apriori(
  transactions,
  parameter = list(supp =0.01, conf= 0.3)
)

inspect(head(sort(rules,by="lift"),10))

frequent_items <- eclat(
  transactions,
  parameter = list(supp = 0.01, maxlen = 3)
)

inspect(head(frequent_items,10))

rules_df <- as(rules,"data.frame")
head(rules_df)

rules_sorted <- rules_df[order(-rules_df$lift),]
head(rules_sorted,10)

getwd()

write.csv(rules_sorted,"instacart_asr.csv",row.names = FALSE)

library(arulesViz)

plot(head(sort(rules, by = "lift"), 10),
     method = "graph",
     engine = "htmlwidget")

library(ggplot2)

instacart_clean$order_hour_of_day <- as.numeric(instacart_clean$order_hour_of_day)

p_hour <- ggplot(instacart_clean, aes(x = order_hour_of_day)) +
  geom_bar(fill = "steelblue") +
  labs(
    title = "Orders by Hour of Day ",
    x = "Hour of Day",
    y = "Number of Orders"
  ) +
  theme_minimal()

print(p_hour)

ggsave("plots/order_by_hour.png",width = 8, height = 5, dpi = 300)

instacart_clean$order_dow <- factor(
  instacart_clean$order_dow,
  levels = 0:6,
  labels = c("Sunday", "Monday", "Tuesday", "Wednesday",
             "Thursday", "Friday", "Saturday")
)



p_day <- ggplot(instacart_clean, aes(x = order_dow)) +
  geom_bar(fill = "darkgreen") +
  labs(
    title = "Orders by Day of Week",
    x = "Day",
    y = "Number of Orders"
  ) +
  theme_minimal()

print(p_day)

ggsave("plots/order_by_day.png",width = 8, height = 5, dpi = 300)

library(dplyr)

product_demand <- instacart_clean %>%
  count(product_name, sort = TRUE)

head(product_demand, 10)

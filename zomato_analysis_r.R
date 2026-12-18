library(readxl) # import library

df<-read_excel(file.choose()) # choose the file

View(df_fixed) # view table

str(df_fixed) # display all table

head(df_fixed)  # visibility of top 6

dim(df_fixed)  #dimensions

sum(duplicated(df_fixed))   #find out duplicates

colSums(is.na(df_fixed)) #find null values

sum(is.na(df_fixed))*100 #total null values 


df_fixed$Cuisines[is.na(df_fixed$Cuisines)]<-"UnKnown"  # replace null

unique(df_fixed$`Restaurant ID`)   #unique number

unique(df_fixed$`Country_Code`)  #unique number

df_fixed$Price_bucket <-ifelse(
  is.na(df_fixed$`Average Cost for two`),"Blank",
  ifelse(df_fixed$`Average Cost for two` <=250,"0-250",
  ifelse(df_fixed$`Average Cost for two`<=500,"251-500",
  ifelse(df_fixed$`Average Cost for two` <=750, "501-750",
  ifelse(df_fixed$`Average Cost for two`<=1000, "751-1000",
  ifelse(df_fixed$`Average Cost for two`<=1500,"1001-1500",
  ifelse(df_fixed$`Average Cost for two` <=2000,"1501-2000",
  "2501+")))))))   #creating column 


library(readxl)
library(dplyr)  #data manipulation
library(tidyr)  #data cleaning 
library(ggplot2)  #data visualization"

install.packages(c("readxl", "dplyr", "tidyr", "ggplot2")) #install packages

df<-df%>% drop_na('Aggregate rating') #drop null values



View(df_fixed) # view table



library(dplyr)
library(tidyr)

colnames(df)  #check column names

View(df_fixed)


library(dplyr)
df_fixed%>%
  select(City,Cuisines,'Aggregate rating')  # city wise cuisines along with rating

df_fixed%>%
  select(City,`Restaurant ID`) # top 10 city by restaurant count


library(dplyr)
top_10 <-df_fixed%>%
  arrange(desc('city'))%>%
  slice_head(n=10)
View(top_10)    # create Top 10 cities


Top_cities <-df_fixed%>%
  count(City,sort = TRUE)%>%
  slice_head(n=10)

View(Top_cities)  # top 10 cities by restaurant count

Top_cuisines <-df_fixed%>%
  count(Cuisines,sort = TRUE)%>%
  slice_head(n=5)

View(Top_cuisines)   # top 5 cuisines by average_rating

length(unique(df_fixed$`Restaurant ID`))  #Total_restaurants

length(unique(df_fixed$Country_Code))  #Total_countries

length(unique(df_fixed$City))  #Total_cities

length(unique(df_fixed$Votes))  #Total votes

rating <-mean(df_fixed$`Aggregate rating`,na.rm = TRUE) 

print(rating) 

round(rating,2)  #Average rating 

View(df_fixed)

df_fixed<-df_fixed%>%
  relocate(
    Price_bucket,
    .after = `Average Cost for two`
  ) #location changing 


df_fixed<- df_fixed %>%
  mutate(
    Country_Name = case_when(
      Country_Code == 1 ~ "India",
      Country_Code == 14 ~ "Australia",
      Country_Code == 30 ~ "Brazil",
      Country_Code == 37 ~ "Canada",
      Country_Code == 94 ~ "Indonesia",
      Country_Code == 148 ~ "New Zealand",
      Country_Code == 162 ~ "Philippines",
      Country_Code == 166 ~ "Qatar",
      Country_Code == 184 ~ "Singapore",
      Country_Code == 189 ~ "South Africa",
      Country_Code == 191 ~ "Sri Lanka",
      Country_Code == 208 ~ "Turkey",
      Country_Code == 214 ~ "UAE",
      Country_Code == 215 ~ "United Kingdom",
      Country_Code == 216 ~ "United States",
      TRUE ~ "Unknown"
    )
  )  #creating the country name column 

View(df_fixed)


df_fixed<-df_fixed%>%
  relocate(
    Country_Name,
    .after = Country_Code
  ) #changing the position


library(dplyr)
top_country_Name <-df_fixed%>%
  count(Country_Name,sort = TRUE)%>%
  slice_head(n=10)

View(top_country_Name)  #Top 10 country by restaurant count


library(dplyr)
df_fixed%>%
  group_by(Currency)%>%
  summarise(
    Average_cost =mean(`Average Cost for two`,na.rm =TRUE)
  )  # Country_wise average cost

df_fixed <- df_fixed %>%
  mutate(
    Currency_symbol = case_when(
      Country_Name == "India" ~ "₹",
      Country_Name == "Australia" ~ "$",
      Country_Name == "Brazil" ~ "R$",
      Country_Name == "Canada" ~ "$",
      Country_Name == "Indonesia" ~ "IDR",
      Country_Name == "NewZealand" ~ "$",
      Country_Name == "Philippines" ~ "₱",
      Country_Name == "Qatar" ~ "QR",
      Country_Name == "Singapore" ~ "S$",
      Country_Name == "SouthAfrica" ~ "R",
      Country_Name == "SriLanka" ~ "LKR",
      Country_Name == "Turkey" ~ "TL",
      Country_Name == "UAE" ~ "AED",
      Country_Name == "UnitedKingdom" ~ "£",
      Country_Name == "UnitedStates" ~ "US$",
      TRUE ~ "Unknown"
    )
  )  #create currency column 

View(df_fixed["Currency_symbol"])

df_fixed <- df_fixed %>%
  relocate(
    Currency_symbol,
    .after = Currency
  )  #changing location

View(df_fixed)

Total_count <-df_fixed %>%
  count(Currency_symbol,sort = TRUE)%>%
  slice_head(n=5)

View(Total_count)  #currency symbol wise restaurant count

Currency_symbol <-mean(df_fixed $`Average Cost for two`,na.rm = TRUE)
print(Currency_symbol)

round(Currency_symbol)  #overall currency average

library(dplyr)
library(ggplot2)

top5_city <- df_fixed %>%
  count(City, sort = TRUE) %>%
  slice_head(n = 5)

ggplot(top5_city,
       aes(x = reorder(City, n), y = n)) +
  geom_col(fill = "steelblue") +
  geom_text(aes(label = n),
            hjust = -0.2,
            size = 4) +
  coord_flip() +
  labs(
    title = "Top 5 Cities by Restaurant Count",
    x = "City",
    y = "Restaurant Count"
  ) +
  theme_minimal()   # top 5 cities by restaurant count in visualization



install.packages("treemapify")
library(ggplot2)
library(treemapify)



ggplot(Top_cuisines,
       aes(area = n,
           fill = Cuisines,
           label = Cuisines)) +
  geom_treemap() +
  geom_treemap_text(
    colour = "white",
    place = "centre",
    grow = TRUE
  ) +
  labs(
    title = "Top 5 Cuisines by Restaurant Count"
  ) +
  theme_minimal() #Treemap for top 5 cuisines byrestaurant count


ggplot(df_fixed,
       aes(x=`Average Cost for two`))+
  geom_histogram(
    fill= 'Orange',
    bins = 20
  )+
  labs(
    title="Restaurnat cost by distribution",
    x='average cost for two',
    y='Frequency'
  )

ggplot(df_fixed,
       aes(x=Votes,
           y=`Aggregate rating`)
       )+
  geom_point(colour='blue')+
  labs(
    title = 'votes vs restaurant ratings',
    x='votes',
    y='Average rating'
  )+
  theme_minimal()  # Histogram for total cost distribution by resaurant count



ggplot(df_fixed,
       aes(x=City,
           y=`Average Cost for two`)
       )+
  geom_boxplot(
    fill="light blue",
  )+
  theme_minimal()  #Boxplot for city_wise average cost


delivery_data <-df_fixed %>%
  count(`Has Online delivery`)
print(delivery_data)


library(ggplot2)

# Step 1: Calculate percentage
delivery_data$Percentage <- round(
  delivery_data$n / sum(delivery_data$n) * 100, 2
)

# Step 2: Create pie chart
ggplot(
  delivery_data,
  aes(
    x = "",
    y = n,
    fill = `Has Online delivery`
  )
) +
  geom_col(width = 1) +
  coord_polar("y") +
  
  # Step 3: Add percentage labels
  geom_text(
    aes(label = paste0(Percentage, "%")),
    position = position_stack(vjust = 0.5),
    size = 5,
    colour = "white",
    fontface = "bold"
  ) +
  
  # Step 4: Add title and legend
  labs(
    title = "Online Delivery Availability",
    fill = "Online Delivery"
  ) +
  
  # Step 5: Format chart
  theme_void() +
  theme(
    plot.title = element_text(
      size = 16,
      face = "bold",
      hjust = 0.5
    ),
    legend.position = "right"
  )



# Cuisines by Average rating

library(dplyr)
library(ggplot2)

# Calculate Top 5 cuisines by average rating
Top_cuisines <- df_fixed %>%
  group_by(Cuisines) %>%
  summarise(
    Average_Rating = mean(`Aggregate rating`, na.rm = TRUE)
  ) %>%
  arrange(desc(Average_Rating)) %>%
  slice_head(n = 5)

# Create vertical bar chart
ggplot(Top_cuisines,
       aes(x = reorder(Cuisines, Average_Rating),
           y = Average_Rating)) +
  
  geom_col(fill = "steelblue", width = 0.6) +
  
  geom_text(
    aes(label = round(Average_Rating, 3)),
    vjust = -0.5,
    size = 3.5
  ) +
  
  labs(
    title = "Top 5 Cuisines by Average Ratings",
    x = "Cuisines",
    y = "Average Rating"
  ) +
  
  scale_y_continuous(
    limits = c(0, 5.5),
    breaks = seq(0, 5, 0.5)
  ) +
  
  theme_minimal() +
  
  theme(
    plot.title = element_text(
      hjust = 0.5,
      face = "bold",
      size = 14
    ),
    axis.text.x = element_text(
      angle = 45,
      hjust = 1,
      size = 8
    )
  )

# Top 5 cities average_rating

Top_cities <-df_fixed%>%
  group_by(City)%>%
  summarise(
    Average_rating =mean(`Aggregate rating`,na.rm=TRUE))%>%
  arrange(desc(Average_rating))%>%
  slice_head(n=5)

ggplot(Top_cities,
       aes(x=reorder(City,Average_rating),y=Average_rating))+
  geom_col(fill="steelblue")+
geom_text(
  aes(
    label = round(Average_rating,2)
  ),vjust = -0.5,
  size=3.5
)+
  labs(title = "Top 5 cities by avg_rating",
       x="City",
       y="avg_rating"
)+
  theme_minimal()

# Restaurants by Rating Range

Range_data <-df_fixed%>%
  count(`Rating text`,name = "n")
print(Range_data)

library(ggplot2)
Range_data $Percentage <-round(Range_data$n/sum(Range_data $n)*100,2)


ggplot(
  Range_data,
  aes(
    x=" ",
    y=n,
    fill = `Rating text`)
)+
  geom_col(width=1)+
coord_polar(theta = "y")+
  geom_text(aes(label = paste0(Percentage,"%")),
            position = position_stack(vjust = 0.5),
            size = 5,
            colour="white",
            fontface ="bold")+
  labs(
    title = "Restaurant Rating Distribution",
    fill = "Rating Category"
  ) +
  
  theme_void()+
  theme(plot.title = element_text(size = 16,face = "bold",hjust = 0.2),
        legend.position = "left"
)


names(Range_data)  # checking the names whether it is created or not

print(Range_data)  # print the values  

is.function(position_stack())   # check whether percentage is created or not

View(Range_data)  #view table


# creating the combo chart

library(dplyr)
library(ggplot2)

combo_data <-df_fixed%>%
  group_by(`Price range`)%>%
  summarise(
    Restaurant_count =n(),
    Avg_restaurants =mean(`Restaurant ID`,na.rm=TRUE))%>%
      arrange(desc(Restaurant_count))%>%
      slice_head(n=5)  #creating the combo data for top 5

scale_factor <-max(combo_data$Restaurant_count)/max(combo_data$Avg_restaurants)
# this will be average for the each bar

ggplot(combo_data,
       aes(x=reorder(`Price range`,Restaurant_count)))+
  geom_col(aes(y=Restaurant_count),fill="steelblue",width= 0.6)+
  geom_line(aes(y=Avg_restaurants*scale_factor,group = 1),color="red",linewidth = 1)+
  geom_point(aes(y=Avg_restaurants*scale_factor),color="red",size= 3)+
  scale_y_continuous(name="Restaurant_count",sec.axis = sec_axis(~./scale_factor,name = "Avg_rating"))+
  labs(title = "Restaurant count vs Average by price range",x="Price_range")+
  theme_minimal() # creating combo chart 

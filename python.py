import pandas as pd
import matplotlib.pyplot as plt

# Load Excel file
df = pd.read_excel("airline_delay_data.xlsx")

# Check data
print(df.head())

# Average delay
avg_delay = df['arrival_delay'].mean()
print("Average Arrival Delay:", avg_delay)

# Airline performance
airline_delay = df.groupby('airline')['arrival_delay'].mean().sort_values(ascending=False)
print(airline_delay)

# Delay reasons
reason_count = df['delay_reason'].value_counts()
print(reason_count)

# Plot
airline_delay.plot(kind='bar')
plt.title("Average Delay by Airline")
plt.xlabel("Airline")
plt.ylabel("Delay")
plt.show()
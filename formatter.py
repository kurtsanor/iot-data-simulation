import pandas as pd
import random

def generate_randomized_blockchain_csv(input_filename="iot_data.csv", output_filename="formatted_healthcare_data.csv", num_records=600):
    # Load Homework CSV
    try:
        df_orig = pd.read_csv(input_filename)
    except FileNotFoundError:
        print(f"❌ Error: Could not find '{input_filename}'. Please run Homework 1 script first.")
        return

    # Define the metrics to randomly shuffle
    available_metrics = [
        "CO2", "PM2.5", "PM10", "O3", "NO2", "AQI", 
        "Temperature", "Humidity", "Soil Moisture", "pH", "Turbidity"
    ]

    formatted_records = []

    # Build a randomized list of logs
    for i in range(num_records):
        # Pick a completely random row (sensor event) from Homework 1
        random_row_index = random.randint(0, len(df_orig) - 1)
        row = df_orig.iloc[i]
        
        # Pick a completely random metric type from that row
        chosen_metric = random.choice(available_metrics)
        
        # Construct the entry
        record = {
            "device_id": str(row["Sensor ID"]),
            "data_type": chosen_metric,
            "data_value": str(row[chosen_metric])
        }
        formatted_records.append(record)

    # 4. Convert to DataFrame and export to CSV
    df_formatted = pd.DataFrame(formatted_records)
    df_formatted.to_csv(output_filename, index=False)
    
    print(f"✅ Successfully generated '{output_filename}' with {num_records} randomized rows!")
    print("\nPreview of the newly generated file:")
    print(df_formatted.head(10))

# Run the formatter method
generate_randomized_blockchain_csv()
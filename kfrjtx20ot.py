# Filtered DataFrame saved to this file

import pandas as pd
import io

filtered_data_str = """,Name,Age,City,Salary
1,Bob,30,London,60000
2,Charlie,35,Paris,70000
5,Frank,40,Berlin,80000
6,Grace,33,Madrid,65000
"""

# Convert CSV string back to DataFrame
filtered_df = pd.read_csv(io.StringIO(filtered_data_str), index_col=0)

from pathlib import Path

import matplotlib.pyplot as plt
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "synthetic_workforce_operations.csv"
OUT = ROOT / "assets" / "charts"
OUT.mkdir(parents=True, exist_ok=True)

df = pd.read_csv(DATA)

print("Rows:", len(df))
print("Workers:", df["worker_id"].nunique())
print("Ready within 15 minutes:", (df["readiness_delay_min"] <= 15).mean())
print("Average output rate:", df["output_rate_per_hour"].mean())
print("Average rotation score:", df["allocation_rotation_score"].mean())
print("Repeated high-workload pattern:", df["repeated_high_workload_pattern"].mean())
print("Flow-constraint rate:", df["flow_constraint_flag"].mean())

df.groupby("activity_assigned")["output_rate_per_hour"].mean().plot(
    kind="bar", title="Average Output Rate by Activity"
)
plt.ylabel("Units per labor hour")
plt.tight_layout()
plt.savefig(OUT / "reproduced_output_rate_by_activity.png", dpi=180)
plt.close()

df["readiness_delay_min"].plot(
    kind="hist", bins=20, title="Workforce Readiness Delay Distribution"
)
plt.xlabel("Minutes to productive assignment")
plt.tight_layout()
plt.savefig(OUT / "reproduced_readiness_distribution.png", dpi=180)
plt.close()

(
    df.groupby("operational_area")["flow_constraint_flag"]
    .mean()
    .mul(100)
    .plot(kind="bar", title="Flow-Constraint Rate by Area")
)
plt.ylabel("Percent")
plt.tight_layout()
plt.savefig(OUT / "reproduced_flow_constraint_rate.png", dpi=180)
plt.close()

import pandas as pd
import sqlite3

# Luetaan tiedosto taulukoksi
taulukko = pd.read_csv("raw_data.csv")

# Täytetään tyhjät solut
taulukko = taulukko.ffill()

# Muunnetaan aikasarake Power BI:lle ystävälliseen muotoon
taulukko["Aika"] = pd.PeriodIndex(taulukko["Aika"], freq="Q").to_timestamp(how="start")

# Luodaan taulukosta tietokanta SQL-komentoja varten
tietokanta = sqlite3.connect("inflaatio.db")
taulukko.to_sql(name="inflaatio", con=tietokanta, index=False)
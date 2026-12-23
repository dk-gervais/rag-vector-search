# Working with vectors
Now that we have our basic chatbot up and running, we can consider how to improve its performance and accuracy. Recall the bot's response when asked "How is Beyond Meat Doing?" in the previous step; was it accurate?

In general, LLMs can only reference information that was present in their training dataset when crafting a response. Since training these models is quite expensive, this can result in responses with out-of-date information. One mechanism for mitigating this is to use Retrieval Augmented Generation, or RAG, to provide the model with more recent context and information as a part of the query. We'll explore RAG in more detail in subsequent challenges.

## Knowledge Bases & Vectorization
To implement RAG for our chatbot, we'll first need to create a *knowledge base* of information. In this context, a knowledge base is a data source (often a collection of documents) that the LLM draws from to augment queries. This data includes *embeddings*, vectors that encode the information in a way that allows for semantic similarity search.

For this exercise, we'll be building a small knowledge base from a collection of 1000 tweets on the topic of financial news and analysis. Start by navigating to the **code** tab, and opening the "tweets_all.jsonl" file in the data folder. Each tweet is represented by a JSON object, with a 'note' and sentiment' field.

Next open up the "import.py" file in /src/challenge-2, which includes the code to connect to IRIS, create embeddings, and import the data. Don't worry about completely understanding the entire file just yet; we're going to complete these steps bit-by-bit using an interactive Python shell

We'll start by importing this data into our IRIS database: First navigate to the **term** tab and start a Python interactive shell:
```bash,run,nocopy,line-numbers
python3
```
We'll need to import some libraries to help with manipulating data, vectorizing the tweets, and connecting to iris:
```python,run,nocopy,line-numbers
import pandas as pd
from sentence_transformers import SentenceTransformer
from sqlalchemy import create_engine, text
```
Next, we'll create a connection to IRIS:
> [!IMPORTANT]
> Note that we're building the connection string out of variables with hard-coded values for the purpose of demonstration; please do not store your password in plain text in a production system!
```python,run,nocopy,line-numbers
username = '_SYSTEM'
password = 'SYS'
hostname = 'iris'
port = 1972
namespace = 'USER'
CONNECTION_STRING = f"iris://{username}:{password}@{hostname}:{port}/{namespace}"

engine = create_engine(CONNECTION_STRING)
```
Let's test out our database connection by using SQL to create the table where we'll store our knowledge base data. Note that in addition to the 'note' and 'sentiment' columns, we're also creating a 'note_vector' column; this is where we'll store the vectorized embedding data:
```python,run,nocopy,line-numbers
with engine.connect() as conn:
    with conn.begin():# Load
        sql = f"""
                CREATE TABLE financial_tweets_sql (
        note VARCHAR(255),
        sentiment INTEGER,
        note_vector VECTOR(DOUBLE, 384)
        )
                """
        result = conn.execute(text(sql))

````
To see the results, navigate to the **iris** tab, which is already open to the "Execute query" tab of the IRIS SQL explorer. We can confirm our table was created successfully by pasting the following query in the text box and clicking "Execute" button:
```sql,line-numbers
SELECT
note, sentiment, note_vector
FROM SQLUser.financial_tweets_sql
```
If we were successful in the previous steps, we should see our query completed successfully! Since there isn't any data in our table yet, there should be zero results returned, but we've confirmed that we've successfully connected to IRIS. You can also view the `financial_tweets_sql` table by expanding the left-hand sidebar and clicking to expand 'Tables:'
<img align="left" src="/assets/ch2-sql-sidebar.png" width="425" /><img align="left" src="/assets/ch2-sql-tables.png" width="450" /> </br></br></br></br></br></br></br></br></br></br></br>

This will open up a list of every table in your IRIS instance, including a number of tables that aren't relevant to us. Tables created via SQL (like ours) appear under the category `SQLUser`; to find the table we just created, we can add `SQLUser*` as a filter. This should return a single result: Our newly created table named 'SQLUser.financial_tweets_sql':
<img src="/assets/ch2-sql-filter.png" width="450" />
> [!NOTE]
> For more information on how to use the InterSystems IRIS management portal, check out this [brief introduction video](https://www.youtube.com/watch?v=GnypF133y8U) or read [our documentation](https://docs.intersystems.com/irislatest/csp/docbook/DocBook.UI.Page.cls?KEY=GSQL_smp)

With our OBDC connection to IRIS up and running, we can begin processing the raw tweets into a vectorized knowledge base. Navigate back to the **term** tab; we'll start by creating a pandas dataframe out of the JSON data:
```python,run,nocopy,line-numbers
file_path = './data/tweets_all.jsonl'
df_tweets = pd.read_json(file_path, lines=True)
print(df_tweets.head(1))
```
Note that we're printing the first row of our dataframe directly to the console: At this stage, you should see a row printed in the console that includes the `note` and `sentiment` columns. Next, we'll need to generate the vectorized embeddings for each tweet:
```python,run,nocopy,line-numbers
model = SentenceTransformer('all-MiniLM-L6-v2')
embeddings = model.encode(df_tweets['note'].tolist(), normalize_embeddings=True)
df_tweets['note_vector'] = embeddings.tolist()
print(df_tweets.head(1))
```
Like before, we're printing a row to the console. We can see that the 'note_vector' column now holds a vectorized form of our tweet, which encodes all the semantic meaning of the text numerically. This will allow us to leverage IRIS Vector Search features, including methods like dot product and cosine similarity, to find tweets that are semantically similar to the user's query.

At this point, our data is still only stored locally in a pandas dataframe. Let's import our completed dataframe to IRIS:
```python,run,nocopy,line-numbers
with engine.connect() as conn:
    with conn.begin():
        for index, row in df_tweets.iterrows():
            sql = text("""
                INSERT INTO financial_tweets_sql
                (note, sentiment, note_vector)
                VALUES (:note, :sentiment, TO_VECTOR(:note_vector))
            """)
            _ = conn.execute(sql, {
                'note': row['note'],
                'sentiment': row['sentiment'],
                'note_vector': str(row['note_vector'])
            })

```
Returning to the **iris** tab, we can re-run our query to see that the dataframe has been successfully imported into IRIS, including the vectorized embeddings that encode the semantic meaning of the text. You can click "Execute" if the query is still in the text box, or else copy and paste the following into the "Execute Query" text box and then click the "Execute" button:
```sql,line-numbers
SELECT
note, sentiment, note_vector
FROM SQLUser.financial_tweets_sql
```
We can see that our knowledge base data, including the vectorized embeddings, have been successfully imported into IRIS!

In the next step, we'll leverage the vector search features of IRIS to implement a retriever mechanism that pulls records that are semantically similar to user queries.

<instruqt-task id="ch2_table"></instruqt-task>

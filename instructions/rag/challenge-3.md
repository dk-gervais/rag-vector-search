# Learning the tools of the trade
Now that we have our basic chatbot up and running, we can consider how to improve its performance and accuracy. Recall the bot's response when asked "How is Beyond Meat Doing?" in the previous step; was it accurate?

In general, when crafting a response an LLM can only reference information that was present in its original training dataset. Since training these models is quite expensive and done on the order of a few times a year, this can result in responses with out-of-date information. One mechanism for mitigating this is to use a Retrieval Augmented Generation pattern, or RAG, to provide the model with more recent context and information as a part of the query. We'll explore RAG in more detail in subsequent challenges, but for now we'll familiarize ourselves with the tooling and libraries that will help us along the way.

## Leveraging Langchain
LangChain is a popular framework for developing applications powered by LLMs. LangChain can help simplify the development of LLM apps by implementing a standard interface for large language models and related technologies, including embedding models and vector stores. We'll be taking advantage of these features to implement RAG for our chatbot.

Navigate to the **code** tab and open up the `vector_search.py` file. Similar to the previous challenge, this file also includes code to connect to IRIS, create embeddings, and import data. Even though vectorized data already exists in our IRIS instance from the previous challenge, we'll be repeating this process to demonstrate how Langchain can make things easier.

Navigate again to the **term** tab and start a Python interactive shell:
```bash,run,nocopy,line-numbers
python3
```
We'll start by importing a number of langchain-related libraries that we'll be using to import, embed, and interact with our data:
```python,run,nocopy,line-numbers
from langchain_core.documents import Document
from langchain_community.document_loaders import TextLoader, JSONLoader
from langchain_text_splitters import CharacterTextSplitter
from langchain_openai import OpenAIEmbeddings
from langchain_huggingface import HuggingFaceEmbeddings
from langchain_community.embeddings import FastEmbedEmbeddings
from langchain_iris import IRISVector
```
Like we did in the prior exercise, we'll create a string to use when connecting to IRIS, however this time we won't manually connect to IRIS. Instead, we're going to leverage langchain and the IRISVector library to embed and import our tweets in the langchain vector store format.
> [!IMPORTANT]
> Note that we're building the connection string out of variables with hard-coded values for the purpose of demonstration; please do not store your password in plain text in a production system!
```python,run,nocopy,line-numbers
username = '_SYSTEM'
password = 'SYS'
hostname = 'iris'
port = 1972
namespace = 'USER'
CONNECTION_STRING = f"iris://{username}:{password}@{hostname}:{port}/{namespace}"
COLLECTION_NAME = "financial_tweets"
```
With our IRIS details ready, let's pivot to loading our data into langchain. When performing vector search operations, langchain interacts with `documents` which make up a `docstore`. We'll use a document loader and a text splitter to take our raw tweet data, split it into appropriately sized chunks, and load each chunk as a document:
```python,run,nocopy,line-numbers
loader = JSONLoader(
    file_path='./data/tweets_all.jsonl',
    jq_schema='.note',
    json_lines=True
)
documents = loader.load()
text_splitter = CharacterTextSplitter(chunk_size=1000, chunk_overlap=100)
docs = text_splitter.split_documents(documents)
````
Determining ideal text spliiting strategies and values for chunk size and chunk overlap aren't particularly relevant for the purpose of our simple demonstration, so we're using a basic fixed-length approach. This topic becomes much more important in production applications, where factors like context window size, document structure, and types of query play a role. For further reading on this topic, check out [this article](https://medium.com/logspace/text-splitting-beyond-basic-rag-a9a292c03df3).

Next we will select our embedding model and create a langchain vectorstore from our collection of tweets. Here we'll use the same embedding model we did in Challenge 2, but there are many different models and model providers to chose from:
```python,run,nocopy,line-numbers
embeddings = HuggingFaceEmbeddings(model_name="sentence-transformers/all-MiniLM-L6-v2")

db = IRISVector.from_documents(
    embedding=embeddings,
    documents=docs,
    collection_name=COLLECTION_NAME,
    connection_string=CONNECTION_STRING,
)
```
Navigating back to the **iris** tab and refreshing, we should see a new table named `financial_tweets` that contains our embedded data! Execute the following query to view the documents stored in IRIS:
```sql,line-numbers
SELECT
id, embedding, document, metadata
FROM SQLUser.financial_tweets
```
If successful, your IRIS SQL view should look something like this:
![Screenshot 2025-06-17 at 11.18.44 AM.png](/assets/ch3-sql-results.png)
Note the differences between the rows in this table and the rows in the table from Challenge 2. The columns containing the tweet text and vectorized embeddings should be the same, since we used the same embedding model. But you'll notice the more recent table, in addition to having a different naming convention, includes the 'id' and 'metadata' columns. These are used by langchain and support a number of vectorstore-related featues that we did not have access to in Challenge 2.

For example, by leveraging langchain we can more easily perform similarty searches on user queries; let's perform a similarity search on the default query from Exercise 1. Navigate back to the **term** tab, we can run the following code and see similarity results printed directly to the terminal:
```python,run,nocopy,line-numbers
query = "How is Beyond Meat doing?"
docs_with_score = db.similarity_search_with_score(query)
for doc, score in docs_with_score:
    print("-" * 80)
    print("Score: ", score)
    print(doc.page_content)
    print("-" * 80)

```
Now, we're able to perform a similarity search on a user query with a single line of code! Before we move on, test out the similarity search functionality with your own query: Copy the following line of code into the terminal and, before submitting, replace "your search phrase" with your own query:
```python,line-numbers
learner_query="your search phrase"
```
Once you've created a variable with your query, run the code sample below to see the document from the IRIS vector store that is most similar:
```python,run,nocopy,line-numbers
docs_with_score = db.similarity_search_with_score(learner_query)
print(docs_with_score[0])
```
In the **code** tab, create a new file named `learner_query_response.txt` in the `challenge-3` directory and paste the content of the tweet that was returned. How relevant was the content of the tweet to your query?

 In the next exercise, we'll put together everything we've learned so far and integrate our vector store directly into our chat app to create a fully-fledged RAG pattern.

<instruqt-task id="ch3_task"></instruqt-task>

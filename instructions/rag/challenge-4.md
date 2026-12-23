# Putting it all together
After getting our basic chatbot up and running in Challenge 1 and submitting the query "How is Beyond Meat doing?" as a test, we considered how best to improve the accuracy of our app's response. Now that we've created a knowledge base of vectorized documents in IRIS, we can implement a Retrieval Augmented Generation pattern to make sure our chatbot includes updated information.

## Implementing RAG into our chat app
Start by navigating to the **code** tab and opening up the "app.py" file in /src/challenge-4. While you don't have to understand every single line of code just yet, parts of this file should be familiar to you already:
* We're importing streamlit and various langchain libraries
* We're connecting to our IRIS database and creating a langchain vector store
* We're creating elements to add to our streamlit application

While this version of the app isn't identical to the version we saw in Challenge 1, right now behaves the same, passing a user query through to the LLM and printing a response. Test it out by navigating to the **term** tab and running the following command to start up the app:
```bash,run,nocopy,line-numbers
streamlit run app.py --server.port 8080
```
With our app started, navigate to the **app** tab to see a familiar chat UI. Asking "How is Beyond Meat doing?" should result in an answer similar to what we saw in Challenge 1. Our task now is to improve the accuracy and relevance of the chatbot's answers using the vectorized knowledge base we created in Challenge 3.
> [!NOTE]
> Mention of specific "line numbers" are based on the original state of the challenge files; as you make edits, they may become slightly inaccurate. When in doubt, confirm the location(s) to insert code based on the included comments (e.g. `# PASTE CODE SNIPPET X HERE vvv`)

Navigate to the **code** tab and open up the 'app.py' file; we'll be adding some features to enable our RAG pattern. First, navigate to line 113; this is where our app queries the LLM and passes that response along to the user. Right now you can see that it simply takes the user prompt and passes it to the LLM, but first we'll want to do a similarity search against our knowledge base.

We've already made a connection to our IRIS vector store (see lines 22-51), so we'll start by performing a similarity search based on the user query, joining the resulting documents into a string that we can pass into the LLM prompt. Insert the following into `app.py` at line 107 (after `with st.chat_message("assistant"):`):
```python,line-numbers
docs_with_score = db2.similarity_search_with_score(prompt)
        relevant_docs = ["".join(str(doc.page_content)) + " " for doc, _ in docs_with_score]
```
With our similarity search complete, we now have a collection of relevant documents ready to pass to our LLM alongside the user query. We'll create a template string that includes both; paste the following right below the previous code snippet on line 111 ():
```python,line-numbers
prompt = f"""
            Prompt: {prompt}

            Relevant Documents: {relevant_docs}
            """
```
This template is a simple *system prompt*, a set of higher-level instructions provided to the LLM to define how it should behave independent of the user's prompt. Right now, we're just providing the user prompt and supplementary documents from our vector store, but we could do more sophisticated prompt engineering here if we wanted.

Finally, we want to make sure that our chatbot presents the user with the relevant document(s) it used to generate the response. This is particularly useful for use cases where there is a low tolerance for hallucinations, like healthcare. By sharing the relevant documents directly, users can access the materials from the knowledge base to assess the generated response or do further research.

At the end of our `app.py` file underneath where we write the LLM response to the chat window, insert the following code on line 132:
```python,line-numbers
with st.expander("Supporting Evidence"):
                for doc, _ in docs_with_score[:1]:
                    doc_content = "".join(str(doc.page_content))
                    # st.write(f"""Here are the relevant documents""")
                    st.write(f"""{doc_content}""")
                    urls = extractor.find_urls(doc_content)
                    print(urls)  # prints: ['stackoverflow.com']
                    for url in urls:
                        st.page_link(url, label="Source")
```
The snippet above creates a streamlit expander element with a list of the relevant documents returned by our app's vector search. Including our RAG materials provides context for the chatbot's answer and gives the user the opportunity to do further research.

Now let's test our app! Save your changes to the `app.py` file and then navigate to either the **app** tab or the **term** tab: If you left the app running earlier in the exercise, you'll want to go straight to the **app** tab and click the refresh button at the top right of the window to restart the app. If you shutdown the app earlier in the exercise, you'll want to navigate to the **term** tab and start the app again with the following command:
```bash,run,nocopy,line-numbers
streamlit run app.py --server.port 8080
```
On the **app** tab, test the behavior of our updated app by submitting our original query: "How is Beyond Meat doing?" Now that we've impemented our RAG pattern, how does the response differ from what we saw in Challenge 1? Navigate to the **code** tab and create a file named `rag_response.txt` in the `challenge-4` folder to hold the app's updated response.

Feel free to test the app with other queries as well, and take note of how it behaves over the course of a conversation. While we've improved the relevance of the app's answers using RAG, our app still has limitations: It doesn't have any "memory" of the current conversation, nor does it have any guardrails to keep its answers grounded in the documents we provide. We'll implement these features in the next challenge.

<instruqt-task id="ch4_answer"></instruqt-task>

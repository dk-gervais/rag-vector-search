# Taking the app to the next level
Start by navigating to the **code** tab and opening up the "app.py" file in /src/challenge-5. The file is the same as it was at the end of Challenge 4, including our IRIS vector store and RAG implementation. We're going to implement a couple of new features: First, we want our chat app to be aware of the context of the current conversation with the user, and second, we want to update our system prompt to provide guardrails around our app's behavior.

## Giving our chat app a memory
What does it mean to allow our app to "remember" things we've discussed earlier in the conversation? One widely used approach is to maintain a log of the conversation so far and pass that to the LLM along with the user prompt, similar to how we're passing along relevant documents. The specifics will vary based on factors unique to your implementation: How long are your user's conversations? How often do they ask questions that require context from previous messages? How large is the context window for the model(s) you're using?

For the purposes of this exercise, we won't be digging deeply into these questions. We'll create a simple implementation of loading context from memory by keeping a running summary of the conversation in our Streamlit session state. We can start by adding an empty summary to our session state; navigate to the **code** tab, and add the following on line 67:
```python,line-numbers
if "conversation_summary" not in st.session_state:
    st.session_state["conversation_summary"] = ""
```
After each conversation turn, we'll ask the LLM to update this summary with the latest exchange. This enables us to easily include a summary of the conversation so far as a part of every prompt, without resending the entire chat history each time.

When a user submits a prompt, we can load the summary of the conversation so far. We'll also hold on to the user's original question, since we're about to replace `prompt` with our template string. Paste the following on line 108:
```python,line-numbers
question = prompt  # Keep the original question; `prompt` is rewritten below
        conversation_history = st.session_state["conversation_summary"]
```
Now add a section to the system prompt to include the conversation history alongside the user prompt and relevant documents; the prompt should look something like this:
```python,nocopy
prompt = f"""
            Prompt: {prompt}

            Conversation History: {conversation_history}

            Relevant Documents: {relevant_docs}
            """
```
Finally, we can adjust how we're invoking the LLM; in addition to getting a response, we now need to update our conversation summary after each turn. We'll do this with a second call to the LLM, asking it to fold the latest question and answer into the existing summary. Change line 121 to the following:
```python,line-numbers
resp = llm.invoke(prompt).content

        summary_prompt = f"""
            Progressively summarize the conversation, adding onto the current summary
            and returning a new, concise summary.

            Current summary: {conversation_history}

            New lines of conversation:
            Human: {question}
            AI: {resp}

            New summary:
            """
        st.session_state["conversation_summary"] = llm.invoke(summary_prompt).content
```
Save the file, and start our app by navigating to the **term** tab and running the following command:
```bash,run,nocopy,line-numbers
streamlit run app.py --server.port 8080
```
Once the app has been started, we can go to the **app** tab to see our application. Ask the chatbot our trusty query: "How is Beyond Meat doing?" After recieving an answer, ask "What was the company I just asked you about?" Does the chatbot answer correctly?
## Adding guardrails
We've now implemented a RAG pattern to provide our chatbot with the most relevant data for a user's query, and we've introduced a running conversation summary that continually provides our chatbot with the context of the conversation so far. Our chatbot is becoming pretty intelligent! But currently, our system prompt is quite simple; it provides documents and context alongside the user's query, but it doesn't contain any instructions, guidance, or (most importantly) guardrails for the LLM to follow when generating a response. Since our chatbot is intended to answer questions about the specific data we provide, we should perform some prompt engineering to make sure that the generated responses stick to what we've given.

Navigate to the **code** tab and find our system prompt (line 112). Update the system prompt to include guardrails for the LLM to follow; specifically, ensure that the response only references the documents provided. A sample guardrail prompt is provided below, but you should feel free to experiment with the wording and structure to see how the results differ:
```text
You should only make use of the provided Relevant Documents. They contain important information belonging to the user, and it is critical that any advice you give is grounded in these documents. If the documents provided are irrelevant to the question, simply state that you do not have the relevant information available in the database.
```
Save the file and navigate again to the **app** tab, clicking the refresh button to pick up our changes. Try asking the chatbot a question that it cannot answer based on the documents provided, like "How much fun was InterSystems READY 2025?" Does the chatbot respond within the guardrails you've provided?

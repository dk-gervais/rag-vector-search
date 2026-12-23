# Familiarizing ourselves with the sample app
Over the course of this lesson, we're going to experiment with using vector search and Retrieval Augmented Generation to improve the accuracy of our generative AI applications. In particular, we'll leverage the Vector Search features of InterSystems IRIS to serve as a knowledge base of financial news for a generative AI chatbot.

As a first step, we'll start by familiarizing ourselves with a basic version of this app: A simple chatbot. Open the **code** tab and take a look at the application code. We're using Streamlit to power the application frontend; to run the application, first open the **term** tab and run the following terminal command:
```bash,run,nocopy,line-numbers
streamlit run app.py --server.port 8080
```
Finally, navigate to the **app** tab to see the application running. Note that this application doesn't currently interact with InterSystems IRIS; it only calls out to the LLM, which formulates a response based on its original training data.

> [!NOTE]
> The first response can take a little while as the app starts up. If nothing appears after a minute or so, click the refresh button next to the **app** tab and submit the prompt again.

There is a pre-filled prompt in the text box. Click **Submit** to get a response to this prompt from the LLM. Note the response that you get; according to the chatbot, is Beyond Meat doing well? Take note of the LLM's answer: Navigate to the **code** tab and create a new file named `initial-answer.txt`. Copy and paste the chatbot's response into `initial-answer.txt` and then save the file before continuing to the next exercise.
> [!NOTE]
> You can create a new file by clicking the "New file" button next to a folder in the file explorer sidebar:
> <img src="/assets/ch1-new-file.png" width="350"/>

<instruqt-task id="ch1_answer"></instruqt-task>

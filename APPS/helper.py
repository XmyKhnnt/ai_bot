from google import genai
import dotenv
import os

dotenv.load_dotenv()

client = genai.Client(
    api_key=os.getenv("GEMINI_API_KEY")
)

class Agent:

    def converse(self, context, prompt):
        response = client.models.generate_content(
            model="gemini-2.5-flash", contents=f"Context: {context}, Prompt: {prompt} "
        )

        return response.text


        


if __name__ == '__main__':
    
    ai  = Agent()
    response = ai.converse('You are an GIS AI agent', "What are the province of Bukidnon")

    print(response)
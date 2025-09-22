require "httparty"

class SummarizerService
  def self.call(text)
    # Example: using OpenAI API
    api_key = ENV["OPENAI_API_KEY"]
    url = "https://api.openai.com/v1/chat/completions"

    response = HTTParty.post(url,
      headers: {
        "Content-Type" => "application/json",
        "Authorization" => "Bearer #{api_key}"
      },
      body: {
        model: "gpt-3.5-turbo",
        messages: [
          { role: "system", content: "Summarize the following text." },
          { role: "user", content: text }
        ],
        max_tokens: 150
      }.to_json
    )

    response.dig("choices", 0, "message", "content") || "No summary available."
  end
end

class SummarizerService
  def self.call(text)
    return "Summary not generated." if text.blank?

    if ENV["OPENAI_API_KEY"] == "dummy-key-for-local"
      return "Dummy summary: #{text.split.first(10).join(" ")}..."
    end

    begin
      client = OpenAI::Client.new(access_token: ENV["OPENAI_API_KEY"])

      response = client.chat(
        parameters: {
          model: "gpt-3.5-turbo",
          messages: [
            { role: "system", content: "You are a helpful assistant that summarizes text." },
            { role: "user", content: "Summarize this: #{text}" }
          ],
          temperature: 0.5
        }
      )

      summary = response.dig("choices", 0, "message", "content")
      summary.present? ? summary.strip : "Summary could not be generated."
    rescue => e
      Rails.logger.error("SummarizerService failed: #{e.message}")
      "Summary could not be generated due to error."
    end
  end
end

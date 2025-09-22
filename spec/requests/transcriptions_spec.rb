require 'rails_helper'

RSpec.describe "Transcriptions", type: :request do
  describe "GET /summary/:id" do
    it "returns a summary" do
      transcription = Transcription.create!(content: "Rails is a web framework for building APIs and apps.")

      allow(SummarizerService).to receive(:call).and_return("Rails helps build web apps quickly.")

      get "/summary/#{transcription.id}"
      expect(response).to have_http_status(:success)
      expect(JSON.parse(response.body)["summary"]).to eq("Rails helps build web apps quickly.")
    end
  end
end

class TranscriptionsController < ApplicationController
  # Render simple HTML page with JS
  def index
    render :index
  end

  # Handle audio upload & transcription
  def create
  raw_text = params[:text] || "This is a demo transcription."
  transcription = Transcription.create!(content: raw_text)

  # Call summarizer immediately
  summary_text = SummarizerService.call(transcription.content)
  transcription.update!(summary: summary_text)

  render json: transcription
end

  # Show full transcription
  def show
    transcription = Transcription.find(params[:id])
    render json: transcription
  end

  # Summarize transcription using LLM
  def summary
    transcription = Transcription.find(params[:id])

    if transcription.summary.present?
      render json: { summary: transcription.summary }
    else
      # Call OpenAI (or any LLM)
      response = SummarizerService.call(transcription.content)
      transcription.update(summary: response)
      render json: { summary: response }
    end
  end
end


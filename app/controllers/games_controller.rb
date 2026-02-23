require "open-uri"

class GamesController < ApplicationController
  def new
    @letters = Array.new(10) { ("A".."Z").to_a.sample }
  end
  def score
    @word = params[:word].upcase
    @letters = params[:letters].split(" ") # On récupère les lettres du formulaire

    if !included?(@word, @letters)
      @result = "Désolé, mais **#{@word}** ne peut pas être fait à partir de #{@letters.join(', ')}."
    elsif !english_word?(@word)
      @result = "Désolé, mais **#{@word}** ne semble pas être un mot anglais valide..."
    else
      @result = "Félicitations ! **#{@word}** est un mot anglais valide !"
    end
  end

  private

  def included?(word, letters)
    # Vérifie si chaque lettre du mot est présente dans la grille (en tenant compte du nombre)
    word.chars.all? { |letter| word.count(letter) <= letters.count(letter) }
  end

  def english_word?(word)
    response = URI.open("https://dictionary.lewagon.com/#{word}")
    json = JSON.parse(response.read)
    json['found']
  end
end

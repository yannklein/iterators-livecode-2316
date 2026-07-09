require_relative '../acronymize'
# Tests (rake)
describe "#acronymize" do
  # puts acronymize("frequently asked questions") == "FAQ"
  it "should return FAQ when passed 'frequently asked questions'" do
    expected = "FAQ"
    actual = acronymize("frequently asked questions")
    expect(actual).to eq(expected)
  end

  # puts acronymize("thanks god it's friday!") == "TGIF"
  it "should return TGIF when passed 'thanks god it's friday!'" do
    expected = "TGIF"
    actual = acronymize("thanks god it's friday!")
    expect(actual).to eq(expected)
  end
end
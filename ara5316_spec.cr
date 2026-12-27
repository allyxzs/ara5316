require "spec"
require "../src/ara5316"

describe Ara5316 do
  it "identifies itself in three languages" do
    Ara5316.summary("en").should contain("ARA 5316")
    Ara5316.summary("pt").should contain("ARA 5316")
    Ara5316.summary("es").should contain("ARA 5316")
  end

  it "has ideas in EN, PT and ES" do
    Ara5316::IDEAS.size.should eq(4)
    Ara5316::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5316.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5316::Task.new("a", true), Ara5316::Task.new("b")]
    Ara5316.tasks_done(tasks).should eq(1)
    guests = [Ara5316::Guest.new("Ana", 1, true), Ara5316::Guest.new("Bob", 2)]
    Ara5316.confirmed_count(guests).should eq(1)
    Ara5316.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5316.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5316::Moment.new("20:00", "toast"), Ara5316::Moment.new("19:00", "arrival")]
    Ara5316.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5316.search_ideas("", "en").size.should eq(4)
    Ara5316.privacy_note("en").should contain("device")
    Ara5316.privacy_note("pt").should contain("aparelho")
    Ara5316.privacy_note("es").should contain("dispositivo")
  end
end

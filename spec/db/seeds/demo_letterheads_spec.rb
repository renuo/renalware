describe "Demo letterhead seeds", type: :model do
  before { load Rails.root.join("db/seeds/demo/letters/letterheads.rb") }

  let(:letterheads) { Renalware::Letters::Letterhead.order(:site_code) }

  it "creates one Sils Dialysis letterhead per clinic" do
    expect(letterheads.pluck(:site_code)).to eq(%w(BEL DTH WAR))
    expect(letterheads.pluck(:trust_name).uniq).to eq(["Sils Dialysis"])
  end

  it "does not mention the NHS or the upstream demo hospitals" do
    text = letterheads.flat_map { |lh| [lh.name, lh.unit_info, lh.trust_caption, lh.site_info] }

    expect(text.join(" ")).not_to match(/NHS|nhs\.|Montreal|Mount Royal|Peel|Fairmount/)
  end
end

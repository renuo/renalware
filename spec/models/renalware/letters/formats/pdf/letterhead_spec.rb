module Renalware::Letters::Formats::Pdf
  describe Letterhead do
    include PrawnHelpers

    it "shows the Sils Dialysis logo" do
      doc = test_prawn_doc
      described_class.new(doc).build

      expect(embedded_image_sizes(pdf_reader_from(doc))).to eq([sils_logo_size])
    end
  end
end

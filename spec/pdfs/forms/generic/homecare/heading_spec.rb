# frozen_string_literal: true

RSpec.describe Forms::Generic::Homecare::Heading do
  it do
    hash = default_test_arg_values.update(
      po_number: "P123",
      hospital_number: "H123",
      drug_type: "ESA"
    )
    args = Forms::Homecare::Args.new(hash)
    doc = test_prawn_doc

    described_class.new(doc, args).build

    text = extract_text_from_prawn_doc(doc)

    expect(text).to include(args.po_number)
    expect(text).to include(args.hospital_number)
    expect(text).to include(args.drug_type)
    expect(text).to include("Home Delivery Medication List")
  end

  it "shows the Sils Dialysis logo" do
    doc = test_prawn_doc
    described_class.new(doc, Forms::Homecare::Args.new(default_test_arg_values)).build

    expect(embedded_image_sizes(pdf_reader_from(doc))).to eq([sils_logo_size])
  end
end

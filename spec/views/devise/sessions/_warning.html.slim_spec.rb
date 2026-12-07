describe "devise/sessions/_warning" do
  it "shows a test system notice in an info box" do
    render partial: "devise/sessions/warning"

    notice = Capybara.string(rendered).find(".alert-box.info")
    expect(notice).to have_text("test system")
    expect(rendered).not_to include("Data Protection Act")
    expect(rendered).to have_no_css(".alert-box.warning")
  end
end

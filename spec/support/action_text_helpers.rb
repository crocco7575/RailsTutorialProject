module ActionTextHelpers
  def fill_in_trix_editor(id, with:)
    find(:xpath, "//*[@id='#{id}']", visible: false).set(with)
  end
end

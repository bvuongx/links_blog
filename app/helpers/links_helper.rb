module LinksHelper
  LINK_FIELDS = [
    { name: :Date,        label: 'Date',        input: :time_select },
    { name: :Title,       label: 'Title',       input: :text_field },
    { name: :Description, label: 'Description', input: :text_area },
    { name: :URL,         label: 'Url',         input: :text_area }
  ].freeze

  def display_link_detail(link, field)
    content_tag(:p) do
      content_tag(:strong, "#{field[:label]}:") + "\n  " + link.send(field[:name]).to_s
    end
  end

  def link_form_field(f, field)
    content_tag(:div, class: 'field') do
      f.label(field[:name]) +
        tag(:br) +
        f.send(field[:input], field[:name])
    end
  end
end

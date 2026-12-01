# app/helpers/people_helper.rb
module PeopleHelper
  def partner_link(person)
    partner = person.partner
    return nil if partner.nil?

    link_to "#{partner.FirstName} #{partner.LastName}", directory_path(partner)
  end
end

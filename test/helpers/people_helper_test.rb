require "test_helper"

class PeopleHelperTest < ActionView::TestCase
  test "returns nil when person has no partner" do
    person = people(:tom)

    assert_nil partner_link(person)
  end

  test "returns a link to the partner's directory page when partner exists" do
    person = people(:jim)
    partner = person.partner

    result = partner_link(person)

    assert_dom_equal %(<a href="#{directory_path(partner)}">jill jim</a>), result
  end
end

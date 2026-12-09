require "test_helper"

class LogInfoMailerTest < ActionMailer::TestCase
  test "loginfo" do
    @mailing = mailings(:loginfo)
    membership = memberships(:member1)

    email = LogInfoMailer.mailing(membership.id, ActiveStorage::Current.url_options)

    assert_emails 1 do
      email.deliver_now
    end

    assert_equal [ "lcyc@members.lcyc.info" ], email.from
    assert_equal [ "bob@abc.com" ], email.to
    assert_nil email.cc
    assert_equal "[LCYC] Log info verification", email.subject
  end

  test "loginfo falls back to partner email when member email is nil" do
    membership = memberships(:member2)
    member_person = membership.people.find_by(MemberType: "Member")
    partner_person = membership.people.find_by(MemberType: "Partner")

    member_person.update!(EmailAddress: nil)
    partner_email = partner_person&.EmailAddress || "partner@example.com"
    partner_person&.update!(EmailAddress: partner_email)

    email = LogInfoMailer.mailing(membership.id, ActiveStorage::Current.url_options)

    assert_emails 1 do
      email.deliver_now
    end

    assert_equal [ partner_email ], email.to
    assert_nil email.cc
  end
end

package tavernpot

import (
	"chain"
	"strings"
	"testing"
	"time"

	"gno.land/p/nt/testutils/v0"
	"gno.land/p/nt/uassert/v0"
)

// pkgAddr is this realm's own address, funded in tests so Claim/Refund
// payouts have coins to send (in production the coins arrive via
// Contribute's OriginSend).
func pkgAddr() address {
	return chain.PackageAddress("gno.land/r/g187u6fy4vw0tgfeg9a46rylqukh8f2py2pqmsck/tavernpot")
}

func TestCreateAndRender(cur realm, t *testing.T) {
	creator := testutils.TestAddress("creator-render")
	testing.SetRealm(testing.NewUserRealm(creator))
	id := CreatePot(cross(cur), "Save the tavern", 1000000, 7)
	if id < 1 {
		t.Fatalf("bad id %d", id)
	}
	out := Render("")
	if !strings.Contains(out, "Save the tavern") {
		t.Fatalf("render missing pot: %s", out)
	}
	if !strings.Contains(out, "0 / 1000000 ugnot") {
		t.Fatalf("render missing raised/goal: %s", out)
	}
}

func TestContributeAndClaim(cur realm, t *testing.T) {
	creator := testutils.TestAddress("creator-claim")
	donor1 := testutils.TestAddress("donor1-claim")
	donor2 := testutils.TestAddress("donor2-claim")
	testing.IssueCoins(pkgAddr(), chain.Coins{{"ugnot", 1000000}})

	testing.SetRealm(testing.NewUserRealm(creator))
	id := CreatePot(cross(cur), "Claim pot", 1000000, 7)

	// Claim before the goal is reached must abort.
	uassert.AbortsWithMessage(t, cur, "goal not reached", func() { Claim(cross(cur), id) })

	testing.SetRealm(testing.NewUserRealm(donor1))
	testing.SetOriginSend(chain.Coins{{"ugnot", 600000}})
	Contribute(cross(cur), id)

	testing.SetRealm(testing.NewUserRealm(donor2))
	testing.SetOriginSend(chain.Coins{{"ugnot", 400000}})
	Contribute(cross(cur), id)

	pot := getPot(id)
	if pot.Raised != 1000000 {
		t.Fatalf("raised = %d, want 1000000", pot.Raised)
	}
	if !strings.Contains(Render(""), "goal reached") {
		t.Fatalf("render missing goal reached status: %s", Render(""))
	}

	// Only the creator can claim.
	testing.SetRealm(testing.NewUserRealm(donor1))
	uassert.AbortsWithMessage(t, cur, "only creator can claim", func() { Claim(cross(cur), id) })

	testing.SetRealm(testing.NewUserRealm(creator))
	Claim(cross(cur), id)
	if !pot.Claimed {
		t.Fatal("pot not marked claimed")
	}
	if !strings.Contains(Render(""), "claimed") {
		t.Fatalf("render missing claimed status: %s", Render(""))
	}

	// Double claim and contributing to a claimed pot must abort.
	uassert.AbortsWithMessage(t, cur, "already claimed", func() { Claim(cross(cur), id) })
	testing.SetRealm(testing.NewUserRealm(donor1))
	testing.SetOriginSend(chain.Coins{{"ugnot", 1}})
	uassert.AbortsWithMessage(t, cur, "pot closed", func() { Contribute(cross(cur), id) })
}

func TestRefundAfterDeadline(cur realm, t *testing.T) {
	creator := testutils.TestAddress("creator-refund")
	donor := testutils.TestAddress("donor-refund")
	testing.IssueCoins(pkgAddr(), chain.Coins{{"ugnot", 300000}})

	testing.SetRealm(testing.NewUserRealm(creator))
	id := CreatePot(cross(cur), "Refund pot", 1000000, 7)

	testing.SetRealm(testing.NewUserRealm(donor))
	testing.SetOriginSend(chain.Coins{{"ugnot", 300000}})
	Contribute(cross(cur), id)

	// Refund before the deadline must abort.
	uassert.AbortsWithMessage(t, cur, "deadline not passed yet", func() { Refund(cross(cur), id) })

	// Move the deadline into the past (same-package test access).
	pot := getPot(id)
	pot.Deadline = time.Now().Add(-1 * time.Hour)
	if !strings.Contains(Render(""), "expired (refund open)") {
		t.Fatalf("render missing expired status: %s", Render(""))
	}

	// Contributing after the deadline must abort.
	testing.SetOriginSend(chain.Coins{{"ugnot", 1}})
	uassert.AbortsWithMessage(t, cur, "deadline passed", func() { Contribute(cross(cur), id) })

	Refund(cross(cur), id)
	if pot.Raised != 0 {
		t.Fatalf("raised after refund = %d, want 0", pot.Raised)
	}

	// A second refund has nothing left to return.
	uassert.AbortsWithMessage(t, cur, "no contribution from caller", func() { Refund(cross(cur), id) })
}

func TestValidationPanics(cur realm, t *testing.T) {
	creator := testutils.TestAddress("creator-validation")
	testing.SetRealm(testing.NewUserRealm(creator))

	uassert.AbortsWithMessage(t, cur, "title required", func() { CreatePot(cross(cur), "", 1000, 7) })
	uassert.AbortsWithMessage(t, cur, "goal must be positive", func() { CreatePot(cross(cur), "x", 0, 7) })
	uassert.AbortsWithMessage(t, cur, "duration must be positive", func() { CreatePot(cross(cur), "x", 1000, 0) })
	uassert.AbortsWithMessage(t, cur, "pot not found", func() { Claim(cross(cur), 999999) })

	id := CreatePot(cross(cur), "Zero send pot", 1000, 7)
	testing.SetOriginSend(chain.Coins{})
	uassert.AbortsWithMessage(t, cur, "send ugnot to contribute", func() { Contribute(cross(cur), id) })
}

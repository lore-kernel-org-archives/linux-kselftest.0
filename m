Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562015;
	b=uU3+zuBi38kyaqNUH71sQPX4OhARPoWZQgOUjopvJWglb25m2rNESTeLJw8MnRXitdfV
	 xf/GXwkom1Ju90fJ5NHkTYnV7lhI8HP990McChBTg6Gyzmyi4fw/tNYZsMX/V0iG0N93Y
	 0erYZkz6Tp75krCnlunjU5toqQHidfL1VTjZPeHfCMEXrOyyNcOG6IpHRwlbZdWF3g0an
	 tTogY369qw7bA9w4yRd0xCd0wj/t5ABQNP7S53xv9BZd91RxNpMEFrBMS0hXJdi4/zhiC
	 /BTWup4yzQZFr2gKKWaxjYrJIW8dPzOowIQByFv94b7Yh+OCZm8o/hmJhIyO65JKuMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562015;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=j0mossPuRTjAcW+PVXE+CeX+GpI3TYKEbs/bx4IzTzM=;
	b=bunZQzsWYKoFo3zbmteEkXi6n63yhfzYtSb8QJg/UCrKAubmwg+aPBLhsA2CbxKhUR4D
	 KEUTDFKkCv8lJbXctkmeUG5Krkv/o+CCWiOhL4UF/dp4Rj0Y872v1OtkIQ6QfnopC3OtV
	 6ZJ0+8YfycorHJgu9AN7cduQPX5ZrVKPaffznbCN+cIg1ElnHlKpfUYvnL5YsI6y7kHXS
	 sNS2XzGhedFr4VAYPl2LIL+3ORpuBvjzUZLavgbgX04R9KAxU4wrmY46WjVMelsU/GSNp
	 cIVvp/fb+9VUocqbeQgDNE14dfvQiuoKJZcpM0RLzEnxEwWzDHqlIqtTXa9kcK2U5XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KN5eeohw;
	arc=none smtp.remote-ip=95.215.58.97
Received: from mta1.migadu.com (out-97.mta1.migadu.com [95.215.58.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957FD606A31D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 02:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 957FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KN5eeohw
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PENS6TdEs/MhhAjL00G5L+oAhTYZrS+unqvfQC4R2Vk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797562012; v=1; x=1798166812;
 b=KN5eeohw+MwTOvp0B7JYGvGuDLUKTEpnJA5ZhP2fTOrQFGHCI8onCasrf3071/45sTz4t00z
 DcoPjQYZlVnzwhguorK6bp+1Em1HG9JPGnPhzihJfz321OPMNl//R1kbLm1gQB+0nKGrdAzAvdL
 yRmHoAM5fdCRslXpNZeMo/D8=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 376527d5490aa28e;
	Fri, 18 Dec 2026 02:46:52 +0000
X-Mizu-Trace-ID: 376527d5490aa28e
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 10:46:21 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: netdev-bot+sashiko@kernel.org
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, willemb@google.com,
	pabeni@redhat.com, jon.toppins+linux@gmail.com, shuah@kernel.org,
	jay.vosburgh@canonical.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 3/3] selftests: bonding: add tests to verify
 updelay is honored
Message-ID: <aySefbiVikuzbo-E@fedora>
References: <20261215-bond_balance_rr-v1-3-9a19f8aedac3@kylinos.cn>
 <179749844869.3147.9591639504927569448@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179749844869.3147.9591639504927569448@kernel.org>

On Thu, Dec 17, 2026 at 09:07:28AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 4
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] selftests: bonding: test_honored_updelay() races with
>   linkwatch in TLB/ALB
> - [Low] The author identity and the DCO sign-off do not match.
> - [Low] recovery-updelay.sh now sources net/lib.sh instead of
>   net/forwarding/lib.sh, and this drops the root-privilege skip check…
> - [Low] The patch widens what recovery-updelay.sh tests but leaves its
>   header comment unchanged, and it renames every test case without…
> - [Low] test_honored_updelay() in lag_lib.sh only checks half of 'updelay
>   is honored'.
> 
> --
> 
> selftests: bonding: add tests to verify updelay is honored
> 
> This adds test_honored_updelay() to lag_lib.sh. When updelay is greater
> than 2000ms, it checks that a slave stays in GOING_BACK while another
> link is active. It also switches recovery-updelay.sh from
> net/forwarding/lib.sh to net/lib.sh and adds a jq requirement.
> 
> > Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
> 
> [Severity: Low]
> This isn't a bug, but the author is Hangbin Liu <hangbin.liu@linux.dev>,
> while the only Signed-off-by is for liuhangbin@kylinos.cn.
> checkpatch.pl reports this as FROM_SIGN_OFF_MISMATCH.
> 
> The other two patches in the series have the same mismatch:
> "bonding: use curr_active_slave for ignore updelay if available" and
> "selftests: bonding: test recovery updelay for all bonding modes".
> 
> When the series is resent, could the author address be changed to match,
> or a Signed-off-by for hangbin.liu@linux.dev be added?
> 
> > diff --git a/tools/testing/selftests/drivers/net/bonding/lag_lib.sh b/tools/testing/selftests/drivers/net/bonding/lag_lib.sh
> > index f2e43b6c4c811..71852d5a79166 100644
> > --- a/tools/testing/selftests/drivers/net/bonding/lag_lib.sh
> > +++ b/tools/testing/selftests/drivers/net/bonding/lag_lib.sh
> 
> [ ... ]
> 
> > +test_honored_updelay()
> > +{
> > +	local rc
> > +
> > +	# Test A: 2 ports enslaved at the same time. After a while,
> > +	# one port down (eth1 already down in previous testing), then up,
> > +	# the updelay should be honored
> > +	ip netns exec ${SWITCH} ip link set eth1 up
> > +	sleep 1
> > +	# The link state from DOWN to GOING_BACK
> > +	test_going_back ${CLIENT} eth1
> > +	rc=$?
> > +	check_err $rc "honored updelay A: link eth1 should be GOING_BACK"
> > +
> > +	# Test B: one port enslaved, after 2s, second port enslaved (we set
> > +	# eth1 nomaster and then enslave), updelay should be honored.
> > +	ip netns exec ${CLIENT} ip link set eth1 nomaster
> > +	sleep 2
> > +	ip netns exec ${CLIENT} ip link set eth1 master bond0
> > +	sleep 0.5
> > +	test_going_back ${CLIENT} eth1
> > +	rc=$?
> > +	check_err $rc "honored updelay B.1: link eth1 should be GOING_BACK"
> > +
> > +	ip netns exec ${SWITCH} ip link set eth1 down
> > +	sleep 0.5
> > +	ip netns exec ${SWITCH} ip link set eth1 up
> > +	sleep 1
> > +	test_going_back ${CLIENT} eth1
> > +	rc=$?
> > +	check_err $rc "honored updelay B.2: link eth1 should be GOING_BACK"
> > +}
> 
> [Severity: Medium]
> Can Test A race with linkwatch in balance-tlb and balance-alb?
> 
> For modes 5 and 6, bond_miimon_inspect() does not look at
> curr_active_slave when it decides ignore_updelay. It takes the else
> branch and uses bond->usable_slaves instead:
> 
> drivers/net/bonding/bond_main.c:bond_miimon_inspect() {
>     ...
> 	} else {
> 		struct bond_up_slave *usable_slaves;
> 
> 		usable_slaves = rcu_dereference(bond->usable_slaves);
> 
> 		if (usable_slaves && usable_slaves->count == 0)
> 			ignore_updelay = true;
> 	}
>     ...
> }
> 
> Earlier in test_bond_recovery(), the SWITCH side takes eth1 down
> while eth0 is not yet BOND_LINK_UP. The NETDEV_CHANGE from linkwatch
> goes through bond_slave_netdev_event() and bond_update_slave_arr(),
> which leaves usable_slaves->count at 0. When eth0 is later committed
> to BOND_LINK_UP, bond_alb_handle_link_change() only rebuilds the
> array if bond_is_nondyn_tlb() is true.
> 
> tlb_dynamic_lb=1 is the default for balance-tlb and is always set
> for balance-alb. In both modes the count stays at 0, even though
> eth0 is up and the ping succeeds.
> 
> Test A then sets SWITCH eth1 up. veth_open() turns the CLIENT eth1
> carrier on synchronously. The NETDEV_CHANGE that would refresh
> usable_slaves only arrives later, from linkwatch_work.
> 
> bond_mii_monitor() runs bond_miimon_inspect() under rcu_read_lock()
> without RTNL. A miimon tick that lands in that window sees the
> carrier up with a stale count of 0. It sets ignore_updelay, zeroes
> slave->delay and proposes BOND_LINK_UP rather than BOND_LINK_BACK.
> test_going_back() then fails.
> 
> With updelay 5000 and 10000 in modes 5 and 6, Test A can therefore
> fail intermittently. The result depends on whether the miimon tick
> or linkwatch_work runs first.
> 
> When linkwatch wins, Test A passes, but it doesn't cover the case its
> comment describes (two ports enslaved at the same time). Checking
> eth1 right after create_bond() would seem to hit the stale count on
> the second miimon tick every time in these modes.
> 
> Should the first patch in the series ("bonding: use
> curr_active_slave for ignore updelay if available") also handle the
> stale usable_slaves count? For example, it could use
> curr_active_slave for balance-tlb and balance-alb, or refresh the
> array on link-up when tlb_dynamic_lb is set. Or should Test A be
> restructured so its result doesn't depend on this ordering?

I will handle balance-tlb/alb in patch 01.

Thanks
Hangbin

> 
> [Severity: Low]
> Does test_honored_updelay() check that updelay is honored, or only that
> eth1 is still in GOING_BACK at one sample point?
> 
> Each sub-test reads mii_status once and never waits for eth1 to reach UP.
> In bond_miimon_inspect(), a BOND_LINK_BACK slave counts down slave->delay
> once per miimon tick before it is promoted:
> 
> drivers/net/bonding/bond_main.c:bond_miimon_inspect() {
>     ...
> 			if (slave->delay <= 0) {
> 				bond_propose_link_state(slave, BOND_LINK_UP);
> 				commit++;
> 				ignore_updelay = false;
> 				continue;
> 			}
> 
> 			slave->delay--;
>     ...
> }
> 
> The commit message's narrower claim holds: a slave that skips updelay
> entirely would fail these checks.
> 
> With updelay 5000 or 10000, though, all three checks still pass in two
> cases:
> 
> - a slave that stays in BACK forever;
> - a slave promoted after about 1.5s instead of 5s.
> 
> Nothing checks the move to UP before lag_reset_network deletes bond0.
> 
> In B.2, eth1 is still in BACK from B.1, with roughly 4.5s of updelay
> left. If the bond never noticed the down/up flap, wouldn't the B.2 check
> still read GOING_BACK and pass?
> 
> Could a slowwait/busywait for mii_status == UP within updelay plus a
> margin be added? A check that it is not UP before updelay minus a margin
> would also help.
> 
> >  test_bond_recovery()
> >  {
> > +	local delay="$6"
> >  	RET=0
> 
> [ ... ]
> 
> > @@ -161,6 +203,11 @@ test_bond_recovery()
> >  
> >  	local rc=$?
> >  	check_err $rc "Bond failed to recover"
> > -	log_test "$1 ($2) bond recovery"
> > +
> > +	if [ "$delay" -gt 2000 ]; then
> > +		test_honored_updelay
> > +	fi
> > +
> > +	log_test "$1 ($2) bond recovery updelay $delay"
> 
> [Severity: Low]
> This isn't a bug, but this rename changes the name of every test case
> reported for all modes and delays. CI tracking keyed on case names will
> see all the old cases disappear. The new names are an improvement, but
> could the commit message mention the rename?
> 
> Also, the header of recovery-updelay.sh still describes only the
> ignore-updelay half of bonding.rst 13.1:
> 
> # Regression Test:
> #  When the bond is configured with down/updelay and the link state of
> #  slave members flaps if there are no remaining members up the bond
> #  should immediately select a member to bring up. (from bonding.txt
> #  section 13.1 paragraph 4)
> 
> For updelay 5000 and 10000, the script now also runs
> test_honored_updelay(). The header doesn't describe what the
> "honored updelay A/B.1/B.2" failures mean. Could it be updated as well?
> 
> > diff --git a/tools/testing/selftests/drivers/net/bonding/recovery-updelay.sh b/tools/testing/selftests/drivers/net/bonding/recovery-updelay.sh
> > index 6b2e2f2ed8896..1858270966c69 100755
> > --- a/tools/testing/selftests/drivers/net/bonding/recovery-updelay.sh
> > +++ b/tools/testing/selftests/drivers/net/bonding/recovery-updelay.sh
> > @@ -18,14 +18,12 @@
> >  #  +-------------+       +-----------+
> >  #     172.20.2.1           172.20.2.2
> >  
> > -
> > -REQUIRE_MZ=no
> > -REQUIRE_JQ=no
> > -NUM_NETIFS=0
> >  lib_dir=$(dirname "$0")
> > -source "$lib_dir"/../../../net/forwarding/lib.sh
> > +source "$lib_dir"/../../../net/lib.sh
> >  source "$lib_dir"/lag_lib.sh
> >  
> > +require_command jq
> > +
> 
> [Severity: Low]
> Does this switch drop the root-privilege skip? net/forwarding/lib.sh runs
> this check when it is sourced:
> 
> tools/testing/selftests/net/forwarding/lib.sh:
> if [[ "$(id -u)" -ne 0 ]]; then
> 	echo "SKIP: need root privileges"
> 	exit $ksft_skip
> fi
> 
> net/lib.sh has no equivalent, and the patch only adds require_command jq.
> 
> A non-root run used to end with a clean ksft SKIP. Now the ip netns add
> and ip link add calls in lag_setup_network fail, and the script reports
> test failures instead.
> 
> The commit message says "net/lib.sh is enough for lag_lib.sh's recovery
> path". Should a root check be added here, or the change be mentioned?
> 
> >  cleanup()
> >  {
> >  	lag_cleanup
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-bond_balance_rr-v1-0-9a19f8aedac3%40kylinos.cn

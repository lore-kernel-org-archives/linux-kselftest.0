Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901935;
	b=SzPwlS9KN9eLHDD5Tvo1+qVgYt4jTd6yscpr9NSHvViuh3pQ/QjQboVVwHiyY6V4BPGG
	 UeZKpaAa74DdorByCPwkscKQ77EvMhSlmwUfIClbZgd7CL3nUQCvnUqCRpHqeWWPVaola
	 sspHMvf5yq6Sh9Ai+5boZw8dEwqeSxXvTaxUakyYxQ4X6FdRlZ6UVPb90D0yG4Jt64Mwz
	 rjORN3oxGMcRxSgMJZTW2g2jrC6ZG7B42MxMAABQchUp0plYifR78tJVTE77VHIf1Bd+o
	 to9uU5pK7gQGEOQpgAUa1Mgg4o+DQtiaiU9dcc893vmJANiF7XhBlaVSMMsHeWCMYtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901935;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u1VUZ+dnd4FpRx6Usvg5C3PXPrrI3Sn4DWbaY7WLW14=;
	b=GmM5FgqGIGxMJUewbiPw70x4iCLTkSnAvd0g52bz2H89m25K3YJQ9V1Vf6hWzzHy7OK+
	 vumTIX8dIt38T0gyzKUEa+V38qBDprdrP675SwcXGrpFeS3BQ1ufkAVuG7SB343ld9f0n
	 lIobOz9EKE99liUGJMZ8Fn56J+vowY3R7TAJW8/0Vm9g+Lnea3j2ZFoR3fUZ1MVF9eraQ
	 bBQVjt7AvAPN8ZaGNbEfvB4SpVDQta4syvTMwjqaODNyU01qZHWnV6gr2DGZg4jxn01u5
	 osT4d28wgOcBY3MmGmv+5/WjvTVzNXSW6OT8aMHzDtOrVDCAniK5AERflra62YuYdlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fk7Yeemx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B59606A338;
	Thu, 10 Dec 2026 11:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fk7Yeemx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A160E1F0092B;
	Thu, 10 Dec 2026 11:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901935;
	bh=u1VUZ+dnd4FpRx6Usvg5C3PXPrrI3Sn4DWbaY7WLW14=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fk7Yeemxs6QwCZlBGnCVMYl10WyOboVGd40USKJoT5hQ977Q3IGi1zD8Jr50dubBu
	 Kg+yX+1O/XAlizk/St+0pcabmgaahxHr9Zkq69sq7BjK/q4UvyUOoOHLnjV4KzJ3jQ
	 Q3Te8gsuLip6PQllnB1CZTWrvIJ8bXga5MVHu/05PHZWZNx8OSH2xIHG+i9IHzofco
	 6ZWi5PJMUU5k6WuvLFiL3kkLtC57yQtpDEZYPtpGXioaSGNMrQvqmQ1u227PF9FiCv
	 f53HzBRr8jpc0OjhrEgXW5uga0BjLfOb1sq1lCbSCwiUH3mutYTXDiEXv5FT00eAYZ
	 5K2dSLGwLeDOA==
Subject: Re: [PATCH net 2/2] selftests: net: add VLAN over macsec MTU test
From: netdev-bot+sashiko@kernel.org
To: xiaolinkui@126.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, shuah@kernel.org, sd@queasysnail.net,
 netdev@vger.kernel.org, horms@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, xiaolinkui@kylinos.cn
Date: Thu, 10 Dec 2026 11:25:34 +0000
Message-ID: <179690193419.3148.11564663219429742321@kernel.org>
In-Reply-To: <20261207082050.1768398-3-xiaolinkui@126.com>
References: <20261207082050.1768398-3-xiaolinkui@126.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix in this series ("vlan: fix MTU propagation over
  macsec") saturates the VLAN-over-macsec limit at 0 'to avoid the…
- [Medium] mtu_shrink_below_vlan_hlen() relies on a fixed `sleep 0.5`
  (line 99) for the deferred VLAN MTU work to run before its negative…
- [Low] The commit message gets the unpatched behaviour wrong for the
  first test case.
- [Low] Neither test case checks that its setup actually happened before
  asserting the result, so either can pass without exercising its…

--

selftests: net: add VLAN over macsec MTU test

This adds vlan_macsec_mtu.sh, a selftest for VLAN-over-macsec MTU
propagation, and registers it in TEST_PROGS. The first case shrinks the
dummy lower device MTU and expects the VLAN MTU to be clamped to
macsec_mtu - 4. The second case shrinks the macsec MTU below VLAN_HLEN and
expects the VLAN MTU to stay unchanged.

> deferred work to run before checking the VLAN MTU is unchanged. Without
> the fix the VLAN MTU is clamped to the macsec MTU, so both cases fail on
> an unpatched kernel.

[Severity: Low]
Is this accurate for the mtu_shrink case? With lower0 at 1400, macsec0
drops to 1368. The unpatched vlan_dev_work() then calls
netif_set_mtu(vlandev, 1368), and vlan_dev_change_mtu() rejects it because
max_mtu becomes 1368 - VLAN_HLEN = 1364:

net/8021q/vlan_dev.c:vlan_dev_change_mtu() {
	...
	if (netif_reduces_vlan_mtu(real_dev))
		max_mtu -= VLAN_HLEN;
	if (max_mtu < new_mtu)
		return -ERANGE;
	...
}

That error was ignored, so vlan10 stays at 1464. It is not clamped to the
macsec MTU. Only mtu_shrink_below_vlan_hlen ends with the VLAN MTU equal to
the macsec MTU: 2 - 4 wraps as unsigned, the check passes, and vlan10
becomes 2.

The companion patch "vlan: fix MTU propagation over macsec" describes the
first case as "macsec0 clamps to 1368, vlan10 stays at 1464 instead of
1364", so the two commit messages disagree.

Both cases do still fail on an unpatched kernel. Could the description of
the first case be corrected?

> diff --git a/tools/testing/selftests/net/vlan_macsec_mtu.sh b/tools/testing/selftests/net/vlan_macsec_mtu.sh
> new file mode 100755
> index 0000000000000..9c0b66454f5ea
> --- /dev/null
> +++ b/tools/testing/selftests/net/vlan_macsec_mtu.sh
> @@ -0,0 +1,113 @@

[ ... ]

> +mtu_shrink_below_vlan_hlen()
> +{
> +	local overhead vlan_mtu before
> +
> +	RET=0
> +	create_stack
> +
> +	# Shrink the lower device until the macsec MTU is below VLAN_HLEN:
> +	# no room is left for the VLAN header and there is no meaningful
> +	# clamp target, so the VLAN MTU must be left alone. Without the fix
> +	# the limit subtraction underflows and the VLAN MTU is clamped to
> +	# the macsec MTU instead.

[Severity: Medium]
The companion fix saturates the limit at 0 in vlan_device_event() and
vlan_dev_work():

	max_mtu = max_mtu > VLAN_HLEN ? max_mtu - VLAN_HLEN : 0;

The other two places that compute the same limit still subtract without
saturating. One is vlan_dev_change_mtu(), quoted above, which wraps to
0xfffffffe when the macsec MTU is below 4. The other is vlan_newlink():

net/8021q/vlan_netlink.c:vlan_newlink() {
	...
	max_mtu = netif_reduces_vlan_mtu(real_dev) ? real_dev->mtu - VLAN_HLEN :
						     real_dev->mtu;
	if (!tb[IFLA_MTU])
		dev->mtu = max_mtu;
	else if (dev->mtu > max_mtu)
		return -EINVAL;
	...
}

With macsec0 at MTU 2, wouldn't "ip link set vlan10 mtu 65535" succeed?
dev_validate_mtu() only checks against the VLAN's own max_mtu of
ETH_MAX_MTU.

Similarly, creating a new VLAN on macsec0 without IFLA_MTU would store
0xfffffffe in dev->mtu, and register_netdevice() does not re-check it.
With IFLA_MTU, the dev->mtu > max_mtu check can never reject.

The fix's commit message says vlan_newlink() and vlan_dev_change_mtu()
already enforce this limit, and that the new code mirrors
vlan_dev_change_mtu(). That does not seem to hold when the macsec MTU is
below VLAN_HLEN.

This test only exercises the notifier and deferred work path. It passes
while the same wrap is still reachable through ip link set and ip link add
on top of macsec0. Should those two sites be saturated as well, and should
the test cover them?

> +	before=$(mtu_get vlan10)
> +	overhead=$((1500 - $(mtu_get macsec0)))
> +	ip -n "$NS" link set dev lower0 mtu $((overhead + 2))
> +
> +	# The clamp runs in deferred work. Wait for the macsec MTU to reach
> +	# the sub-VLAN_HLEN target so the VLAN work has been scheduled, then
> +	# give it a moment to run before checking the VLAN MTU was left alone.
> +	busywait "$BUSYWAIT_TIMEOUT" mtu_is macsec0 2
> +	sleep 0.5

[Severity: Medium]
Is sleep 0.5 enough to make this check reliable? The busywait on macsec0
does not synchronize with the VLAN work.

ip link set dev lower0 mtu runs under rtnl. macsec_notify() calls
dev_set_mtu() on macsec0 synchronously, and vlan_device_event() only
schedules the work:

	netdev_work_sched(vlandev, VLAN_WORK_MTU);

So macsec0 is already at 2 when ip returns, and the busywait succeeds on
its first poll.

The VLAN work then runs later from the single global netdev_work item
queued by schedule_work(). netdev_work_proc() takes rtnl_lock through
netdev_lock_ops_compat() before calling vlan_dev_work(). Under rtnl
contention, such as net selftests running in parallel in CI, or with a
busy system_wq on a debug kernel, this could take longer than 500 ms.

The assertion is negative. An unpatched or regressed kernel whose work has
not run yet would still read the old MTU and report OK.

The commit message says the test "waits for the macsec MTU to settle and
the deferred work to run", but nothing here waits for the deferred work.
Can this case falsely pass on the kernel it is meant to catch?

> +
> +	vlan_mtu=$(mtu_get vlan10)
> +
> +	((vlan_mtu == before))
> +	check_err $? "vlan10 mtu $vlan_mtu, expected unchanged $before"

[Severity: Low]
Can this pass without the sub-VLAN_HLEN state ever being reached? The exit
status of ip -n "$NS" link set dev lower0 mtu $((overhead + 2)) is
discarded, and so is the result of the busywait on macsec0.

If macsec0 never reaches MTU 2, no clamp work runs and vlan10 keeps its
MTU. After a busywait timeout, this would report OK even on an unpatched
kernel.

mtu_shrink() has a similar gap:

	macsec_mtu=$(mtu_get macsec0)
	expected=$((macsec_mtu - 4))

If macsec0 did not shrink, expected is 1468 - 4 = 1464. That is vlan10's
initial MTU, so the busywait succeeds immediately and the clamp is never
tested.

This does not trigger today: dummy and macsec both have a min_mtu of 0, and
macsec_notify() updates macsec0 synchronously. Would it make sense to
call check_err on these setup steps anyway?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207082050.1768398-1-xiaolinkui%40126.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127954;
	b=wb4jWUfs82GHDXQcOt2kklmCFQf9pM1qZ3dlMhxIrBrnuuwIHBLo2Wq0wfGE4EJiQMop
	 XoTWbslMhyukmJJduTGjSw7fUSdZaIEcqH/NZZZYdLDqv3p4TjgZsVXk7xm0E/rZW+KDi
	 uMqLWuHNYICsiHzMLfAte4H8D+cN88emlsiresJ1IQGbXlqU0pQ7bjywq3IUXskZaRQ/K
	 0ToU+HLK9LdhXdHZLWUaPyxDO6MqsrmiGd4M+EUgCBlY1I6wFU4gqJrsxrkkHR8AzQnlw
	 6R5Wvp5a8VoMnC1Nk/+Ka912si+AtCnhBvKeA0ePpH/9kDWc9yd1qjd6iO/IZS+V3xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127954;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RXPZ5qrF0UC068DTbUGR+bTC+JgbfGv6UJ/4J5YS/Hg=;
	b=xAtjD7RdYxtDxM1pJU3IfWLufg1cTSCCpOeNUaksmEZbrlqcypPeuMCgHUuHfWhVpgHZ
	 FT+mAsBgbPfoytKAenC/eABVNfyvgoSLqV4V/2gV7LHOBz/iKS5R1VbII/Rk6+DICrFnq
	 ngwReUai3199MNj3Zwfm1y3uR86GPC6DIi3Cl04bGnjvutQwj4YsNRoQnOlNocY9DjJfA
	 P98/3VnSt5onfafvWqigL2pR58k/vpW7ih7W9BLvFN7KzGWPD5oTg3RvXLuJ1QiIp8bxK
	 0+/6nY/o0ZnhtiwbviwVizTVNShKXRMYDMb8LijmF44JoYLugNreczpdRvtSkR85iZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhymW3hD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D491D606A33B;
	Sun, 13 Dec 2026 02:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhymW3hD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719691F00936;
	Sun, 13 Dec 2026 02:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797127954;
	bh=RXPZ5qrF0UC068DTbUGR+bTC+JgbfGv6UJ/4J5YS/Hg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fhymW3hDfcJwH0yZilgZHQR34DDiy7Gqx0hR85T/sDczI7mlz7OVMvKZJWTbaR37c
	 fM9/oBBmbeQ43OVcKxYr/lByUh6zdbOTxsFqoOaFO0rgYVtLr89hUF6JvfpcMOQG1M
	 b4vKHEGckEA/Jaa3pMhIQc2xWnIYyAAhhaikY0R+JV5mlt2Tkk/GzWiTllTSGC8P/B
	 xgvyzqblXX4TjiX7TOLgzizwrzCovV+lMqwRaxne7MYRHvDaHGcgslYRp102wDGxoO
	 nulgRT3TLSNfrRJMv9n+qYaKOShur2xs/VBXBczHPaClRplUY0iWWlVOvpJrXc3npx
	 YVVsLKoTOww7g==
Subject: Re: [PATCH net-next v2 2/2] selftests: net: add test for ipv6
 strict_router_selection
From: netdev-bot+sashiko@kernel.org
To: florian.fainelli@broadcom.com
Cc: netdev@vger.kernel.org, angus.peng@broadcom.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 yoshfuji@linux-ipv6.org, dsahern@kernel.org, shuah@kernel.org,
 kuniyu@google.com, jiayuan.chen@linux.dev, maoyi.xie@ntu.edu.sg,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 bcm-kernel-feedback-list@broadcom.com
Date: Sun, 13 Dec 2026 02:12:32 +0000
Message-ID: <179712795297.3136.16813342615936356579@kernel.org>
In-Reply-To: <051407815b226b71dddc0c4697e186deec653976.1796431651.git.florian.fainelli@broadcom.com>
References: <051407815b226b71dddc0c4697e186deec653976.1796431651.git.florian.fainelli@broadcom.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] selftests: net: VALID router first in leaf order weakens
  INCOMPLETE rank check
- [Low] The commit message ends with a Gerrit trailer, `Change-Id:
  Ie5831b8665de5cbe06713f0474c073da654988e7`.
- [Low] In test_enabled_no_probing(), the comment says the second
  reset_state() gives "fresh routes (probe rate limit state is per…
- [Low] In test_sysctl_default_range(), the out-of-range check compares
  against a hard-coded 1 instead of the value before the write of 2.
- [Low] In test_disabled_forwarding_ignores_neigh(), the second
  reset_state call at line 285, before the "no round-robin" check, has…
- [Low] selftests: net: ipv6_strict_router_select.sh hand-rolls lib.sh
  helpers

--

selftests: net: add test for ipv6 strict_router_selection

This adds a selftest for net.ipv6.route.strict_router_selection. It sets
up two same-metric default routes with nexthop objects in one namespace,
sets the neighbour entries by hand, and reads the selected router back
with "ip route get" on the output and input paths. The checks cover the
sysctl range, reachability preference, round-robin, incomplete entries,
RFC 4191 preference tie-breaking and suppression of probing.

> diff --git a/tools/testing/selftests/net/ipv6_strict_router_select.sh b/tools/testing/selftests/net/ipv6_strict_router_select.sh
> new file mode 100755
> index 0000000000000..c898b8f269489
> --- /dev/null
> +++ b/tools/testing/selftests/net/ipv6_strict_router_select.sh
> @@ -0,0 +1,551 @@

[ ... ]

> +# Checked behaviour:
> +#  - the sysctl defaults to 0 and only accepts 0 and 1
> +#  - disabled: with forwarding on, neighbour state is ignored and FIB leaf
> +#    order decides (upstream behaviour, unchanged)

[Severity: Low]
This isn't a bug, but "(upstream behaviour, unchanged)" reads as if the
script lives in a downstream tree. Once it is merged upstream, strict
mode off is simply the default behaviour, so the wording may confuse
readers there.

Similarly, the commit message ends with a Gerrit trailer:

  Change-Id: Ie5831b8665de5cbe06713f0474c073da654988e7

checkpatch.pl warns about this (GERRIT_CHANGE_ID), and netdev does not
accept it. Could both be removed before the patch is applied?

[ ... ]

> +test_sysctl_default_range()
> +{
> +	local val
> +
> +	RET=0
> +

[ ... ]

> +	dut sysctl -qw "$SYSCTL=1" 2>/dev/null
> +	val=$(dut sysctl -n "$SYSCTL")
> +	[ "$val" = 1 ] || {
> +		RET=$ksft_fail
> +		retmsg="could not set $SYSCTL to 1"
> +	}
> +
> +	# Write the file directly, sysctl(8) does not always report the failure
> +	# in its exit status
> +	dut sh -c "echo 2 > /proc/sys/${SYSCTL//.//}" 2>/dev/null
> +	val=$(dut sysctl -n "$SYSCTL")
> +	if [ "$val" != 1 ]; then
> +		RET=$ksft_fail
> +		retmsg="out of range value 2 not rejected, got '$val'"
> +	fi

[Severity: Low]
The script sources lib.sh but then open codes several things that
lib.sh already provides.

The main loop walks $ALL_TESTS directly. tests_run() in lib.sh walks
${TESTS:-$ALL_TESTS} and runs each test inside in_defer_scope. With
the open coded loop, the usual TESTS=... way of running a single case
does not work.

The background ping is stopped with a bare kill in cleanup() and twice
in test_enabled_incomplete_sticky(). kill_process() also waits for the
process, so it is gone before the namespaces are torn down. A defer
right after the ping is started would also work. It could restore
net.ipv6.neigh.r2.retrans_time_ms on every exit path from the test as
well.

check_selected() and the test functions assign RET=$ksft_fail and
retmsg directly. When several assertions fail in one test, each
failure overwrites retmsg, and log_test() reports only the last one.
check_err() goes through ret_set_ksft_status(), which keeps the first
message. That would also fix the misleading "got '0'" message that
test_sysctl_default_range() can print.

Could the script use tests_run, kill_process (or defer) and
check_err/check_fail instead of the open coded versions?

[Severity: Low]
Can this report the wrong cause if the earlier write of 1 fails?

If "sysctl -qw $SYSCTL=1" does not take effect, val stays 0 and retmsg
becomes "could not set ... to 1". The write of 2 is then correctly
rejected and val is still 0. The hard-coded comparison against 1 still
matches, though, so retmsg is overwritten with:

  out of range value 2 not rejected, got '0'

log_test() prints only the last retmsg, through
handle_test_result_fail()->log_test_result() in lib.sh. The real cause
is therefore lost.

Would it be better to compare against the value read just before the
write of 2?

[ ... ]

> +test_disabled_forwarding_ignores_neigh()
> +{

[ ... ]

> +	# And no round-robin either with both routers unreachable
> +	reset_state
> +	local seq
> +	for path in $PATHS; do
> +		seq=$(selected_gws "$path" 4)
> +		if [ "$seq" != "$GW1 $GW1 $GW1 $GW1 " ]; then

[Severity: Medium]
Does this second check prove that an INCOMPLETE router ranks below a
valid one, or only that it does not rank above it?

reset_state() appends the nhid 1 route before the nhid 2 route, so r1
is first in fn->leaf. Here r1 is made permanent, r2 is the one left
INCOMPLETE, and GW1 is expected.

Both routes have the same metric, device score and preference.
find_match() only replaces the current best when m > *mpri, so equal
scores go to the earlier route in leaf order. The first phase does not
move fn->rr_ptr either: r2 scores positive, do_rr is cleared, and the
walk in __find_rr_leaf() still starts at r1.

Suppose a regression made RT6_STRICT_RANK_PROBING equal to
RT6_STRICT_RANK_VALID. r1 would then still win on leaf order and this
check would pass.

The sticky check before it is fine, because there the INCOMPLETE
router is the second one. For the ranking check the valid router has
to be the later one in leaf order.

Could a case be added where r1 is being resolved (ping -I r1 to GW1,
with retrans_time_ms stretched on r1) and r2 is permanent, with GW2
expected? That would match test_enabled_prefers_reachable(), which
already covers both leaf orders for failed and missing entries.

[Severity: Low]
Should this reset_state call have the same failure guard as the others?

  reset_state || { RET=$ksft_fail; retmsg="route setup failed"; }

It is the only reset_state() call in the script whose failure goes
unchecked. If the nexthop adds fail, there is no default route. The
failure then shows up as "path rotated" and not as a setup failure.

Now suppose only the last step of reset_state() fails:

  dut ip -6 route append default nhid 2 $r2_opts || return 1

Only the r1 route is installed, so every lookup returns fe80::1. The
check then passes without ever testing the two-route case.

[ ... ]

> +	# Same with strict mode: fresh routes (probe rate limit state is per
> +	# route), no NS may leave
> +	reset_state || { RET=$ksft_fail; retmsg="route setup failed"; }

[Severity: Low]
Is "per route" accurate here? The RFC 4191 probe rate limit state is
fib6_nh->last_probe. rt6_probe() in net/ipv6/route.c reads it and
updates it with cmpxchg().

The routes here use nhid, so that fib6_nh belongs to the nexthop object
and not to the fib6_info. nh_create_ipv6() in net/ipv4/nexthop.c calls
fib6_nh_init(), which initializes last_probe.

The state is therefore per nexthop. The strict mode check starts from a
fresh state only because reset_state() also runs "ip nexthop flush" and
recreates ids 1 and 2.

If reset_state() were later changed to recreate only the routes, the
negative check would run against a fib6_nh that is already rate limited.
It would then pass even with probing suppression broken.

Could the comment say that the state is per nexthop object?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796431651.git.florian.fainelli%40broadcom.com

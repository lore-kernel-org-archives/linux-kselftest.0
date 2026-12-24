Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111854;
	b=fctPZYjIN0pbGdAnsAz5EBojU3dbNmY/cyGKmSVkPhyKKXjiBa+rYeFacbP7P/bo7yKy
	 5hLNnktI8W/hCzXtiVYzIndZyFja2klDycBgSznNjh7O9d326XmJR4w/bDiSriUSvd+fO
	 zxVnIPdf6vHPpdhGirZvfjT9S581yVdNoWo/Ay0TtaC+O9nipchq1PBDbhOQv6NqMbw8n
	 /drhVgPAt9oIjhsvcrXsG33b+kcHV+ZfwgnEQ5XuYIf+pAootI2rGr7DaHtsH6Gj1ldIf
	 gOIPz09u2f3C79JgqcftXyJBp41nNGvOR3V7PWx+Ecvd65gglL6DRIbadncyJwB5wuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111854;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+dJkVyWKF+QgK/ZcIjKRlLj/mT7f5y7H3HhS+G46L2I=;
	b=fNsEd06VDYRiaHHuRXP3hcYZ20oM9zX/a3ivtogzim9QRZrx2ZSWUB7MVVJJwW3RESKe
	 HrAHWQBUpsUty00hvkO3+eD/1GLNMQ5D0qquv4UxxNmFSvEWvr98HQNbQBW0zPjqKU22h
	 v2rYnA+Xm4/v8ajyeo2D/9Ii62nrz3JD4YyWLWBzCN4oWi9RDp6pmpemhugYzKytR711m
	 /I1Ol/LMaaPchmQelKH57L2clcMFftK5V6np91O4hcAq8Of0YNwZek6hhqZb7ttCTf/8I
	 hxwGxCHLD198ZwZQqRncIETho3pRIK+wFWuM4jGOUnBAV/vaZk+u1MvqEU/hECUMhsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oaSjFAg/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE30606A31A;
	Thu, 24 Dec 2026 11:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaSjFAg/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 536E11F000D9;
	Thu, 24 Dec 2026 11:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111854;
	bh=+dJkVyWKF+QgK/ZcIjKRlLj/mT7f5y7H3HhS+G46L2I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oaSjFAg/fJ36vOcywKrYh5TNVnq4ZEPHtE/6mLuIkZNVW1aXyPeTe02C3uegHmNgi
	 6N6BFYq+8UjB7nhHKRWy3wx6ZbHXklQ+Qb5ObTiScXI/10PEl9kM286hvPaicOykLU
	 TgxZnxLK3V+G2VJKD8U+au0f/pMtwO/rJ6jHrE7Ij/xr+bJbp7sx5r8dINmOyTLimD
	 BxxNqYdWU4U9Q5pKOH4bu9eTdSinZYoK08in6PurmBUr7iciI8mGUd/kUHb32Sp/9K
	 HYA5K5VStu0REieBdi88l3NjE3l3YwaleitCTo2rSBEG7cW5p5zx0f6eWR2sfo0dV8
	 SqAlXllq+aEVw==
Subject: Re: [PATCH net v2 2/2] selftests: net: add SRv6 HMAC validation test
From: netdev-bot+sashiko@kernel.org
To: 1578597627@qq.com
Cc: andrea.mayer@uniroma2.it, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, shuah@kernel.org, horms@kernel.org,
 stefano.salsano@uniroma2.it, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:30:52 +0000
Message-ID: <179811185287.179043.15451739923714828092@kernel.org>
In-Reply-To: <tencent_3EEC101CD59C1302E39A86093FF8028DEE08@qq.com>
References: <tencent_3EEC101CD59C1302E39A86093FF8028DEE08@qq.com>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new srv6_hmac_test.sh only runs when the kernel has
  CONFIG_IPV6_SEG6_HMAC=y, but the patch does not add that option to…
- [Medium] The script pipes the HMAC secret into `ip sr hmac set 1
  sha256` (lines 63 and 104).
- [Medium] run_raw_case() starts run_icmp_listener() and
  run_fwd_listener() in the background ('&', lines 123 and 149) and…
- [Low] Tests 1 and 2 ('encap/encap.red with HMAC is delivered') never
  reach the new Last Entry/Segments Left check in ipv6_srh_rcv(), and…
- [Low] Test 3 ('SRH without HMAC is dropped when seg6_require_hmac=1')
  can pass without exercising the drop it names.
- [Low] The test is titled 'add SRv6 HMAC validation test' ('SRv6 HMAC
  receive-path test' in the script header), but no case sends an SRH…
- [Low] Both veth pairs are created in the caller's (init) network
  namespace (lines 67-68) and then moved into the test namespaces with…
- [Low] `TMPDIR=$(mktemp -d)` (line 32) is not checked.
- [Low] selftests: net: srv6_hmac_test.sh duplicates lib.sh and breaks
  KTAP

--

selftests: net: add SRv6 HMAC validation test

This adds srv6_hmac_test.sh, a self-contained selftest that builds a
tx -- rx -- dst namespace topology to exercise the SRv6 HMAC receive path.
It checks delivery of kernel encap/encap.red with HMAC and the drop of an
SRH without HMAC when seg6_require_hmac=1. It also sends two malformed raw
SRHs over AF_PACKET and expects them to be dropped with an ICMPv6
Parameter Problem.

> diff --git a/tools/testing/selftests/net/srv6_hmac_test.sh b/tools/testing/selftests/net/srv6_hmac_test.sh
> new file mode 100755
> index 0000000000000..9edf6509184e4
> --- /dev/null
> +++ b/tools/testing/selftests/net/srv6_hmac_test.sh
> @@ -0,0 +1,288 @@

[ ... ]

> +SECRET="srv6-hmac-selftest"
> +TMPDIR=$(mktemp -d)

[Severity: Low]
What happens if mktemp -d fails here, for example when /tmp is full or
read-only? TMPDIR would be empty, and run_raw_case() would then build its
output paths as /icmp-<name> and /fwd-<name>:

	local icmpf="$TMPDIR/icmp-$name" fwdf="$TMPDIR/fwd-$name"

The listeners and the echo 0 fallback would then write into / as root.
cleanup() would run rm -rf "", which removes nothing.

This also overwrites the commonly exported TMPDIR, so child processes
inherit the test's private directory. Would a different variable name and
a check on the mktemp result be safer?

> +TXMAC=""

[ ... ]

> +ip netns add "$ns_dst" 2>/dev/null || skip "cannot create netns"
> +
> +if ! printf '%s\n' "$SECRET" | ip netns exec "$ns_rx" ip sr hmac set 1 sha256 >/dev/null 2>&1; then
> +	skip "SRv6 HMAC support not available"
> +fi

[Severity: Medium]
Will this test ever run in CI? tools/testing/selftests/net/config enables
CONFIG_IPV6_SEG6_LWTUNNEL=y but not CONFIG_IPV6_SEG6_HMAC. In
net/ipv6/Kconfig, IPV6_SEG6_HMAC is a plain bool with no default, and
nothing selects it:

    config IPV6_SEG6_HMAC
    	bool "IPv6: Segment Routing HMAC support"

On a kernel built from the selftests config fragment, ip sr hmac set fails
here and the whole script exits with KSFT_SKIP. That also skips test 5,
which uses require_hmac=0 and no HMAC TLV and could otherwise run on a
non-HMAC kernel.

The commit message says:

    On a kernel without the Last Entry/Segments Left fix, test 4 observes
    the malformed packet being forwarded (fwd > 0, icmp == 0) and test 5
    observes no ICMPv6 Parameter Problem, so the test fails; with the fix
    all five tests pass.

With the standard config the test would only skip, so it neither fails
nor passes.

Should CONFIG_IPV6_SEG6_HMAC=y be added to
tools/testing/selftests/net/config?

[Severity: Medium]
Does piping the secret into ip sr hmac set work when a controlling
terminal exists?

iproute2 reads the secret in ip/ipseg6.c with getpass(). glibc getpass()
opens /dev/tty first and reads stdin only when there is no controlling
terminal.

When the test runs from an interactive shell (directly, via make
run_tests, or via run_kselftest.sh), the piped SECRET would be ignored.
The prompt would go to /dev/tty, which bypasses >/dev/null 2>&1.

Under tools/testing/selftests/kselftest/runner.sh, tap_timeout() runs the
test under an inner timeout without --foreground:

    /usr/bin/timeout --foreground "$kselftest_timeout" \
    	/usr/bin/timeout "$kselftest_timeout" $1

That puts the test in a background process group. getpass() calling
tcsetattr() on the tty would then raise SIGTTOU, and the test would stop
until the kselftest timeout.

If someone presses Enter instead, the empty secret becomes a delete
request for a key that does not exist. The command fails, and the script
reports "SKIP SRv6 HMAC support not available".

Any other typed secret will not match the hard-coded b'srv6-hmac-selftest'
used to build the test 4 MAC. Test 4 would then fail with icmp=0 err=0.

The same applies to the ns_tx key setup further down, whose return value
is not checked at all:

    printf '%s\n' "$SECRET" | ip netns exec "$ns_tx" ip sr hmac set 1 sha256 >/dev/null 2>&1

Could these commands run without a controlling terminal (for example
under setsid), and could the ns_tx result be checked?

> +
> +ip link add "$veth_tx" type veth peer name "$veth_rx0"
> +ip link add "$veth_rx1" type veth peer name "$veth_dst"
> +ip link set "$veth_tx" netns "$ns_tx"
> +ip link set "$veth_rx0" netns "$ns_rx"
> +ip link set "$veth_rx1" netns "$ns_rx"
> +ip link set "$veth_dst" netns "$ns_dst"

[Severity: Low]
Are the veth pairs left behind in the init namespace if the script is
interrupted between these ip link add and ip link set netns calls, or if
one of the moves fails?

cleanup() only deletes the three test namespaces. Creating the veths
directly in the target namespaces, for example with ip -n "$ns_tx" link
add ... peer name ... netns "$ns_rx", would avoid that window.

[ ... ]

> +# 1. encap + HMAC
> +flush_routes
> +ip -n "$ns_tx" -6 route add "$INNER"/128 encap seg6 mode encap \
> +	segs "$SID" hmac 1 src 2001:db8:1::1 dev "$veth_tx" 2>/dev/null

[ ... ]

> +# 2. encap.red + HMAC
> +flush_routes
> +ip -n "$ns_tx" -6 route add "$INNER"/128 encap seg6 mode encap.red \
> +	segs "$SID" hmac 1 src 2001:db8:1::1 dev "$veth_tx" 2>/dev/null

[Severity: Low]
Do tests 1 and 2 ever reach the new Last Entry/Segments Left check in
ipv6_srh_rcv()? With a single SID, iproute2 builds an SRH with
first_segment = segments_left = 0.

For encap.red, seg6_do_srh_encap_red() copies the original SRH unreduced
when first_seg == 0 and an HMAC TLV is present:

    if (unlikely(!first_seg)) {
    	memcpy(isrh, osrh, hdrlen);
    	goto srcaddr;
    }

As a result, test 2 sends the same SRH as test 1.

On rx, ipv6_srh_rcv() then takes the decap branch and returns before the
new check is evaluated:

    if (hdr->segments_left == 0) {
    	if (hdr->nexthdr == NEXTHDR_IPV6 || hdr->nexthdr == NEXTHDR_IPV4) {

The boundary case for the new "> first_segment + 1" condition is a reduced
SRH with SL == Last Entry + 1. Two SIDs in encap.red give exactly that
(SL=1, first_segment=0).

Would using two SIDs here catch an off-by-one that drops valid reduced
SRHs? As it stands, this test does not cover the fix commit's statement
that kernel-generated signed SRHs in encap and encap.red mode are still
delivered.

[ ... ]

> +# 3. SRH without HMAC is dropped when seg6_require_hmac=1
> +flush_routes
> +ip -n "$ns_tx" -6 route add "$INNER"/128 encap seg6 mode encap \
> +	segs "$SID" src 2001:db8:1::1 dev "$veth_tx" 2>/dev/null
> +if ip netns exec "$ns_tx" ping -6 -I 2001:db8:1::1 -c 1 -W 2 "$INNER" >/dev/null 2>&1; then
> +	nok 3 "SRH without HMAC is dropped when seg6_require_hmac=1"
> +else
> +	ok 3 "SRH without HMAC is dropped when seg6_require_hmac=1"
> +fi

[Severity: Low]
Can test 3 pass without exercising the require_hmac drop at all? The route
add sends stderr to /dev/null, and its result is never checked.

If the route add fails, tx has no route to 2001:db8:2::2 after
flush_routes. ping then fails with network unreachable, and the test
prints ok 3 without ever reaching this check in seg6_hmac_validate_skb():

    if (require_hmac > 0 && !tlv)
    	return false;

Could the route add result be checked, or could the test confirm that the
packet actually reached rx?

> +
> +# helper: send raw SRH, listen for ICMP and forwarded packet
> +run_raw_case()
> +{

[ ... ]

> +	before=$(hdrerrors)
> +	run_icmp_listener "$veth_tx" "$icmpf" 4
> +	run_fwd_listener "$veth_dst" "$fwdf" 4 "$INNER"
> +	sleep 1
> +	ip netns exec "$ns_tx" python3 - "$veth_tx" "$sid" "$hdrlen" "$sl" \
> +		"$last" "$flags" "$body" "$TXMAC" "$RXMAC0" <<'PY'

[ ... ]

> +PY
> +	sleep 4
> +	after=$(hdrerrors)
> +	[ -f "$icmpf" ] || echo 0 > "$icmpf"
> +	[ -f "$fwdf" ] || echo 0 > "$fwdf"

[Severity: Medium]
Is there a race between the background listeners and the sender here?
run_icmp_listener() and run_fwd_listener() are started with & and their
PIDs are discarded. The only synchronization is the sleep 1 before
sending and the sleep 4 before reading the result files.

Each listener binds only after ip netns exec and Python start-up. It then
loops for 4 seconds from that point, plus up to 0.3 seconds for the recv
timeout, before it writes its result file.

On a loaded system or a debug kernel (KASAN, lockdep), several outcomes
seem possible.

A listener that binds more than about a second late misses the three
packets and reports 0. For the forward listener, that makes test 4's
fwd == 0 check pass no matter what the kernel did.

If a listener has not written its file yet, the fallback above quietly
substitutes 0, and the test reports not ok. If the read lands between
open() truncating the file and write(), cat returns an empty string.
[ "$RAW_ICMP" -gt 0 ] then fails with integer expression expected.

cleanup() never kills or waits for listeners that are still running at
exit, or after SIGINT/SIGTERM. It removes TMPDIR underneath them, and they
keep their namespaces alive after ip netns del until they exit.

Would it be more robust to record the listener PIDs, wait on them before
reading the results, and have them signal readiness after bind()?

[ ... ]

> +run_raw_case sl2 "2001:db8:aa::1" 9 2 0 8 "$BODY_SL" 1
> +if [ "$RAW_ICMP" -gt 0 ] && [ "$RAW_FWD" -eq 0 ] && [ "$RAW_ERR" -gt 0 ]; then
> +	ok 4 "SL > Last Entry + 1 is dropped with ICMPv6 Parameter Problem"
> +else
> +	nok 4 "SL check failed (icmp=$RAW_ICMP fwd=$RAW_FWD err=$RAW_ERR)"
> +fi

[Severity: Low]
This isn't a bug, and the commit message does not claim this coverage.
Still, given the "SRv6 HMAC validation test" subject and the "SRv6 HMAC
receive-path test" header, should there be a case with an HMAC TLV that is
present but invalid?

None of the five tests reach the hinfo lookup failure or the digest
mismatch return in seg6_hmac_validate_skb():

    if (crypto_memneq(hmac_output, tlv->hmac, SEG6_HMAC_FIELD_LEN))
    	return false;

Tests 1 and 2 only hit the final return true, and test 3 hits the
require_hmac > 0 && !tlv path. Test 4 sends a correctly signed SRH that is
dropped later by the Segments Left check. Test 5 takes the
require_hmac == 0 && !tlv early return.

If HMAC verification accepted any well-formed TLV, all five tests would
still pass. Could a well-formed signed SRH with a flipped MAC byte, or
with an unknown key ID, be added to cover these paths?

[ ... ]

> @@ -0,0 +1,288 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +#
> +# SRv6 HMAC receive-path test.
> +#
> +# Test 1: kernel encap + HMAC is delivered.
> +# Test 2: kernel encap.red + HMAC is delivered.
> +# Test 3: an SRH without HMAC is dropped when seg6_require_hmac=1.
> +# Test 4: a signed SRH with Segments Left > Last Entry + 1 is dropped,
> +#         Ip6InHdrErrors increases and an ICMPv6 Parameter Problem with
> +#         Code 0 and Pointer 43 (Segments Left) is returned.
> +# Test 5: an SRH with Last Entry > (Hdr Ext Len / 2) - 1 and no HMAC TLV is
> +#         dropped by the first condition of the same check (require_hmac=0),
> +#         with the same ICMPv6 Parameter Problem.
> +#
> +# Only iproute2 and the Python 3 standard library are used.
> +
> +set -u
> +
> +KSFT_SKIP=4
> +SUFFIX="$$-$RANDOM"
> +ns_tx="srv6hmac-tx-$SUFFIX"
> +ns_rx="srv6hmac-rx-$SUFFIX"
> +ns_dst="srv6hmac-dst-$SUFFIX"
> +veth_tx="a$SUFFIX"
> +veth_rx0="b$SUFFIX"
> +veth_rx1="c$SUFFIX"
> +veth_dst="d$SUFFIX"
> +SID="2001:db8:aa::1"
> +INNER="2001:db8:2::2"
> +SECRET="srv6-hmac-selftest"
> +TMPDIR=$(mktemp -d)
> +TXMAC=""
> +RXMAC0=""
> +RXMAC1=""
> +DSTMAC=""
> +
> +cleanup()
> +{
> +	ip netns del "$ns_tx" 2>/dev/null
> +	ip netns del "$ns_rx" 2>/dev/null
> +	ip netns del "$ns_dst" 2>/dev/null
> +	rm -rf "$TMPDIR"
> +}
> +trap cleanup EXIT
> +
> +skip()
> +{
> +	echo "1..0 # SKIP $*"
> +	exit $KSFT_SKIP
> +}
> +
> +command -v ip >/dev/null 2>&1 || skip "ip command not found"
> +command -v python3 >/dev/null 2>&1 || skip "python3 not found"
> +
> +ip netns del "$ns_tx" 2>/dev/null
> +ip netns del "$ns_rx" 2>/dev/null
> +ip netns del "$ns_dst" 2>/dev/null
> +ip netns add "$ns_tx" 2>/dev/null || skip "cannot create netns"
> +ip netns add "$ns_rx" 2>/dev/null || skip "cannot create netns"
> +ip netns add "$ns_dst" 2>/dev/null || skip "cannot create netns"
> +
> +if ! printf '%s\n' "$SECRET" | ip netns exec "$ns_rx" ip sr hmac set 1 sha256 >/dev/null 2>&1; then
> +	skip "SRv6 HMAC support not available"
> +fi
> +
> +ip link add "$veth_tx" type veth peer name "$veth_rx0"
> +ip link add "$veth_rx1" type veth peer name "$veth_dst"
> +ip link set "$veth_tx" netns "$ns_tx"
> +ip link set "$veth_rx0" netns "$ns_rx"
> +ip link set "$veth_rx1" netns "$ns_rx"
> +ip link set "$veth_dst" netns "$ns_dst"
> +for n in "$ns_tx" "$ns_rx" "$ns_dst"; do
> +	ip -n "$n" link set lo up
> +done
> +ip -n "$ns_tx" link set "$veth_tx" up
> +ip -n "$ns_rx" link set "$veth_rx0" up
> +ip -n "$ns_rx" link set "$veth_rx1" up
> +ip -n "$ns_dst" link set "$veth_dst" up
> +
> +TXMAC=$(ip -n "$ns_tx" link show "$veth_tx" | awk '/link\/ether/ {print $2}')
> +RXMAC0=$(ip -n "$ns_rx" link show "$veth_rx0" | awk '/link\/ether/ {print $2}')
> +RXMAC1=$(ip -n "$ns_rx" link show "$veth_rx1" | awk '/link\/ether/ {print $2}')
> +DSTMAC=$(ip -n "$ns_dst" link show "$veth_dst" | awk '/link\/ether/ {print $2}')
> +
> +ip -n "$ns_tx" addr add 2001:db8:1::1/64 nodad dev "$veth_tx"
> +ip -n "$ns_rx" addr add 2001:db8:1::2/64 nodad dev "$veth_rx0"
> +ip -n "$ns_rx" addr add "$SID"/128 nodad dev "$veth_rx0"
> +ip -n "$ns_rx" addr add 2001:db8:2::1/64 nodad dev "$veth_rx1"
> +ip -n "$ns_dst" addr add "$INNER"/64 nodad dev "$veth_dst"
> +
> +ip -n "$ns_tx" neigh add 2001:db8:1::2 lladdr "$RXMAC0" dev "$veth_tx" nud permanent
> +ip -n "$ns_tx" neigh add "$SID" lladdr "$RXMAC0" dev "$veth_tx" nud permanent
> +ip -n "$ns_rx" neigh add 2001:db8:1::1 lladdr "$TXMAC" dev "$veth_rx0" nud permanent
> +ip -n "$ns_rx" neigh add "$INNER" lladdr "$DSTMAC" dev "$veth_rx1" nud permanent
> +ip -n "$ns_dst" neigh add 2001:db8:2::1 lladdr "$RXMAC1" dev "$veth_dst" nud permanent
> +
> +ip netns exec "$ns_rx" sysctl -qw net.ipv6.conf.all.forwarding=1
> +ip netns exec "$ns_rx" sysctl -qw net.ipv6.conf.all.seg6_enabled=1
> +ip netns exec "$ns_rx" sysctl -qw net.ipv6.conf."$veth_rx0".seg6_enabled=1
> +ip netns exec "$ns_rx" sysctl -qw net.ipv6.conf."$veth_rx0".seg6_require_hmac=1
> +ip netns exec "$ns_tx" sysctl -qw net.ipv6.conf.all.seg6_enabled=1
> +ip netns exec "$ns_tx" sysctl -qw net.ipv6.conf."$veth_tx".seg6_enabled=1
> +printf '%s\n' "$SECRET" | ip netns exec "$ns_tx" ip sr hmac set 1 sha256 >/dev/null 2>&1
> +
> +ip -n "$ns_dst" -6 route add 2001:db8:1::/64 via 2001:db8:2::1 dev "$veth_dst" 2>/dev/null
> +ip -n "$ns_tx" -6 route add "$SID"/128 dev "$veth_tx"
> +
> +pass=0
> +fail=0
> +ok()  { echo "ok $1 - $2"; pass=$((pass + 1)); }
> +nok() { echo "not ok $1 - $2"; fail=$((fail + 1)); }
> +
> +flush_routes()
> +{
> +	ip -n "$ns_tx" -6 route flush dev "$veth_tx" 2>/dev/null
> +	ip -n "$ns_tx" -6 route add 2001:db8:1::/64 dev "$veth_tx" 2>/dev/null
> +	ip -n "$ns_tx" -6 route add "$SID"/128 dev "$veth_tx" 2>/dev/null
> +}
> +
> +run_icmp_listener()   # iface outfile seconds
> +{
> +	ip netns exec "$ns_tx" python3 - "$1" "$2" "$3" <<'PY' &
> +import socket, struct, sys, time
> +iface, out, dur = sys.argv[1], sys.argv[2], float(sys.argv[3])
> +s = socket.socket(socket.AF_PACKET, socket.SOCK_RAW, socket.htons(0x86dd))
> +s.bind((iface, 0))
> +s.settimeout(0.3)
> +end = time.time() + dur
> +n = 0
> +while time.time() < end:
> +    try:
> +        f = s.recv(65535)
> +    except socket.timeout:
> +        continue
> +    if len(f) < 14 + 40 + 8:
> +        continue
> +    if f[12:14] != b'\x86\xdd' or f[14+6] != 58:
> +        continue
> +    icmp = f[14+40:]
> +    if icmp[0] == 4 and icmp[1] == 0 and struct.unpack('!I', icmp[4:8])[0] == 43:
> +        n += 1
> +open(out, 'w').write(str(n))
> +PY
> +}
> +
> +run_fwd_listener()    # iface outfile seconds target
> +{
> +	ip netns exec "$ns_dst" python3 - "$1" "$2" "$3" "$4" <<'PY' &
> +import socket, struct, sys, time
> +iface, out, dur = sys.argv[1], sys.argv[2], float(sys.argv[3])
> +target = socket.inet_pton(socket.AF_INET6, sys.argv[4])
> +s = socket.socket(socket.AF_PACKET, socket.SOCK_RAW, socket.htons(0x86dd))
> +s.bind((iface, 0))
> +s.settimeout(0.3)
> +end = time.time() + dur
> +n = 0
> +while time.time() < end:
> +    try:
> +        f = s.recv(65535)
> +    except socket.timeout:
> +        continue
> +    if len(f) < 14 + 40:
> +        continue
> +    if f[12:14] != b'\x86\xdd':
> +        continue
> +    if f[14+24:14+40] == target:
> +        n += 1
> +open(out, 'w').write(str(n))
> +PY
> +}
> +
> +hdrerrors()
> +{
> +	ip netns exec "$ns_rx" cat /proc/net/snmp6 2>/dev/null |
> +		awk '$1 == "Ip6InHdrErrors" {print $2; exit}'
> +}
> +
> +# 1. encap + HMAC
> +flush_routes
> +ip -n "$ns_tx" -6 route add "$INNER"/128 encap seg6 mode encap \
> +	segs "$SID" hmac 1 src 2001:db8:1::1 dev "$veth_tx" 2>/dev/null
> +ip netns exec "$ns_tx" ping -6 -I 2001:db8:1::1 -c 1 -W 1 "$INNER" >/dev/null 2>&1
> +if ip netns exec "$ns_tx" ping -6 -I 2001:db8:1::1 -c 1 -W 2 "$INNER" >/dev/null 2>&1; then
> +	ok 1 "encap with HMAC is delivered"
> +else
> +	nok 1 "encap with HMAC is delivered"
> +fi
> +
> +# 2. encap.red + HMAC
> +flush_routes
> +ip -n "$ns_tx" -6 route add "$INNER"/128 encap seg6 mode encap.red \
> +	segs "$SID" hmac 1 src 2001:db8:1::1 dev "$veth_tx" 2>/dev/null
> +ip netns exec "$ns_tx" ping -6 -I 2001:db8:1::1 -c 1 -W 1 "$INNER" >/dev/null 2>&1
> +if ip netns exec "$ns_tx" ping -6 -I 2001:db8:1::1 -c 1 -W 2 "$INNER" >/dev/null 2>&1; then
> +	ok 2 "encap.red with HMAC is delivered"
> +else
> +	nok 2 "encap.red with HMAC is delivered"
> +fi
> +
> +# 3. SRH without HMAC is dropped when seg6_require_hmac=1
> +flush_routes
> +ip -n "$ns_tx" -6 route add "$INNER"/128 encap seg6 mode encap \
> +	segs "$SID" src 2001:db8:1::1 dev "$veth_tx" 2>/dev/null
> +if ip netns exec "$ns_tx" ping -6 -I 2001:db8:1::1 -c 1 -W 2 "$INNER" >/dev/null 2>&1; then
> +	nok 3 "SRH without HMAC is dropped when seg6_require_hmac=1"
> +else
> +	ok 3 "SRH without HMAC is dropped when seg6_require_hmac=1"
> +fi
> +
> +# helper: send raw SRH, listen for ICMP and forwarded packet
> +run_raw_case()
> +{
> +	local name=$1 sid=$2 hdrlen=$3 sl=$4 last=$5 flags=$6 body=$7 require=$8
> +	local icmpf="$TMPDIR/icmp-$name" fwdf="$TMPDIR/fwd-$name"
> +	local before after
> +	for i in all "$veth_rx0"; do
> +		ip netns exec "$ns_rx" sysctl -qw net.ipv6.conf.$i.seg6_require_hmac="$require"
> +	done
> +	before=$(hdrerrors)
> +	run_icmp_listener "$veth_tx" "$icmpf" 4
> +	run_fwd_listener "$veth_dst" "$fwdf" 4 "$INNER"
> +	sleep 1
> +	ip netns exec "$ns_tx" python3 - "$veth_tx" "$sid" "$hdrlen" "$sl" \
> +		"$last" "$flags" "$body" "$TXMAC" "$RXMAC0" <<'PY'
> +import socket, struct, sys
> +iface, sid, hdrlen, sl, last, flags, body, txmac, rxmac = sys.argv[1:10]
> +hdrlen = int(hdrlen); sl = int(sl); last = int(last); flags = int(flags)
> +def a6(s): return socket.inet_pton(socket.AF_INET6, s)
> +srh = struct.pack('!BBBBBBH', 59, hdrlen, 4, sl, last, flags, 0)
> +srh += bytes.fromhex(body)
> +outer = struct.pack('!IHBB', 6 << 28, len(srh), 43, 64) + a6('2001:db8:1::1') + a6(sid) + srh
> +f = struct.pack('!6s6sH', bytes.fromhex(rxmac.replace(':', '')),
> +                bytes.fromhex(txmac.replace(':', '')), 0x86dd) + outer
> +s = socket.socket(socket.AF_PACKET, socket.SOCK_RAW); s.bind((iface, 0))
> +for _ in range(3): s.send(f)
> +PY
> +	sleep 4
> +	after=$(hdrerrors)
> +	[ -f "$icmpf" ] || echo 0 > "$icmpf"
> +	[ -f "$fwdf" ] || echo 0 > "$fwdf"
> +	echo "RAW $name icmp=$(cat "$icmpf") fwd=$(cat "$fwdf") hdrerrors=$((after - before))"
> +	RAW_NAME=$name
> +	RAW_ICMP=$(cat "$icmpf")
> +	RAW_FWD=$(cat "$fwdf")
> +	RAW_ERR=$((after - before))
> +}
> +
> +# 4. signed SRH with SL > Last Entry + 1 (valid HMAC, require_hmac=1)
> +# body: SID(16) + target(16) + TLV(40), hdrlen=9
> +BODY_SL=$(python3 - <<'PY'
> +import hashlib, hmac, struct, socket
> +def a6(s): return socket.inet_pton(socket.AF_INET6, s)
> +sid = a6('2001:db8:aa::1'); target = a6('2001:db8:2::2')
> +text = a6('2001:db8:1::1') + bytes([0, 8]) + struct.pack('!I', 1) + sid
> +mac = hmac.new(b'srv6-hmac-selftest', text, hashlib.sha256).digest()
> +body = struct.pack('!BBBBBBH', 59, 9, 4, 2, 0, 8, 0) + sid + target
> +body += struct.pack('!BBHI', 5, 38, 0, 1) + mac
> +# strip the 8-byte SRH header: the helper adds it
> +print(body[8:].hex())
> +PY
> +)
> +run_raw_case sl2 "2001:db8:aa::1" 9 2 0 8 "$BODY_SL" 1
> +if [ "$RAW_ICMP" -gt 0 ] && [ "$RAW_FWD" -eq 0 ] && [ "$RAW_ERR" -gt 0 ]; then
> +	ok 4 "SL > Last Entry + 1 is dropped with ICMPv6 Parameter Problem"
> +else
> +	nok 4 "SL check failed (icmp=$RAW_ICMP fwd=$RAW_FWD err=$RAW_ERR)"
> +fi
> +
> +# 5. Last Entry > (Hdr Ext Len / 2) - 1, SL=2, no HMAC TLV, require_hmac=0
> +# hdrlen=6 (56 bytes): segment[0] + 32 bytes; Last Entry=3 is invalid.
> +BODY_LE=$(python3 - <<'PY'
> +import struct, socket
> +def a6(s): return socket.inet_pton(socket.AF_INET6, s)
> +sid = a6('2001:db8:aa::1')
> +body = struct.pack('!BBBBBBH', 59, 6, 4, 2, 3, 0, 0) + sid + b'\x00' * 32
> +print(body[8:].hex())
> +PY
> +)
> +run_raw_case le "2001:db8:aa::1" 6 2 3 0 "$BODY_LE" 0
> +if [ "$RAW_ICMP" -gt 0 ] && [ "$RAW_ERR" -gt 0 ]; then
> +	ok 5 "Last Entry > (Hdr Ext Len / 2) - 1 is dropped with ICMPv6 Parameter Problem"
> +else
> +	nok 5 "Last Entry check failed (icmp=$RAW_ICMP err=$RAW_ERR)"
> +fi
> +
> +echo "1..5"
> +[ "$fail" -eq 0 ]
>
>

[Severity: Low]
Is there a reason this script does not source lib.sh like the other
srv6_*.sh tests in this directory?

It open-codes KSFT_SKIP, the random namespace suffix, netns add and
del, bringing up lo, and the skip() helper. lib.sh already provides
ksft_skip, setup_ns() and cleanup_ns() for this.

cleanup_ns() also kills any process still running in a namespace via
ip netns pids, and it waits for the namespace to go away. The cleanup()
here does neither. Background python listeners started by
run_icmp_listener() and run_fwd_listener() can therefore outlive the
script and keep the namespaces alive after ip netns del.

The result reporting is hand-rolled too, and the output does not
follow Documentation/dev-tools/ktap.rst:

  - There is no KTAP version (or TAP version 13) header.
  - The 1..5 plan is printed at the very end rather than after the
    version line.
  - The RAW <name> icmp=... fwd=... hdrerrors=... line emitted by
    run_raw_case() lacks the "# " diagnostic prefix.

A strict KTAP parser would treat that last line as a malformed line
in the result stream.

Could the script source lib.sh for the namespace setup and teardown,
and use ../kselftest/ktap_helpers.sh (ktap_print_header,
ktap_set_plan, ktap_test_pass, ktap_test_fail, ktap_finished) for the
results?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221082818.221-1-trueringeni%40gmail.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639031;
	b=cM006G1PzVuPBowSiCcC9xWLxz1PmVZWTs1+T9JjJpumxDaQLjI69IdNfhFuwylL8V5Y
	 Hr5RasYd+mdXbQG4Yes7kxufw+tPSDZQGMbAILIczcf4SgadohWaCnJo438edoLI/MAHb
	 lr8rKU58yC+n3cqNDeuxGM98gl3GFywHcyFAMPXAJFjel0RM3M09udLRoLvA6hWwg6Jsm
	 bdq50KLjBnYAm72U8tl0PZfG/Qpny8gpmoiyFuN6qSPjwiPKXJu8BPz+D6pyltFrhxs0S
	 A6HZT9RFofaVd9y8DiHkuG5VOkirqvt5DZB8YyfvZMKhPAHIbaLKSU2Icy+wZkx7gDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639031;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EHr+wODhKu2D8ST1ZwGiF5dsgddouFxlGsPpiMr6wWQ=;
	b=A1aPKnp+YMaKiaD4wwI3pXTkMZm84KViLJsuuYK3YCzBkSM4h2KC/H9/qZtJXfQG4XY1
	 y9swULUKTAewPLQ1lUkokoLY0e5hsnfopShzmtfmNTJUus/BDB/5linvCkmxoM7at//nX
	 qmQFbq5QG8Gnb2Z1Tblys7RNfuFPXfH0L/QQPDbzuEer8r09O94wMxtm7l9ye3B41379I
	 M5dMCit7AsHz66o0zxQ30pjfqyfVaQ2gKVO1UD5CX0uUUK5FC+X6q4Khrp9LpJ2Zx/Yil
	 6d+8E95bVJrC1AfotVlwwk6YB7XkmQRdxnuJnPsj726HcPfQ9UTnoD0qwCvk3vWcp5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoHkfuwt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1970606A335;
	Wed, 30 Dec 2026 13:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoHkfuwt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8A441F000DA;
	Wed, 30 Dec 2026 13:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639031;
	bh=EHr+wODhKu2D8ST1ZwGiF5dsgddouFxlGsPpiMr6wWQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hoHkfuwtpENcZ9TjbbHQnTssyGeH6ToR6e7qi4941pRssg3fjVceyyR5ZMGJG5Doj
	 6a/+yFuiILItXy82F0nX52fNNzxSnbPLoP77+Cp5L46P83UZn+MW8UoTIH1NHlib+P
	 C8uxnYrYWJOlERzP45Q3Or0vaDDwrrZnmLGtqf4ByTGV95mq3MykqZ1DcasfbKRlHF
	 dU3PlgJqKpDbIcKnhtBk1VwjWhvRbUx0BV++mwPJNL2n1Qq4Nf0H3rBu2YnGHpWMUd
	 99yDBui/64yP1Ucd1C9PtnPPR1AE7KCuzHd2t/kJeqzed2g0fVldyFDX2f2jRx0Reu
	 VF7bSCJgAYGhA==
Subject: Re: [PATCH net v2 2/2] selftests: forwarding: add a fraglist GRO
 forwarding test
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 willemdebruijn.kernel@gmail.com, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, linux-kselftest@vger.kernel.org,
 steffen.klassert@secunet.com, nbd@nbd.name, kuniyu@google.com,
 linux-kernel@vger.kernel.org
Date: Wed, 30 Dec 2026 13:57:10 +0000
Message-ID: <179863903022.2435140.6593934103936258359@kernel.org>
In-Reply-To: <a8b56d563ccaec29ecaee7b3e8a2f359f82329d7.1798465950.git.julius@bairaktaris.de>
References: <a8b56d563ccaec29ecaee7b3e8a2f359f82329d7.1798465950.git.julius@bairaktaris.de>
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

Critical: 0 · High: 0 · Medium: 5 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] fraglist_ttl_check() in router_fraglist_gro.sh still reports
  OK when most or all segments of the fraglist GRO packets are lost…
- [Medium] fraglist_ttl_check() in router_fraglist_gro.sh does not check
  any of the tc qdisc or filter commands it depends on, and does not…
- [Medium] fraglist_ttl_check() in router_fraglist_gro.sh identifies
  fraglist GRO packets only by 'pkt_len gt 1500'.
- [Medium] The 'forwarded in hardware' branch in fraglist_ttl_check()
  (router_fraglist_gro.sh:143-147) overrides failures that were already…
- [Medium] The two flower rules on $h2 ingress in fraglist_ttl_check()
  (router_fraglist_gro.sh:128-132) are installed without skip_hw.
- [Low] router_fraglist_gro.sh sources tc_common.sh at line 32 but uses
  nothing from it.
- [Low] router_fraglist_gro.sh sources lib.sh before tc_common.sh, so the
  tc version check never runs.
- [Low] fraglist_ttl_check() in router_fraglist_gro.sh schedules the
  deletion of the clsact qdiscs on $rp2 and $h2 even when their creation…
- [Low] router_fraglist_gro.sh can leave the test ports with changed MAC
  addresses when a dependency is missing.

--

selftests: forwarding: add a fraglist GRO forwarding test

This commit adds router_fraglist_gro.sh, which sends UDP packets through a
router with rx-gro-list enabled on its ingress port. It checks that the
packets leave with the decremented TTL or hop limit, for IPv4 and IPv6,
unicast and multicast. tc filters on the egress port count what the stack
sends, and tc filters on H2 count what arrives.

> diff --git a/tools/testing/selftests/net/forwarding/router_fraglist_gro.sh b/tools/testing/selftests/net/forwarding/router_fraglist_gro.sh
> new file mode 100755
> index 0000000000000..01a2739075aea
> --- /dev/null
> +++ b/tools/testing/selftests/net/forwarding/router_fraglist_gro.sh
> @@ -0,0 +1,226 @@

[ ... ]

> +NUM_NETIFS=4
> +source lib.sh
> +source tc_common.sh

[Severity: Low]
This isn't a bug, but is tc_common.sh needed in router_fraglist_gro.sh?

It provides only CHECK_TC, TC_HIT_TIMEOUT, tc_check_packets(),
tc_check_at_least_x_packets() and tc_check_packets_hitting(), and the script
references none of them. The helper that it does call,
tc_rule_handle_stats_get(), comes from tools/testing/selftests/net/lib.sh.

Could the line be dropped, or moved before lib.sh so that CHECK_TC takes
effect?

[Severity: Low]
Does the tc version check ever run with this source order?

forwarding/lib.sh evaluates the condition while it is being sourced:

    if [[ "$CHECK_TC" = "yes" ]]; then
    	check_tc_version
    fi

tc_common.sh sets CHECK_TC="yes" only afterwards, when nothing evaluates the
condition again.

If tc is missing or lacks JSON support, the script would then run the tests,
read empty counters in fraglist_ttl_check() and fail with "No packet reached
H2" instead of skipping.

tc_flower.sh and tc_actions.sh source tc_common.sh first, while router.sh has
the same order as this script. Could the two lines be swapped?

> +
> +require_command "$MCD"
> +require_command "$MC_CLI"
> +require_command dc
> +require_command ethtool

[Severity: Low]
Can these require_command calls leave the test ports with changed MAC
addresses?

With STABLE_MAC_ADDRS=yes, forwarding/lib.sh replaces the addresses while it
is being sourced:

    if [[ "$STABLE_MAC_ADDRS" = "yes" ]]; then
    	mac_addr_prepare
    fi

If one of the four commands is not installed, the script exits here, but
"trap cleanup EXIT" is only set near the end of the file. pre_cleanup() then
does not run, and mac_addr_restore() is never called.

router.sh and other tests have the same order. Could the trap be installed
right after the libraries are sourced?

[ ... ]

> +fraglist_ttl_check()
> +{
> +	local proto=$1; shift
> +	local dip=$1; shift
> +	local desc=$1; shift
> +	local chained single good bad
> +
> +	RET=0
> +
> +	tc qdisc add dev "$rp2" clsact
> +	defer tc qdisc del dev "$rp2" clsact
> +	tc qdisc add dev "$h2" clsact
> +	defer tc qdisc del dev "$h2" clsact

[Severity: Low]
Can fraglist_ttl_check() delete a clsact qdisc that it did not create?

If $rp2 or $h2 already has a clsact qdisc, "tc qdisc add" fails with -EEXIST,
but the deletion is still deferred. When the defer scope ends, the existing
qdisc is removed together with any filters that were on it.

The adf_ helpers in net/lib.sh register the cleanup only on success, in the
form "cmd && defer undo". Other tests in this directory, such as
sch_tbf_core.sh, use the same unconditional pattern as here.

Would the conditional form work here too?

> +
> +	# Count what the stack sends to H2, in segments: rule 101 the packets
> +	# that GRO built, as only these are longer than the MTU, and rule 102
> +	# all others.
> +	tc filter add dev "$rp2" egress protocol "$proto" pref 1 \
> +		basic match "meta(pkt_len gt 1500)" action goto chain 1

[Severity: Medium]
Is the packet length enough for fraglist_ttl_check() to identify a fraglist
GRO packet?

Ordinary UDP GRO also builds packets longer than the MTU, and their segments
also leave with the decremented TTL. They would satisfy every check without
running the fraglist segmentation code.

One way to get there is a UDP socket with UDP_GRO enabled in the router's
namespace that matches the fixed port 5000, for example one bound to the
wildcard address. udp_gro_receive() in net/ipv4/udp_offload.c then selects
ordinary aggregation even with rx-gro-list on:

    NAPI_GRO_CB(skb)->is_flist = sk ? !udp_test_bit(GRO_ENABLED, sk) : 1;

It could also happen if the fraglist selection regressed while
rx-udp-gro-forwarding is on for $rp1, as router_create() leaves that feature
unchanged.

The commit message leaves out TCP because of the same ambiguity. Should the
test turn rx-udp-gro-forwarding off on $rp1 and check that no socket matches
the port?

> +	tc filter add dev "$rp2" egress protocol "$proto" chain 1 handle 101 \
> +		flower skip_hw dst_ip "$dip" ip_proto udp dst_port "$PORT" \
> +		action pass
> +	tc filter add dev "$rp2" egress protocol "$proto" pref 2 handle 102 \
> +		flower skip_hw dst_ip "$dip" ip_proto udp dst_port "$PORT" \
> +		action pass
> +
> +	# Packets that reach H2 with the forwarded TTL, and all others.
> +	tc filter add dev "$h2" ingress protocol "$proto" pref 1 handle 103 \
> +		flower dst_ip "$dip" ip_proto udp dst_port "$PORT" \
> +		ip_ttl $((TTL - 1)) action drop
> +	tc filter add dev "$h2" ingress protocol "$proto" pref 2 handle 104 \
> +		flower dst_ip "$dip" ip_proto udp dst_port "$PORT" action drop

[Severity: Medium]
Should the two $h2 ingress rules in fraglist_ttl_check() have skip_hw, like
the egress rules on $rp2?

Without skip_sw, fl_hw_replace_filter() ignores a driver's rejection, so each
rule is offloaded or kept in software on its own.

On ocelot/felix ports, ocelot_flower_parse_key() does not accept
FLOW_DISSECTOR_KEY_IP, which ip_ttl needs, so rule 103 stays in software. For
IPv4, rule 104 uses only keys that the driver accepts, and its drop action can
be offloaded.

The hardware would then drop every test packet before software evaluates rule
103. All of them count as bad, and the IPv4 cases fail with "packets have the
wrong TTL" on a correct kernel.

The hardware forwarding check does not catch this, because chained + single
equals good + bad when the kernel does the routing.

> +
> +	"$@"
> +	check_err $? "Could not send the packets"
> +	sleep 1
> +
> +	chained=$(tc_rule_handle_stats_get "dev $rp2 egress chain 1" 101)
> +	single=$(tc_rule_handle_stats_get "dev $rp2 egress pref 2" 102)
> +	good=$(tc_rule_handle_stats_get "dev $h2 ingress" 103)
> +	bad=$(tc_rule_handle_stats_get "dev $h2 ingress" 104)

[Severity: Medium]
What happens in fraglist_ttl_check() when one of the tc commands above fails?

None of the qdisc or filter commands are checked. tc_rule_handle_stats_get()
prints nothing when the handle does not exist, and bash arithmetic treats the
empty string as 0.

For example, if $h2 already has a clsact qdisc with a filter of another kind
at pref 2, rule 103 is installed but rule 104 is rejected. Packets with a
wrong TTL are then not counted, ((bad == 0)) is true, and the test passes.

If $rp2 already has a plain ingress qdisc, adding clsact fails and there is no
egress hook. Packets forwarded in software are then reported as "forwarded in
hardware" and skipped.

Could the setup commands be checked, and the four values be verified as
non-empty before they are used?

> +
> +	if ((chained + single < good + bad)); then
> +		log_test_skip "fraglist GRO forwarding: $desc" \
> +			"forwarded in hardware"
> +		return
> +	fi

[Severity: Medium]
Can this branch in fraglist_ttl_check() turn a real failure into a skip?

If the egress rules on $rp2 count nothing because clsact could not be added,
chained + single is 0 while rules 103 and 104 on $h2 still count. The function
then returns before the ((bad == 0)) check, even when packets arrived with a
wrong TTL.

A sender failure that check_err recorded in RET is lost on the same path, as
log_test_skip() in net/lib.sh overrides it:

    RET=$ksft_skip retmsg= log_test "$@"

Would it be possible to verify that the egress rules are installed, and to
report an already recorded failure before deciding to skip?

> +
> +	((good + bad > 0))
> +	check_err $? "No packet reached H2"
> +	((chained > 0))
> +	check_err $? "The router forwarded no fraglist GRO packet"
> +	((bad == 0))
> +	check_err $? "$bad of $((good + bad)) packets have the wrong TTL"

[Severity: Medium]
Do these checks in fraglist_ttl_check() notice when segments of the fraglist
GRO packets are lost?

The commit message says the test checks "that all of them leave with the
decremented TTL or hop limit", and the comment at the top of the file says
"Every segment must leave with the TTL or hop limit that forwarding gave the
packet". The counters are only compared to find excess arrivals, so a
shortfall at H2 is neither failed nor reported.

Rule 101 counts the segments before they exist. __dev_queue_xmit() runs the
egress hook first and segments the packet later:

__dev_queue_xmit()
    qdisc_pkt_len_segs_init()    <- pkt_segs set from gso_segs
    sch_handle_egress()          <- rule 101 counts here
    ...
    validate_xmit_skb()
        __skb_gso_segment()      <- on error, the whole chain is dropped

If only the head segment of each chain got out, or if every chain was dropped
and a single unaggregated packet arrived, all three conditions would still
hold. The test would then pass without having seen any of the later segments,
which are the ones whose TTL has to be fixed up.

Could good + bad also be compared with chained + single for missing packets,
perhaps with some tolerance for neighbour queue or veth ring drops?

> +
> +	log_test "fraglist GRO forwarding: $desc"
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1798465950.git.julius%40bairaktaris.de

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310754;
	b=SG0I+bgR+qcW+CWuRI06KzT8mF8oRxkAcDbTrGN6aoYpQ/qTo24ED4LWYHuumXKss4ez
	 16Yz26URK/g4uTj74Hnxe5o1pk13OmUL1DFeAFpOdiQ5UdGs5yTH03xQp4qE+fASAxY5T
	 T4ufUorQ7mE4pupMo/M16MeICaYWSR/MoAX2458TeJZn4/bLzeVf+8IxDy//Bf8taC4v4
	 F3eMGMVZ5EO8hC2Bg6T1pVOt4guJMf6sw5NQSVrY8PCxjjmxsk6Kapz7h+OM8rnta5f4K
	 oJvT5BEGrKaANYJttUskjPvd3Iz//D1v4p1F34K3cj9fXXxJK+/sPDmHoVqyehKmqcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310754;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sHAegs4PpdW+RqkLC2JXjuoCVcDq+NVsEGB2On7A888=;
	b=MqDrPjgKuoMub17K8IbwyjkX463IA7iTID9dYgDqxPTizWP26sJ+ChzWBBUdLyIrrUM2
	 ANwcjHRQmaRVhe/Cn2J5lxmzrMU1sWZrtVE1QAC67vyQsKXbyFE9JpyB1XSN5kkiMZ9vH
	 fF2cFMkhkr+58uD0jweOqt2cLqVqxfoPODeNw13tm8MISSSiaCuEJGVdOlBHvURzmV84u
	 V3ci5YqyA3nhmk84GupOAT8e8ffwNJszeBuHSrKvC3N2+nufDQ5g4VhrVvzkSIzujdQOl
	 yKqazA7rjUQsW1AM4N7xQ8/UyXyrmAiuRVDw7pMq57YUjO0LajGxys5ua559Nc/4OLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeRI4eLY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6DA606A32C;
	Tue, 15 Dec 2026 04:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeRI4eLY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E5CC1F00936;
	Tue, 15 Dec 2026 04:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310754;
	bh=sHAegs4PpdW+RqkLC2JXjuoCVcDq+NVsEGB2On7A888=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QeRI4eLYS8hnGC0iGL3zfR+ZryzrghS0CxgNVXkz65LkECSFMoJf3YVHEe1AKZ86G
	 WJgMzqk5Nc/FdRyh+V23kjiuEE5cVlZjAVJ9dcN1f5QxTR1OVOF2gUB1O+ItgFmlI8
	 EOK3dUZrWetXHs8VUoR7gY6LbjyUVeWFWk2W1c6KxSv4xEZMSoZc4ukDjC2wBbNBIv
	 VHapWYQRfk0Ic55RdA1QxTYFm3/1fFsS/JdDKnGVq5sqkCc0268thJvz9JEf/tJ/1O
	 3KOoqUJoApWht6hAExEqogEztcbQ9spshg1rPN1RB11AZ4dnN5XSLadz2enHSZTNIk
	 UGO4lbbyB8Lxw==
Subject: Re: [PATCH net-next v8 2/2] selftests: net: Add
 arp_no_learn_l2_multicast test
From: netdev-bot+sashiko@kernel.org
To: starchang@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 dsahern@kernel.org, idosch@nvidia.com, andrew+netdev@lunn.ch, ja@ssi.bg,
 corbet@lwn.net, rdunlap@infradead.org, skhan@linuxfoundation.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 04:59:12 +0000
Message-ID: <179731075299.3136.13359599516180896717@kernel.org>
In-Reply-To: <20261211021618.3608436-3-starchang@google.com>
References: <20261211021618.3608436-3-starchang@google.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The result of arp_no_learn_l2_multicast.sh depends on the
  host's sysctl settings.
- [Low] The documentation of SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST does
  not match arp_process().

--

selftests: net: Add arp_no_learn_l2_multicast test

This adds a selftest for net.ipv4.conf.<dev>.arp_no_learn_l2_multicast.
With the knob set, it checks that broadcast gratuitous ARP and broadcast
requests leave an existing neighbour entry unchanged, and that unicast
replies are still learned. With the knob cleared, it checks that
broadcast ARP updates the entry again.

> diff --git a/tools/testing/selftests/net/arp_no_learn_l2_multicast.sh b/tools/testing/selftests/net/arp_no_learn_l2_multicast.sh
> new file mode 100755
> index 0000000000000..9ec0fd9b35082
> --- /dev/null
> +++ b/tools/testing/selftests/net/arp_no_learn_l2_multicast.sh
> @@ -0,0 +1,145 @@

[ ... ]

> +setup()
> +{
> +	setup_ns VICTIM_NS ATTACKER_NS || exit "$ksft_skip"
> +

[ ... ]

> +}
> +
> +set_knob()
> +{
> +	ip netns exec "${VICTIM_NS}" \
> +		sysctl -qw net.ipv4.conf.veth0.arp_no_learn_l2_multicast="$1"
> +}

[Severity: Medium]
Can the result of this test depend on the host's sysctl settings?

set_knob() only writes the per-device entry. The kernel reads the knob
through IN_DEV_ORCONF(), so the effective value is (all || dev):

include/linux/inetdevice.h:
#define IN_DEV_ARP_NO_LEARN_L2_MULTICAST(in_dev) \
	IN_DEV_ORCONF((in_dev), ARP_NO_LEARN_L2_MULTICAST)

The default is net.core.devconf_inherit_init_net=0. With that default,
devinet_init_net() copies conf/all from init_net into the new namespace:

net/ipv4/devinet.c:devinet_init_net() {
    ...
		case 0:
		case 1:
			/* copy from init_net */
			memcpy(all, init_net.ipv4.devconf_all,
			       sizeof(ipv4_devconf));
    ...
}

Suppose the host has net.ipv4.conf.all.arp_no_learn_l2_multicast=1.
VICTIM_NS then inherits all=1, and "set_knob 0" in test_disabled() cannot
turn the knob off. The "knob disabled: broadcast ARP updates entry" check
would then report FAIL on a correct kernel.

In that same setup, test_bcast_garp_ignored(),
test_bcast_request_answered() and test_unicast_reply_learned() pass
whatever the per-device value is. They would not be testing the
per-device knob.

Inheriting net.ipv4.conf.all.drop_gratuitous_arp=1 would break
test_disabled() the same way. arping -A -U sends sip == tip, so
arp_process() drops the packet at the DROP_GRATUITOUS_ARP check before it
reaches the new logic.

Could setup() write 0 to net.ipv4.conf.all.arp_no_learn_l2_multicast and
net.ipv4.conf.all.drop_gratuitous_arp inside VICTIM_NS?

[ ... ]

> +test_bcast_request_answered()
> +{
> +	local desc="broadcast request for local address is answered"
> +
> +	set_knob 1
> +	seed_gw
> +	if ip netns exec "${ATTACKER_NS}" \
> +		arping -c1 -w2 -I veth1 "${VICTIM_ADDR}" >/dev/null 2>&1; then
> +		echo "TEST: ${desc} [ OK ]"
> +	else
> +		echo "TEST: ${desc} [FAIL]"
> +		ret=1
> +	fi
> +	check_lladdr "broadcast request does not update entry" "${GW_MAC}"
> +}

[Severity: Low]
This isn't a bug in the test itself. However, the case it exercises does
not match how SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST is documented.

The kernel-doc in include/net/dropreason-core.h says:

    destination address of L2 is multicast, but L3 is unicast, or an ARP
    packet in such a frame tried to change a neighbour entry (see
    arp_no_learn_l2_multicast).

The "arp: Add arp_no_learn_l2_multicast sysctl" commit message says:

    Packets that would have changed the link-layer address of an existing
    entry are dropped with SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST.

This request has sip=192.0.2.1 and sha=ATTACKER_MAC, sent against a
seeded GW_MAC entry. Without the knob it would have changed the entry.

In arp_process(), the request-for-local path skips neigh_event_ns(). It
then consumes the packet without comparing sha to the existing entry:

net/ipv4/arp.c:arp_process() {
    ...
			if (!dont_send) {
				n = NULL;
				/* Still answer, but do not learn the sender */
				if (!l2_bmc_no_learn) {
					n = neigh_event_ns(tbl, sha, &sip, dev);
					if (!n)
						goto out_consume_skb;
				}
				arp_send_dst(ARPOP_REPLY, ETH_P_ARP,
    ...
			}
			goto out_consume_skb;
    ...
}

The proxied-request branch also ends in out_consume_skb, or in
pneigh_enqueue() and out_free_dst. Only the trailing
"if (l2_bmc_no_learn)" block, which handles replies and non-local
requests, compares the address and reaches out_drop_l2_bmc.

As a result, drop monitors would not see poisoning attempts made through
broadcast requests for local or proxied addresses.

Could the kernel-doc and that commit message say that only unanswered ARP
packets are reported with this drop reason?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211021618.3608436-1-starchang%40google.com

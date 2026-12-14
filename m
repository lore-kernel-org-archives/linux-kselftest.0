Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291301;
	b=d7vUoEMumtrGYrIVfPNZEb/x+x5aka94Q7fHOMRZRnalvjOSu2LrQiKIyzN4zJwWX/7Z
	 KoA089LS9f6FeiHbJBzrYyZyOoRjnIo0kAG1XhksnoRSqlE1imRdJLgCyhvdj1vD61ocQ
	 1+8M92Lx3CCuZYlO3m5gasxorZv+zJ2QP2wAt+QKRqBmk8VLAtwSOsafahsCF4IDbk/7x
	 8mAo/RBG4k5a2k3dtsfNaQ3OUMNXsNxuSUv9AR+lbnHt3GQ/7YDd3ndAWrqE/hgPJiUJx
	 mqqcjK2qj4F+RXxuLkaMC/bfjOYbUajOPcnpQzei3FJKh5RPazNxHEujvzok5XdZFCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kxk6ECmGux2YlF+hekII6IabcjiBYQRPf2fQ9wiVDmk=;
	b=X3zNPp4uRprYs417v1K+Z8eRNcabNBm0Q/20XKXXhbsiIh2TZKxaRB/YRF4kQT+BNLvS
	 2rxxEHsD+Hwnv72U/6MWPMr8wr+tny9zGv8J0r5I3uQT9TkrCDahOrqlZA2K9hhh/nBGH
	 KY35TDx6vTk1RBqhb5A4lATqopUdDCa2eWJNXoTqnVRyoWSWDC5ydrwaICKxarYoAuv/l
	 k6WBsnsgJxaFzHT3fbOfpAxRBwpvpgTb+5I0DCT3twSmmngF+PgnS/lkNwYhEDWa3Frjj
	 oFv/ixIriqQVR3HwW+gcezgGknkBjIMHOsIYiH/2y/uTcAFTuS0uO+HPWBqlVuva+vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=EMbUAcSe;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54116606A321
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54116606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=EMbUAcSe
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso202801eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291299; x=1797896099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kxk6ECmGux2YlF+hekII6IabcjiBYQRPf2fQ9wiVDmk=;
        b=EMbUAcSeGLc5zF9iuglTM8ALQtHkeJ060jHS5NNZH9VYKFL5nKedYFQaKs9latJWlB
         GZioShG28v/s4uN7qRaOmz1Rrwz7Rc4g7LR6QO/7HICkc9gYKzdJmWTVJ5/h8mpkaoEN
         iiIE5w1qNLt8EttjzgY7kHY8T5IAfwY7iGkHcCJR83FJ54hBLbWdSGLozOlKceSph8Oo
         vocCEueR5XVyN1omKdQP5THQ9lU6OPLe44iBQpP7vxb2gDFMRMIipiB3BBYY+dy9GkbZ
         ub3mJiv+RerUYg38EMCIaXOPX9OWTjmLOjyU1cEs3Z1ZbmcPWTUSBI7wnwb/VtZ4X2c+
         kmWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291299; x=1797896099;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kxk6ECmGux2YlF+hekII6IabcjiBYQRPf2fQ9wiVDmk=;
        b=gPLd5hqJlGWS3IQl7xNhC94v1d4eV9L3qkNfQmgzTIfNyEfVaGSLSZ1zESssIJ5KQd
         GvWxFw8GlVSEE09RUHUwu8udWPFOTkceMIOK4gV1dbLvTPUGfSTZXQivUFazzd7Nwvxo
         3B72iNIhXWERtip0W22Ee+w+RvLOJ/nNTtXeS03v8MmiWwZeKsLOar3/BJ4nIMPAUZ1+
         ZibE0j3ohSJcZ6dYTjknwKXZiB3nct7yMp6q+1RA+xdxRyMIp3+7Xo1R0Fihfv/cMWH/
         3OA8aWwKVV+X5AoddDZYHFUY56TqcyOz72jpj2NbZRICb2qy4WC2c6oZvy0SMTA1IkCj
         lOQw==
X-Forwarded-Encrypted: i=1; AL+hErFnzfuXM8I+MhK+/5y9CWHQdMD0onx6NmUoy+HTV6q8k4lDV0cUlLawAA6IdCRP+5y8ALARZSJFWAX7KQe2Nac=@vger.kernel.org
X-Gm-Message-State: AB4q+uECFvHCtPusSo34bZXN+w8kfjBXyM/n/4I0z0ufm11/wnnHiDXU
	A92enTwk2YJuPCDZ77RQPEOU+xJssc5/et/LV27LeVoupuytyXP5qVQ6yHhI6ssvWI4=
X-Gm-Gg: AZFdTZf6EYYcdQRtmLDP7Vq6vu3HEButnMZyNq47E1mwStfAqjgDxz9ziJg308A7hMR
	d4et2EnB85cD3KlxXfdUjD4PAVmWPt8CXsr+h0W3n0TzQzSyZE5Q7aLAKaxYUHzYoDWw6hQiqQv
	PRxSY/vkjEcYhHcXhc5t8UB+I6weTecxLEIkEu0HlwISYmWAujlE5mq7fG/H9mNg6FSWhHWKjtd
	dfc6d85GBOwoIK8r/7W81DWRWu3Vwu3O/2LRdMBnfdzsG3aogCgYqY56iBiBSEqcoyDBnEq4nsh
	hD0n96e3xqABhPRSbn//UBzSow2jPxeCE0G91m7av/65tppJzfy3aKTM4JuZZlwKDzViKJ+HbiC
	TKzWoAnf0JO/5/IJSuHwsYT4q3Fw16k4ilSZ5F0Uef4hyVaEPwPBqC0Kwfc7qvBT590fAZ4YI98
	mn5HgR6hjny4ri6VyUxp/JOt7wVRj9qi4QiP4q+LkB+QM+Sg4mcKk4e5kv8IeMtKbGvc3a8Sk1b
	QujG9LUSjLPwzEVH50iHV4wRTnb8YLfw7t3zLtW2IwenPjWu0HvdjBznuRgU6edhOMOPkLk7v4b
	fXgYSQjYTPbZdoqCpH7kX9xKCHrG3R+x2wYFBfEsfIXDdwQmr8a7LzznJnUhA+i3+QJL5fZIcOl
	nSW0iiLzcrAJqSJVl3ZnB+VON+w4=
X-Received: by 2002:a05:7300:2144:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-38a40bc18d9mr386144eec.32.1797291298552;
        Mon, 14 Dec 2026 15:34:58 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:34:57 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v7 00/12] amt: add an IPv6 outer transport
Date: Mon, 14 Dec 2026 23:34:42 +0000
Message-ID: <20261214233455.666983-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The amt driver runs AMT (RFC 7450) only over IPv4: the relay and the
gateway bind one AF_INET UDP socket and every message is routed and
sent with the IPv4 helpers. RFC 7450 defines the protocol over either
IP version, with an IPv6 form of the Relay Advertisement, so a gateway
on an IPv6-only access network cannot reach an amt relay today.

This series adds an IPv6 outer transport to both modes. The outer family
is fixed when the link is created: an IPv6 local address
(IFLA_AMT_LOCAL_IP6) selects IPv6, and the inner multicast family stays
independent, so an IPv6 tunnel carries IGMP/IPv4 and MLD/IPv6 alike.

Use case, which Jakub asked about on v1: Blockcast runs amt relays and
gateways to deliver multicast video over networks that do not carry
multicast natively, and some of those access networks are IPv6-only.
The gateway side has to reach a relay from such a network, and the
relay has to answer it, so both ends need the IPv6 form.

Patches 1-5 convert the relay: the AF_INET6 socket, the IPv6 Relay
Advertisement, tunnel state keyed on a union amt_addr, and the
Membership Query, Membership Update and Multicast Data paths, which
share one amt_udp_xmit() instead of IPv6 twins of each sender. Multicast
Data over IPv6 is checked against the tunnel MTU and never given a
Fragment header: an IPv6 payload above it is dropped and the source of
an SSM group is sent a Packet Too Big, and an IPv4 payload with DF clear
is fragmented first. Patch 6 sizes headroom and MTU for the 40-byte
outer header. Patches 7-8 convert the gateway; the learned IPv6 relay
address is published under a seqlock because, unlike the IPv4 one, it
cannot be stored in one access. Patch 9 adds the netlink attributes,
last, so that no intermediate commit can create a half-working IPv6
device. Patch 10 adds the AMT headers and selftests to MAINTAINERS, and
patches 11-12 add selftests. amt_v6.sh needs the same tools as amt.sh
(smcroute, socat, nc, jq, tc), and tcpdump for the Discovery checks,
which skip without it.

The series is based on net-next c8324f589658, which carries the
six-patch "amt: relay tunnel lifetime, validation and request-path
hardening" series (net v7, merged in 24630ff92eff). It depends on that
series: the tunnel creation, MAC and per-source cap that patch 3 re-keys
are the ones it introduced.

The IPv6 Relay Advertisement is sent from the address the Discovery was
sent to, as RFC 7450 s5.1.2 requires, so a gateway can discover the
relay through an anycast or secondary address. A Discovery sent to a
multicast group, or from ::, is not answered, since neither can be used
as an address. A relay also drops a packet from the wire whose outer
source is one of its own addresses, unicast or anycast, as IPv4 input
does with a martian: it would answer it to itself over lo. 8/12 exports
ipv6_chk_acast_addr() from net/ipv6/anycast.c for the anycast half, a
one-line change outside amt. The IPv4 Advertisement has always been sent
from local_ip, which breaks the same case for an IPv4 gateway. This
series leaves that alone: it changes the behaviour of existing IPv4
relays and is not needed by the IPv6 code. The IPv4 control senders also
look the route up with a zero TOS while the packet carries AMT_TOS,
which is the mismatch that patch 2 avoids for IPv6; that is a possible
separate fix for net.

The IPv6 socket is bound to the underlying link. That makes the IPv6
route lookups strict about the output interface, as the IPv4 ones
already are, and keeps link-local peers on other links out of the
tunnel table. An IPv6 gateway accepts a zero UDP checksum on Multicast
Data only, as RFC 7450 s5.2.3.3 requires; a relay requires the
checksum on everything.

The IPv6 tunnel MTU follows the route's path MTU, as on every IPv6 UDP
tunnel in the tree. RFC 7450 s5.3.3.6.1 and s6.1 want a relay to offer a
switch that turns dynamic tunnel MTU adjustment off. The IPv6 stack
gives a tunnel no way to do that: it records every Packet Too Big in a
route exception before it looks up the socket, and "mtu lock" does not
apply to IPv6. So this series does not offer the switch. Patch 5
explains this in detail, and sends the Packet Too Big only for an SSM
group, as RFC 7450 s5.3.3.6.2.2 asks. An IPv4 payload above the tunnel
MTU is fragmented to it if its DF bit is clear, as RFC 7450 s5.3.3.6.2.1
asks; with DF set it is dropped.

Received headers are handled as commit 3656a79f94c4 ("amt: re-read skb
header pointers after every pull") requires. amt_rcv(),
amt_request_handler() and amt_update_handler() copy the outer source
address by value before any pull, or after the last one. The discovery
and advertisement handlers take header pointers only after their last
pskb_may_pull(), and the send paths never pull the received skb.

The iproute2 support is a separate iproute2-next patch, now at v2:
https://lore.kernel.org/netdev/20261126004258.2133805-iproute2-omar@blockcast.net/
The selftests skip when iproute2 or the kernel lacks the attributes.

IFLA_AMT_LOCAL_IP6, IFLA_AMT_DISCOVERY_IP6 and IFLA_AMT_REMOTE_IP6 are
the next three values after IFLA_AMT_MAX_TUNNELS in this series. The
net-next amt limits series appends IFLA_AMT_MAX_GROUPS and
IFLA_AMT_MAX_SOURCES at the same position, so whichever of the two
lands second renumbers its attributes after the other's.

Changes in v7 (Willem de Bruijn's review of v6, and Sashiko's):
 - 11/12, 12/12: shellcheck clean at default severity, also with -x:
   source directive, ksft_* read once under one scoped disable, a
   check_test() helper for the tests that tripped SC2319, no unused loop
   variable or RET
 - 5/12: fragment an IPv4 payload with DF clear above the tunnel MTU to
   it before encapsulating (s5.3.3.6.2.1), on each tunnel's own copy; DF
   set, IP options and GSO are still dropped. The drop reason sentence
   is IPv4 only
 - 2/12: comment why control messages pass no netdev (7/12's report: a
   post-routing drop is not counted in tx_errors); no code change
 - 3/12: say that unrelated gateways in one /64 share the cap
 - 4/12: comment that amt_udp_xmit()'s dscp is for IPv4 only; @dst is
   documented in 5/12, which adds it
 - 8/12: say that amt_route6() refuses ::
 - 11/12: IPv4 datagram above the tunnel MTU, DF clear (arrives whole)
   and DF set (dropped); test_forward stops sending once its listener
   has gone; test_tmtu's comment says above the tunnel MTU
 - Rebased on net-next c8324f589658; v6 applied unchanged

Changes in v6 (netdev's Sashiko review of v5):
 - 8/12: drop a packet from one of the relay's own unicast or anycast
   addresses with one helper, amt_saddr_is_local(), scoped to the stream
   device's L3 domain; export ipv6_chk_acast_addr()
 - 5/12: send the Packet Too Big only for an SSM group (RFC 7450
   s5.3.3.6.2.2)
 - 1/12, 2/12: cite RFC 7450 s5.1.2.5 and s5.3.3.2, not s5.2
 - 5/12, 8/12: say that amt_v6() is still false; list every writer of
   the learned relay address
 - 3/12: say that a /64 is not a bound per subscriber
 - 11/12: Packet Too Big cases for an SSM and an ASM group, an anycast
   own-source case, capture failures say why, SPOOF without DAD, amtg
   starts once its bridge port forwards, paced sends, amtg4 deleted,
   br_gw's MAC set
 - 12/12: do not skip on "Operation not supported"
 - Messages and comments shortened
 - Not changed: the /64 unit of the per-source cap (3/12)

Changes in v5 (netdev's Sashiko review of v4):
 - 2/12 (Medium): a relay's amt_rcv() drops a packet whose outer source
   is an address that ipv6_chk_addr() finds on a device of the
   namespace, before it parses the message. IPv4 input refuses such a
   source as a martian when it comes in from the wire; IPv6 input
   delivers it, and a forged Discovery or Request would have made the
   relay answer itself over lo. A packet that arrives over lo comes
   from the host itself and is not dropped, as for IPv4, so a gateway
   on the relay's host still reaches it. The check is in 8/12, which
   holds the receive path, and covers the Request and the Update too.
   11/12 sends such a Discovery in from the wire, from a namespace that
   holds the address on its lo only, and checks that it is dropped and
   that nothing answers on lo; the same Discovery over lo is answered.
 - 5/12 (Medium): not changed in design. The message and the comment
   say that the transport header is put back to the offset it had on
   entry, which for a forwarded packet is past a Hop-by-Hop header
   only; ip6_forward() and ip6_finish_output_gso(), where ip6mr
   forwarding ends, validate a GSO skb from the same offset, so
   another extension header is not counted there either.
 - 11/12 (Medium, Low, Low): disc_answer() fails the check, with status
   2, when tcpdump is still not listening after five seconds, instead of
   sending anyway; the comment that amtr is NOARP is removed, as
   ether_setup() clears the flag; no change for the ERR trap in
   slowwait, which does not fire for the polled command on bash 5.2.
 - 12/12 (Low): the header no longer lists a 16-byte attribute as
   reachable only from a raw netlink client.

Changes in v4 (netdev's Sashiko review of v3):
 - 5/12 (Medium): the message says what a forged Packet Too Big does: it
   lowers the tunnel MTU to 1230, so every multicast payload above that,
   IPv4 or IPv6, is dropped toward that gateway and its source is told
   nothing, until the route exception expires. The design is unchanged,
   as that is what path MTU discovery does to any IPv6 UDP tunnel that
   must not fragment. Two drops that were not counted are counted in
   tx_dropped, and two header comments say when no Packet Too Big is
   sent.
 - 12/12 (Medium): the probe skips only on the readback an iproute2
   that truncates the literal gives, 32.1.13.184; any other readback
   without a colon is a FAIL. The nodad comment and the header's list of
   what is not covered are corrected.
 - 11/12: a listener that must get nothing has to be alive at the end,
   the Discovery capture waits until tcpdump is listening, and the
   comments on DAD and on the IGMP egress counter are corrected.
 - 3/12, 4/12: the messages describe the old read of the source
   address, the Request handler and the first patch of the series
   correctly, and the comments that still said per address say source.
 - 8/12: the comment and the message no longer say IPv4 input never
   delivers a 0.0.0.0 source, and amt_route6() refuses ::, which a
   transmit can read just after a gateway forgot its relay.
 - 5/12, 8/12: the messages cite RFC 7450 s5.3.3.6.2.2 with its SSM
   condition and s5.1.6 as it reads, and describe the old read of the
   outer source on an IPv6 header correctly.

Changes in v3 (netdev's Sashiko review of v2):
 - The base is net-next ccb81d5e317b. Only MAINTAINERS and the net
   selftests Makefile changed under the series, so 10/12 to 12/12 are
   rebased and nothing else is.
 - 3/12 (Medium): the per-source tunnel cap counts the tunnels of one
   IPv6 /64, not of one address, as one host usually owns a whole /64
   and could otherwise open the cap's worth of tunnels from each of its
   addresses and keep the table full. A tunnel is still found by its
   full endpoint, so gateways in one /64 each keep their own tunnel and
   share the cap. The message no longer says that amt_request_handler()
   snapshots the source before a pull (Low).
 - 5/12 (Medium, Low): amt_dev_xmit() puts the transport header of a
   data packet back after ipv6_mc_check_mld(), which leaves it just past
   the fixed IPv6 header, so the per-segment length of an inner IPv6 GSO
   skb counts any extension headers. amt_tmtu() returns zero, not a
   wrapped value, for a route MTU below the outer headers.
 - 2/12 (Low): the message says that a drop after the hand-off to IPv6
   output is not counted in tx_errors, as the sender passes no netdev.
 - 4/12 (Low): the comment of amt_send_membership_query() says that the
   endpoint is passed by pointer.
 - 6/12 (Low): the message names the right drop site, the tunnel MTU
   check, and no longer claims that ip6_fragment() drops the packet.
 - 8/12 (Low): the exact-length check of an Advertisement applies to an
   IPv6 gateway only, so an IPv4 gateway behaves as it always did. The
   message says so.
 - 11/12 (Medium, Medium, Low): the probe skips on "binary attribute size
   out of range", which is what this kernel says to an iproute2 that
   packs an IPv6 literal into the IPv4 attribute, and on an iproute2 or
   kernel without amt, instead of failing; the egress check of amt.sh is
   ported, and a third gateway in the first gateways' /64 is checked to
   get no tunnel while one in another /64 does. The message no longer
   says "plus jq" and names the checks that are not carried over.
 - 12/12 (Medium, Medium, Low): the same probe fixes; a readback that
   is not an IPv6 address is a skip, as four truncated bytes cannot be
   told from an IPv4 address.
 - Not changed: the IPv4 Advertisement is still sent from local_ip, and
   the IPv6 tunnel MTU still follows the route's path MTU.

Changes in v2 (netdev's Sashiko review of v1, and net v7):
 - The base is net-next 24630ff92eff. The three net prerequisites of v1
   are now in net, as v7 of the hardening series. v1's "amt: send the
   relay General Query directly" is not needed any more, and the GSO fix
   was done differently: the device still offers software GSO, so the
   tunnel MTU check in 5/12 is made per segment with
   skb_gso_validate_network_len() instead of assuming a single packet.
 - v1 3/13 and 5/13 are one patch now (3/12). v7 made the Request
   handler stateless and moved tunnel creation to the authenticated
   Membership Update, so the endpoint key is carried through
   amt_tunnel_lookup(), amt_tunnel_get_or_create(), amt_update_tunnel()
   and the new amt_relay_mac(), which both handlers use for the MAC.
   The ICMPv6 Destination Unreachable for a full tunnel table is gone,
   as v7 drops such a Request silently.
 - 2/12: route on AMT_TOS through the flow label (Medium on 4/13, Low on
   2/13); count route and allocation failures with DEV_STATS_INC();
   drop a Discovery from ::. A failure of ip6_local_out() is still not
   counted, as udp_tunnel6_xmit_skb() returns void and passing a device
   would add control messages to the tunnel's byte counters.
 - 4/12: the Membership Query and the relay's General Query take the
   gateway endpoint as a union amt_addr, for v7's stateless Request.
 - 5/12: at most one Packet Too Big per multicast packet (High on 6/13),
   not one per tunnel; the inner family comes from the parsed version,
   not skb->protocol (Low); a tunnel MTU below IPV6_MIN_MTU, which a
   source would ignore, only drops the payload.
 - 7/12 (8/13): the message says that none of the new sender code can run
   yet and that the amt_send_membership_update() conversion changes no
   IPv4 behaviour (Low).
 - 8/12 (9/13): an Advertisement is accepted only if its UDP length is
   that of the device's family (Low); the deferred Query check in
   amt_membership_query_handler() uses amt_from_relay(); the IPv4 half
   of the 0.0.0.0 fix is net v7 3/6 (Medium).
 - 9/12 (10/13): the policy of the existing IPv4 attributes is net v7
   4/6, so the hunk that refused a 16-byte value is dropped (Low).
 - 11/12 (12/13): disc_answer() reports a harness failure separately, so
   the ff02::1 check cannot pass because the capture never ran (Medium);
   the script skips without CONFIG_IPV6 before creating any link (Low).
   CONFIG_IP_MROUTE is already in the net selftests config.
 - Fixed by net v7 and inherited: the Update handler use-after-free
   (High, 5/13), the duplicate-tunnel race and the zero-key MAC (Medium,
   3/13).

Assisted-by: LLM

Omar Ramadan (12):
  amt: create an AF_INET6 encapsulation socket for an IPv6 outer address
  amt: send the Relay Advertisement over IPv6
  amt: key relay tunnels on a union amt_addr endpoint
  amt: send the Membership Query over IPv6
  amt: forward multicast data over IPv6
  amt: size the encapsulation headroom by the outer IP version
  amt: send the AMT gateway control plane over IPv6
  amt: receive the AMT gateway control plane over IPv6
  amt: add netlink attributes for an IPv6 outer transport
  MAINTAINERS: amt: cover the amt headers and selftests
  selftests: net: add amt_v6.sh for an IPv6 outer transport
  selftests: net: add amt_gw_v6.sh for the IPv6 netlink attributes

 MAINTAINERS                              |   3 +
 drivers/net/amt.c                        | 998 ++++++++++++++++++-----
 include/net/amt.h                        |  52 +-
 include/uapi/linux/amt.h                 |  13 +
 net/ipv6/anycast.c                       |   1 +
 tools/testing/selftests/net/Makefile     |   2 +
 tools/testing/selftests/net/amt_gw_v6.sh | 219 +++++
 tools/testing/selftests/net/amt_v6.sh    | 806 ++++++++++++++++++
 8 files changed, 1870 insertions(+), 224 deletions(-)
 create mode 100755 tools/testing/selftests/net/amt_gw_v6.sh
 create mode 100755 tools/testing/selftests/net/amt_v6.sh


base-commit: c8324f589658aa5e06cb8aae62324e6616d5de1d

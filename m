Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185925;
	b=X4ddquc9MyShkdO5wCmAyeBVQ6+LEbI27SmM8FmKczQv+xONK4z294Cw3wqHUFCVsUJM
	 93p4wX0GFydPMEB5FbqHsA71V+Gw7AoFvxRNAbSqFzkc1UuZ8xII+MD2sAk4DiM8tZClT
	 tGPMTu3lvI0T78gbjf4bl8RrVDpeJUXx2gWIB7mk7GiW/FtSL4Ua7dzBGFQ5JNXAGR9Px
	 IVxUTVNd2hxEWlv3e/+k9qmcqVV1RIP9aeMyoUfWHzf7TsY7xv9WfOoEBajf5TB4c8g+G
	 no44d3l41OTlxo7EK5nL000shzm4ZmzGhrl+2a375ZC8qGHBuYV+oql3sCFAgEbUytw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XPMLE6U5xyyw/mAd3/+QsvqYPBaF/27ydE5kr23KqfY=;
	b=4TyaFgGvqfr7ZP2Ee6V7CA0JYfqvZ52StUCiSj6Inho8K8wb/oTjvVhmoa9cBRpVRltu
	 X1GViG3Xx8bWN0CIsgfuALDTfcEkgonrGkznpoljghcBbKBj+bZDigcen8lHjFRMqAf/E
	 SJyF7cXtqajejGdll4+7EtsCRybj2SZQneo/PAqa1sZQN0f+vVBjDsLLhOZFyMXx0XscP
	 Z9Ysdr9giQBxAc5W81LOFyNmIryGH3Xpr6KPZ29Wedo7gg7voxu4IWQ5SyXuOYjw7Hb5K
	 osBneijezMtbzus4OZ3GNuyYNcOjy65DAIjQe7FUzEhxGg0JwpEpy3iuaIHh6lc1uZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=u8ErxOE3;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9F3606A322
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 04:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9F3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=u8ErxOE3
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b546061d58so4633149c88.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 20:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796185923; x=1796790723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XPMLE6U5xyyw/mAd3/+QsvqYPBaF/27ydE5kr23KqfY=;
        b=u8ErxOE3nGpr60BYOGmhuvlmlOTpAz1nH4aJK8cLrcHeSHyZVdiBmE+L7ofoGL+kNC
         T7s85dp9aMnUWcpYEpPvZkTfk1FYoxhzNF/4Lb5Cf2bCiMXf7r6qAgeTv70UBcRkfY1d
         a2Iw1cUDlAxRS6EmhUtsUTUJgm+xkESQWR6Fy8lsvsi5X1CsA048rn5m0/7d6sl2EoP0
         CqeATLXNz+4PORgyd1ITJO0GnIiC83PHFt6ojYsPJ0/Q6wfM/DBJsAU2TM29/5G7O3HT
         DKGbaaUGjoJI9nCCfiBySdeNi86mj0YgB66+gqT51BZd/rt4A9PQ7ljtMHiFedDGPpba
         3Cbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185923; x=1796790723;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XPMLE6U5xyyw/mAd3/+QsvqYPBaF/27ydE5kr23KqfY=;
        b=2e9HK6YzZ88Srf55sIY5NAg/7U1Q78YS6fADhXJj9EbQM6Uu2Pn8KDauot4/7QJmL1
         NbdszboOOVe2bxIZDf4z7MxMiqtP+HWIvdFCUY7otqF4TwDMkEd5aF/BFxELMtgxNcO5
         AYD1f+hwqMP7w2pdwf+p51SjqKrcHYMtTGvLqrKPG9A8tHwCB1Iwf8gIvwGfHz9iETcc
         1mmcMzaN6C8op1t9Y8DvivA/hdoMj2e1wJGZVFP6ks4af7s83JaFpNKL12+24EUGQquT
         TFBrdDMaNMlkDn1Ca+7CpviEF7tXre8enigCnzJf0Z/iNFIwG8fubhBajheN2BQEqXxP
         D0Tw==
X-Forwarded-Encrypted: i=1; AL+hErHWH7LIWwmgRA6SRD6pUF3oCniEBiG4L2+8t0FWs++QU+m939/k24Q77b5SbzcaNNxb8kS1qXd2p4/ObROMeuU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KCT/OzdWsdfbAOqTOIJ4qOsKggIh0dwvHzBlrU4kzXmUA33YI
	n0baK317gpqMkoG47CXwJYbfGhIdYar9iWwxs4Pn9emBo+nCTWtRoP5fpwdvPykLm3D7dRNQ8KV
	sbuZ/tl4=
X-Gm-Gg: AZFdTZfOwN8R8kcDGIthKU3Y/wJ92XmWDbAauFaTMCbrje8ynR2Y17xhpzNd7EwHiRw
	5Nrg/xoOc1NpcBRACtOVqaLEG8A1zKXbdonx2N6tzI/W6waXgD7tQ3VAsZOPp5FmNThCngVGuqq
	b6j0kvC6P+y6xf44Id/vdG5cT+sRYyIgRgZoll3dLV0VJOiFHdMOA8C5B9bnXJ+lyi4lGvrqSWn
	cIu/u0+4W9TbOi63xALcObF25eaau79+GLbpHbMbXb7apYrW/8XvnLFbzLheitFCU5MN1TxpOA/
	5iAXv57Jpf6tqapY7FOf/eQE+GegQeCBRFdHsxtEssGNWuV5zHyT6R1Nmn+OSBq2q45tWs7+KBM
	kE644+ffYpFHVc/ewolDO5a4uGSr80MQKwLDUC50tmWL7wNorBxZv2DeGuUX8A2rtwsZW0QPeU6
	UqolcqSNDevlFcSKLOn62tGtD2UZ6UHKaeg75g/OJafP+y9By1BiB4F88pLIJEbiYPS9QRKtcDU
	JGlSLcaQOU4Q4ulaqNIY8EOhIsEWApUQGMxAJQUvvQBqhcKjkv+i6j8CGw5z6TMgFtwIWif0juO
	7Yp+zR8OaVMbqvhPLVQq3GGISARQvfH3/2vRXXXqZCnFaFGGBiL2Vlz1aa0KXla0F14fUEfHBIl
	Zf3EzPXq94WhB2TkNJswYqWfAihs=
X-Received: by 2002:a05:693c:60d4:b0:360:5f7e:2eb9 with SMTP id 5a478bee46e88-3857111f65amr42574964eec.32.1796185922729;
        Tue, 01 Dec 2026 20:32:02 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm54632028eec.2.2026.12.01.20.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:32:02 -0800 (PST)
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
Subject: [PATCH net-next v6 00/12] amt: add an IPv6 outer transport
Date: Wed,  2 Dec 2026 04:31:48 +0000
Message-ID: <20261202043200.286260-1-omar@blockcast.net>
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
Data over IPv6 is checked against the tunnel MTU and never fragmented,
and the source of an SSM group is sent a Packet Too Big. Patch 6 sizes
headroom and MTU for the 40-byte outer header. Patches 7-8 convert the
gateway; the learned IPv6 relay address is published under a seqlock
because, unlike the IPv4 one, it cannot be stored in one access. Patch 9
adds the netlink attributes, last, so that no intermediate commit can
create a half-working IPv6 device. Patch 10 adds the AMT headers and
selftests to MAINTAINERS, and patches 11-12 add selftests. amt_v6.sh
needs the same tools as amt.sh (smcroute, socat, nc, jq, tc), and
tcpdump for the Discovery checks, which skip without it.

The series is based on net-next ccb81d5e317b, which carries the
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
tunnel in the tree. RFC 7450 s5.3.3.6.1 and s6.1 want a relay to offer
a switch that turns dynamic tunnel MTU adjustment off. The IPv6 stack
gives a tunnel no way to do that: it records every Packet Too Big in a
route exception before it looks up the socket, and "mtu lock" does not
apply to IPv6. So this series does not offer the switch. Patch 5
explains this in detail, and sends the Packet Too Big only for an SSM
group, as RFC 7450 s5.3.3.6.2.2 asks.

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
 drivers/net/amt.c                        | 885 +++++++++++++++++------
 include/net/amt.h                        |  52 +-
 include/uapi/linux/amt.h                 |  13 +
 net/ipv6/anycast.c                       |   1 +
 tools/testing/selftests/net/Makefile     |   2 +
 tools/testing/selftests/net/amt_gw_v6.sh | 205 ++++++
 tools/testing/selftests/net/amt_v6.sh    | 716 ++++++++++++++++++
 8 files changed, 1665 insertions(+), 212 deletions(-)
 create mode 100755 tools/testing/selftests/net/amt_gw_v6.sh
 create mode 100755 tools/testing/selftests/net/amt_v6.sh


base-commit: ccb81d5e317b0ae2cc66ca1c628c0ca907928f94

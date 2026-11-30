Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020987;
	b=lXhN/3S56KeqcAmE5l4gsl86FYpycZgTRoR8CNfI2HBCX9g3CHUIkkuo7hc37JHR2TSc
	 Hw3NPNmq2u9+0/Mlj7wGMc0SzC2gnvn1NzZLCBrVUhPcI/oZA5U8W9Lu8lJFCV+vhLvMn
	 aiTGTEEyJiDPekiWwr4ZvjD4Gq/L/2qr4XnCPfv5gOE+iU7tqxbhvC1gQT1HgL/jBFPfv
	 Cclkxnaz4NBTHqBs4xs18230VQa7Yq0WO4n3ZQc7XWFhx2WhIdQRKktFcGX43fOrTGOkm
	 mg/TnEXmro0rKqpmn3ShOtkEhvmen2d5gQPuwL0W77WLbeSDSwGqaQ0k50F6qhxhVTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YpIDkjeh1ifqVek5bzj8mfP7P8b8F/VLhEt/k+9ivGc=;
	b=TxsjJrtadtSxZ7C74hgaCU3Si8xv4UsgPKuDTSc4I47+UhNSStkPnjVwBxFmNi2I/pAZ
	 LUHcwUCLIxkUPZ6pW7hR4DgOUR7DO3cp6rntNs89fw+odLp+Hy1A3fmvXbeXvZXM4gtYa
	 xNl7T4dASGhnNQX4uN30ZsjH8b86P37OUbxD2+zUxS0wsu+XN3gvtxelW6Yfk9oxLc20V
	 ixIIie+jdbvedQxLFvBXKebC4bsVCsvdYd1oWmV7SBrIZ2+S5VVSGjDSB4aHLJ3K78XnX
	 u9TwTOLLQl7LxeP4B8OiSL/mUwabP2alVisMrj2TiAyJR0bJnSsqwdVy+ss4R7o9ReQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=PTWCF+X1;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F37B60A263B
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 06:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F37B60A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=PTWCF+X1
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso13634313eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 22:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020985; x=1796625785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YpIDkjeh1ifqVek5bzj8mfP7P8b8F/VLhEt/k+9ivGc=;
        b=PTWCF+X1+SK7kBwUQNe75ZyRTMHXhgQO00QiW5yvC40NgO6RGDBq6vnRKm5+4WPUpl
         n1r6pox+8Wcs1zYweklTu7XVVcL0crzTT/2wXGjJMqgQ/+xGeqD594ILpPt2eNnmVig4
         ZKa52dvpO2XFRyPJ1ZaD94L79QuNBCFLX/Au5T0JH/rneC2gev9V7Wtln5w9442CSI9M
         HujoTif+oSRNzIXT8l67NmTg2or479DEIj1nDNXgPVX1mObyQ80isUaP8vP61NbB4ZE0
         ZhbsvO1cV3zMInJRmOutHUQug+fDO+ToXwMkiN81wp+PvYuqp2tWkINcPefvDKQCLV4R
         3WfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020985; x=1796625785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YpIDkjeh1ifqVek5bzj8mfP7P8b8F/VLhEt/k+9ivGc=;
        b=HqwajJGAB2Cdz/fg+Wze/AbH7UqXMY1P3u2BdOF3iAevQFQN8Q84fX2rWczZjTg2rE
         lJQqjApK4ivPwZxVem83/yEVFaAsUwE/JiS7QUe2EYJcHSbWa70XxWP+Ddy1LGKmJa/s
         vnOQK82b3p160YjinPJBuN2BlFypaQGS6agc4zE0+mNFPCrEv+01t9dZUZsyKGMeg0wr
         aJYiICe59aIBXMHQLCitHEmhGq21MI5Dr2uNLqUX64a6yCyYWJ5lodCdzERZNC81d1aP
         nmhxGG8fKI5GMFj4ZsFFBNq3T+c4iqoBWROQuVoa3kiBbNbGg2SBRO4l/D46qkB3Gdn5
         E/fA==
X-Forwarded-Encrypted: i=1; AL+hErHrk7YjgzMlacz/pU0NiivVtrjgD0ZtmRu7ypIOqZ26ubF0UtTsWhtxJ8qhMA/FkJCP+phV9oiujvRVrGxgYSk=@vger.kernel.org
X-Gm-Message-State: APuU4Z931Pzb+NzOpZtlETIt0bsWiaA9p+XEvO6ZybJKKRZNqoIHb2xU
	fxnFH+dYgqgnYi4iwyD4cRqqUn1mHp/jR712r62TtQUwr8cHsCrFLSMvWGYXtsOgB4c=
X-Gm-Gg: AZFdTZfydgze3Tc0eHxmyxWaKTJWpNKujE4c7zfzqJnnT6z9WkekWMRGpl4iHDPfNNJ
	USixYWGwn+lZ3VJco5dRPg1aHXL+/OYApTpLEdp8feVmSry1r8LejfF5juQVYeFcsbZdEtZGLg5
	8UFRIKQ9Isi2FZU7EwskWus1Pzf5fxky29Kue7mhw2PENr5URUaP3viF9hW4bJGdzVnNgkNzA2A
	a5KH0zonAqRhhrUN7B4xGIpaxxRnD+7slC39bTsqMXhw0uoN5QO+qYca6Eq9U+qXIi+LV9FtJqf
	WZLXTr/yr9pYoaeMnbWHzISrXPE/fqU6GByRAZSA7ZP/z5K2g7jtsKiLRBQO3xxirK9WhyQ+Tyh
	H/V/v7ju3pt9+SOrjPzITW/kxlVGoZGa0tEJxu1sRTebKGcEKo/O0d0wL2DLJn6RFNAPIqqelBt
	KcHbcc9zrm97Um/lqYCGfTtzFUTGPe2YpkXaJyQQ5ag4B1CyVfN908Dfh18B4ZSUBAW2aSSPxJE
	3Sbf2h/eU5QTfKoi59HMh+q/jos56ET5Y98+Tdbk54Eq5o+Zvnj+lEt6wFCX7djv1O5SAsgZqxU
	pwJ6FSw+SckSR/R12+gQDX1J9TbyTYxntFqTRXuLxkqgG2a+toCmRaNktSD2DpFxhqvTINRDkmB
	aRUF7ABcaM6G92yX5kZeEa7QX6qA=
X-Received: by 2002:a05:693c:87d6:20b0:386:bc19:6a30 with SMTP id 5a478bee46e88-386bc196d10mr21446203eec.20.1796020985088;
        Sun, 29 Nov 2026 22:43:05 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm94744995eec.15.2026.11.29.22.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:04 -0800 (PST)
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
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v5 08/12] amt: receive the AMT gateway control plane over IPv6
Date: Mon, 30 Nov 2026 06:42:45 +0000
Message-ID: <20261130064249.1874523-9-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130064249.1874523-1-omar@blockcast.net>
References: <20261130064249.1874523-1-omar@blockcast.net>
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

An IPv6 gateway now sends its Discovery, Request and Updates over IPv6,
but it cannot take the replies. amt_rcv() checks the outer source of an
Advertisement against the discovery address, and that of Multicast Data
and a Membership Query against the learned relay address, by reading
ip_hdr(skb)->saddr, which on an IPv6 outer header is four bytes from the
middle of the source address. amt_advertisement_handler() parses only
the IPv4 form, so the gateway never learns an IPv6 relay address.

amt_rcv() now takes the outer source by value with amt_outer_saddr()
before amt_parse_type() pulls, and checks it through amt_from_relay(),
which compares it with the discovery address for an Advertisement and
with the learned relay address otherwise, in the device's family. The
IPv4 comparison it replaces is the one "amt: reject a gateway Query or
Data from 0.0.0.0" fixed in net for IPv4, so this patch carries only the
IPv6 half. amt_membership_query_handler() repeats the check for a Query
that waited in the event queue, now through amt_from_relay() too.
amt_advertisement_handler() pulls the 24-byte IPv6 form on an IPv6
gateway. Its fixed header and nonce are laid out as in the IPv4 form, so
the shared checks run once and only the relay address is checked and
recorded per family. An IPv4 gateway keeps its minimum-length check;
only an IPv6 gateway insists on the exact 24-byte form. An IPv6 relay
address is refused when it is unspecified, loopback, multicast or
IPv4-mapped, the IPv6 counterparts of the checks on the IPv4 address;
the V6ONLY socket could not reach an IPv4-mapped relay.

The IPv6 relay address needs more care than the IPv4 one. The
Advertisement handler, its only writer, runs from the event workqueue,
while it is read in softirq, on receive and on transmit, and from
amt_fill_info(), which no longer relies on RTNL. Nothing serialises
them. remote_ip is a single 32-bit word, but a struct in6_addr is copied
word by word, so with a plain assignment a reader could see half of an
old and half of a new address: a packet sent to a spliced destination,
or a valid relay's traffic dropped as "Invalid Relay IP". Publish it
with amt_set_remote_ipv6() under a seqlock, remote_ipv6_lock, and read
it with amt_get_remote_ipv6(), which retries until it has a consistent
copy. Readers take no lock, so the receive path does not contend with
the worker. Every consumer takes one snapshot per packet and uses it
throughout, and amt_rcv() takes it only for the message types that use
it. A transmit that read ready6 just before the relay was forgotten
finds :: in its snapshot, which amt_route6() refuses. amt_newlink()
initialises the seqlock before the device is registered.

amt_clear_remote() forgets the learned relay in both families. It
replaces the IPv4-only reset in amt_event_send_request(), amt_dev_open()
and amt_dev_stop(), so a gateway that is taken down and up again neither
accepts traffic from its previous relay's IPv6 address nor keeps
reporting it.

IPv6 input delivers a packet from the unspecified address, which IPv4
input refuses as a martian, except to the limited broadcast address.
Such a packet would match the cleared relay address of a gateway that
has lost its relay, and with a zero nonce in that window it could inject
a Membership Query; a relay would create a tunnel for it. amt_rcv()
drops it in either mode, and amt_from_relay() matches nothing against a
relay address that is not known, in either family.

IPv4 input also refuses a source that is one of the host's own
addresses, as a martian, when the packet comes in from the wire, since
accept_local is 0; IPv6 input delivers it. A relay answers a Discovery
with an Advertisement and a Request with a Membership Query, both sent
to the source of the packet, so a forged Discovery or Request from one
of the relay's own addresses, sent by anyone who can forge a source,
would make the relay send to itself over lo, where a rule such as "-i lo
-j ACCEPT" lets the datagram in and local UDP services bound to :: or to
that address could see it. A relay's amt_rcv() therefore drops a packet
whose outer source is an address that ipv6_chk_addr() finds on a device
of the namespace, before it looks at the message. An address on a VRF
slave or a tentative one is not found. A packet that arrives over lo
comes from the host itself and is not dropped, as for IPv4, so a gateway
on the relay's host still reaches its relay.

RFC 7450 s5.2.3.3 says a gateway that processes Multicast Data itself,
as amt_rcv() does, must not discard it for a zero UDP checksum. A relay
should send a non-zero one over IPv6 (s5.1.6) but may use the RFC 6936
exception to RFC 8200 s8.1, so a gateway has to accept zero. The socket
of an IPv6 gateway therefore accepts a zero checksum; a non-zero one is
still verified. amt_rcv() drops a zero checksum on every other message a
gateway receives, as RFC 6936 s5 asks, and the socket of a relay keeps
requiring the checksum.

The Membership Query and Multicast Data handlers dispatch on the inner
family and work on the AMT payload behind the outer header, so they
need no change. With this an IPv6 gateway discovers an IPv6 relay,
completes the Request, Query and Update exchange and receives multicast,
as an IPv4 gateway does.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 172 +++++++++++++++++++++++++++++++++++++++-------
 include/net/amt.h |   2 +
 2 files changed, 148 insertions(+), 26 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 13cf36332..eabb3c407 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -778,6 +778,12 @@ static struct dst_entry *amt_route6(struct amt_dev *amt, struct sock *sk,
 {
 	struct flowi6 fl6;
 
+	/* A gateway that has just forgotten its relay publishes ::, and a
+	 * sender may have read ready6 before that.
+	 */
+	if (ipv6_addr_any(daddr))
+		return ERR_PTR(-EINVAL);
+
 	memset(&fl6, 0, sizeof(fl6));
 	fl6.flowi6_oif		= amt->stream_dev->ifindex;
 	fl6.flowi6_proto	= IPPROTO_UDP;
@@ -848,6 +854,61 @@ out:
 	return err;
 }
 
+/* The learned relay address is written by the event worker and read by the
+ * softirq RX and TX paths. A struct in6_addr cannot be stored or loaded in
+ * one access, so it is published under a seqlock, and every consumer takes
+ * one snapshot per packet.
+ */
+static void amt_set_remote_ipv6(struct amt_dev *amt,
+				const struct in6_addr *addr)
+{
+	write_seqlock_bh(&amt->remote_ipv6_lock);
+	amt->remote_ipv6 = *addr;
+	write_sequnlock_bh(&amt->remote_ipv6_lock);
+}
+
+static void amt_get_remote_ipv6(const struct amt_dev *amt,
+				struct in6_addr *addr)
+{
+	unsigned int seq;
+
+	do {
+		seq = read_seqbegin(&amt->remote_ipv6_lock);
+		*addr = amt->remote_ipv6;
+	} while (read_seqretry(&amt->remote_ipv6_lock, seq));
+}
+
+/* Forget the relay a gateway learned, in both outer families. */
+static void amt_clear_remote(struct amt_dev *amt)
+{
+	WRITE_ONCE(amt->remote_ip, 0);
+	amt_set_remote_ipv6(amt, &in6addr_any);
+}
+
+/* Whether a message a gateway received came from its relay: the discovery
+ * address for an Advertisement, the learned relay address otherwise. A
+ * relay address that is not known, the unspecified address, matches
+ * nothing.
+ */
+static bool amt_from_relay(const struct amt_dev *amt,
+			   const union amt_addr *saddr, bool discovery)
+{
+	__be32 relay4;
+
+	if (amt_v6(amt)) {
+		struct in6_addr relay;
+
+		if (discovery)
+			relay = amt->discovery_ipv6;
+		else
+			amt_get_remote_ipv6(amt, &relay);
+		return !ipv6_addr_any(&relay) &&
+		       ipv6_addr_equal(&saddr->ip6, &relay);
+	}
+	relay4 = discovery ? amt->discovery_ip : READ_ONCE(amt->remote_ip);
+	return relay4 && saddr->ip4 == relay4;
+}
+
 /* IPv6-outer variant of amt_send_discovery(). */
 static void amt_send_discovery_v6(struct amt_dev *amt)
 {
@@ -872,9 +933,11 @@ static void amt_send_request_v6(struct amt_dev *amt, bool v6)
 		.p	= v6,
 		.nonce	= amt->nonce,
 	};
+	struct in6_addr remote6;
 
-	amt_send_ctrl_v6(amt, &amt->local_ipv6, &amt->remote_ipv6,
-			 amt->gw_port, amt->relay_port, &amtrh, sizeof(amtrh));
+	amt_get_remote_ipv6(amt, &remote6);
+	amt_send_ctrl_v6(amt, &amt->local_ipv6, &remote6, amt->gw_port,
+			 amt->relay_port, &amtrh, sizeof(amtrh));
 }
 
 static void amt_send_discovery(struct amt_dev *amt)
@@ -1271,7 +1334,7 @@ static void amt_event_send_request(struct amt_dev *amt)
 		amt->qi = AMT_INIT_REQ_TIMEOUT;
 		WRITE_ONCE(amt->ready4, false);
 		WRITE_ONCE(amt->ready6, false);
-		WRITE_ONCE(amt->remote_ip, 0);
+		amt_clear_remote(amt);
 		amt_update_gw_status(amt, AMT_STATUS_INIT, false);
 		amt->req_cnt = 0;
 		amt->nonce = 0;
@@ -1425,7 +1488,7 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 	else
 		skb_set_inner_protocol(skb, htons(ETH_P_IPV6));
 	if (amt_v6(amt))
-		remote.ip6 = amt->remote_ipv6;
+		amt_get_remote_ipv6(amt, &remote.ip6);
 	else
 		remote.ip4 = remote_ip;
 	if (amt_udp_xmit(amt, sk, skb, &remote, amt->gw_port,
@@ -2699,27 +2762,49 @@ static bool amt_advertisement_handler(struct amt_dev *amt, struct sk_buff *skb)
 	struct amt_header_advertisement *amta;
 	int hdr_size;
 
-	hdr_size = sizeof(*amta) + sizeof(struct udphdr);
+	/* The IPv6 form (RFC 7450 s5.1.2) has the same header and nonce, with
+	 * a 16-byte relay address in place of ip4.
+	 */
+	hdr_size = sizeof(struct udphdr) +
+		   (amt_v6(amt) ? sizeof(struct amt_header_advertisement_v6) :
+				  sizeof(*amta));
 	if (!pskb_may_pull(skb, hdr_size))
 		return true;
 
-	amta = (struct amt_header_advertisement *)(udp_hdr(skb) + 1);
-	if (!amta->ip4)
+	/* The two forms differ only in their length. An IPv6 device's family
+	 * picks one, so a message of the other form is not accepted; an IPv4
+	 * device keeps the minimum-length check it always had.
+	 */
+	if (amt_v6(amt) && ntohs(udp_hdr(skb)->len) != hdr_size)
 		return true;
 
+	amta = (struct amt_header_advertisement *)(udp_hdr(skb) + 1);
 	if (amta->reserved || amta->version)
 		return true;
 
-	if (ipv4_is_loopback(amta->ip4) || ipv4_is_multicast(amta->ip4) ||
-	    ipv4_is_zeronet(amta->ip4))
-		return true;
-
 	if (amt->status != AMT_STATUS_SENT_DISCOVERY ||
 	    amt->nonce != amta->nonce)
 		return true;
 
-	WRITE_ONCE(amt->remote_ip, amta->ip4);
-	netdev_dbg(amt->dev, "advertised remote ip = %pI4\n", &amta->ip4);
+	if (amt_v6(amt)) {
+		const struct in6_addr *ip6;
+
+		ip6 = &((struct amt_header_advertisement_v6 *)amta)->ip6;
+		if (ipv6_addr_any(ip6) || ipv6_addr_loopback(ip6) ||
+		    ipv6_addr_is_multicast(ip6) || ipv6_addr_v4mapped(ip6))
+			return true;
+
+		amt_set_remote_ipv6(amt, ip6);
+		netdev_dbg(amt->dev, "advertised remote ipv6 = %pI6c\n", ip6);
+	} else {
+		if (!amta->ip4 || ipv4_is_loopback(amta->ip4) ||
+		    ipv4_is_multicast(amta->ip4) || ipv4_is_zeronet(amta->ip4))
+			return true;
+
+		WRITE_ONCE(amt->remote_ip, amta->ip4);
+		netdev_dbg(amt->dev, "advertised remote ip = %pI4\n",
+			   &amta->ip4);
+	}
 	mod_delayed_work(amt_wq, &amt->req_wq, 0);
 
 	amt_update_gw_status(amt, AMT_STATUS_RECEIVED_ADVERTISEMENT, true);
@@ -2804,6 +2889,7 @@ static bool amt_membership_query_handler(struct amt_dev *amt,
 	struct ethhdr *eth, *oeth;
 	struct igmpv3_query *ihv3;
 	u8 h_source[ETH_ALEN];
+	union amt_addr saddr;
 	struct iphdr *iph;
 	int hdr_size, len;
 	u64 response_mac;
@@ -2817,7 +2903,8 @@ static bool amt_membership_query_handler(struct amt_dev *amt,
 		return true;
 
 	/* A deferred query may outlive a relay address change. */
-	if (ip_hdr(skb)->saddr != READ_ONCE(amt->remote_ip))
+	amt_outer_saddr(amt, skb, &saddr);
+	if (!amt_from_relay(amt, &saddr, false))
 		return true;
 
 	if (amtmq->nonce != amt->nonce)
@@ -3448,9 +3535,8 @@ drop:
 
 static int amt_rcv(struct sock *sk, struct sk_buff *skb)
 {
+	union amt_addr saddr;
 	struct amt_dev *amt;
-	__be32 remote_ip;
-	__be32 saddr;
 	int type;
 	bool err;
 
@@ -3461,10 +3547,31 @@ static int amt_rcv(struct sock *sk, struct sk_buff *skb)
 		kfree_skb(skb);
 		goto out;
 	}
-	remote_ip = READ_ONCE(amt->remote_ip);
 
 	skb->dev = amt->dev;
-	saddr = ip_hdr(skb)->saddr;
+	/* Snapshot the outer source before amt_parse_type() pulls. */
+	amt_outer_saddr(amt, skb, &saddr);
+	/* IPv6 input delivers a packet from ::, which no relay or gateway
+	 * can be.
+	 */
+	if (amt_v6(amt) && ipv6_addr_any(&saddr.ip6)) {
+		err = true;
+		goto drop;
+	}
+	/* IPv4 input refuses a source that is one of this host's own
+	 * addresses as a martian (accept_local is 0) when it arrives from
+	 * the wire, but IPv6 input delivers it. A relay answers a Discovery
+	 * and a Request to their source, so a forged one would make it send
+	 * to itself over lo, where a rule such as "-i lo -j ACCEPT" lets it
+	 * in. A packet that arrives over lo comes from this host, as for
+	 * IPv4, so a gateway on the relay's host still reaches it.
+	 */
+	if (amt_v6(amt) && amt->mode == AMT_MODE_RELAY &&
+	    skb->skb_iif != amt->net->loopback_dev->ifindex &&
+	    ipv6_chk_addr(amt->net, &saddr.ip6, NULL, 0)) {
+		err = true;
+		goto drop;
+	}
 	type = amt_parse_type(skb);
 	if (type == -1) {
 		err = true;
@@ -3472,9 +3579,17 @@ static int amt_rcv(struct sock *sk, struct sk_buff *skb)
 	}
 
 	if (amt->mode == AMT_MODE_GATEWAY) {
+		/* RFC 6936 s5: accept the zero checksum only on the message
+		 * that needs it.
+		 */
+		if (amt_v6(amt) && !udp_hdr(skb)->check &&
+		    type != AMT_MSG_MULTICAST_DATA) {
+			err = true;
+			goto drop;
+		}
 		switch (type) {
 		case AMT_MSG_ADVERTISEMENT:
-			if (saddr != amt->discovery_ip) {
+			if (!amt_from_relay(amt, &saddr, true)) {
 				netdev_dbg(amt->dev, "Invalid Relay IP\n");
 				err = true;
 				goto drop;
@@ -3486,7 +3601,7 @@ static int amt_rcv(struct sock *sk, struct sk_buff *skb)
 			}
 			goto out;
 		case AMT_MSG_MULTICAST_DATA:
-			if (!remote_ip || saddr != remote_ip) {
+			if (!amt_from_relay(amt, &saddr, false)) {
 				netdev_dbg(amt->dev, "Invalid Relay IP\n");
 				err = true;
 				goto drop;
@@ -3497,7 +3612,7 @@ static int amt_rcv(struct sock *sk, struct sk_buff *skb)
 			else
 				goto out;
 		case AMT_MSG_MEMBERSHIP_QUERY:
-			if (!remote_ip || saddr != remote_ip) {
+			if (!amt_from_relay(amt, &saddr, false)) {
 				netdev_dbg(amt->dev, "Invalid Relay IP\n");
 				err = true;
 				goto drop;
@@ -3636,13 +3751,17 @@ static struct sock *amt_create_sock(const struct amt_dev *amt)
 		 * the output interface, as the IPv4 lookup is, and receives
 		 * from that link only, where a link-local peer is unique.
 		 * V6ONLY keeps the socket off the IPv4 wildcard, so an IPv4
-		 * amt device can use the same port in the netns. The UDP
-		 * checksum is mandatory over IPv6.
+		 * amt device can use the same port in the netns.
+		 *
+		 * The UDP checksum is always sent (RFC 8200 s8.1). A gateway
+		 * also accepts a zero checksum, as RFC 7450 s5.2.3.3 requires
+		 * for Multicast Data, and amt_rcv() drops it on the other
+		 * messages; a non-zero checksum is still verified.
 		 */
 		udp_conf.family = AF_INET6;
 		udp_conf.bind_ifindex = amt->stream_dev->ifindex;
 		udp_conf.use_udp6_tx_checksums = true;
-		udp_conf.use_udp6_rx_checksums = true;
+		udp_conf.use_udp6_rx_checksums = amt->mode == AMT_MODE_RELAY;
 		udp_conf.ipv6_v6only = true;
 	} else {
 		udp_conf.family = AF_INET;
@@ -3711,7 +3830,7 @@ static int amt_dev_open(struct net_device *dev)
 	}
 
 	amt->req_cnt = 0;
-	WRITE_ONCE(amt->remote_ip, 0);
+	amt_clear_remote(amt);
 	amt->nonce = 0;
 
 	amt->status = AMT_STATUS_INIT;
@@ -3760,7 +3879,7 @@ static int amt_dev_stop(struct net_device *dev)
 	amt->ready4 = false;
 	amt->ready6 = false;
 	amt->req_cnt = 0;
-	WRITE_ONCE(amt->remote_ip, 0);
+	amt_clear_remote(amt);
 
 	/* Mark every tunnel dead first, so a concurrent amt_tunnel_expire()
 	 * sees ->dead and bails instead of freeing a tunnel in parallel; this
@@ -3930,6 +4049,7 @@ static int amt_newlink(struct net_device *dev,
 		amt->max_tunnels = AMT_MAX_TUNNELS;
 
 	spin_lock_init(&amt->lock);
+	seqlock_init(&amt->remote_ipv6_lock);
 	seqcount_spinlock_init(&amt->key_seq, &amt->lock);
 	amt->max_groups = AMT_MAX_GROUP;
 	amt->max_sources = AMT_MAX_SOURCE;
diff --git a/include/net/amt.h b/include/net/amt.h
index 9d27bc6a3..b690c8788 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -394,6 +394,8 @@ struct amt_dev {
 	 * in6addr_any in v4 mode, mutually exclusive with remote_ip)
 	 */
 	struct in6_addr		remote_ipv6;
+	/* Publishes remote_ipv6, which is too wide for a single access */
+	seqlock_t		remote_ipv6_lock;
 	/* Outer discovery ip */
 	__be32			discovery_ip;
 	/* Outer discovery ipv6 (v6 gateway only; in6addr_any in v4 mode,

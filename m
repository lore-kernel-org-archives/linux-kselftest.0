Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291315;
	b=YoKnmHhHyYjORHchRCrd56OGKCukOHrGBwkCzzLU2dDD2TxMOOSFAdIL9CFJi+A582Gq
	 Q4PD2m1dzfl/UynrKshuQY3HYm4dvKjzxNK5IUtPTmI/vB680Ngm1LfmJj8oQ3ArlAxwn
	 +JdonzTeX/mtQASlW8UNrN3M3UVTzOhqx/PdnVa9Do/HYj/uvQOcKvuMhYaV79pDkimyD
	 /1SW5iMsrMz8lRdOStRNcetGXpByRBcAu3e+wfE4bgHFKyH15OjxMor0dk4s7anVSb5/Y
	 t8oCbohnonJ0yJKhYgqq/2JVBhbeEwLPaNiCGrIZl+JZDZKF9lN6YP9+UCkJudkaw+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0s3Dh5kHrVXxsqCCWTQjTBBMQqoaZjmR7RpS4FR7Ymk=;
	b=ZMyarMCFYu9f/UxEnxpdw3pRgapBlsevP6/fiPL+2D8nZDSyeVcEf4VBlK47Npf1L3wS
	 wkebKCPxmf8V3+PHJuaf9jFLKZCwK/gWliJXiikrtaPL9kskMMpx99R6Rfsh/cEkzNYxE
	 qnsZmrHvp7dUyLIdQYAIX4NotCf+wAsiQUFfOCGr1pUB4J701bwNwXOiZGLHpZ7/1koIa
	 Tvx7HvXqPAcTb2qVUcn/fa1a4IiWwgUKkkYcWfI5bn+X33iBO9xNn1PgXFy143ZoHeVDv
	 lMx/1TBRPMW/hdXfVlDWOGT+KVefh48lzrZVhALTHSK6UKW0zaF2f5Ol8oeqymRQL+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=knykYbU0;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E593060A380D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E593060A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=knykYbU0
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso199000c88.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291314; x=1797896114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0s3Dh5kHrVXxsqCCWTQjTBBMQqoaZjmR7RpS4FR7Ymk=;
        b=knykYbU0XQ2i7LAb5FUnNpgSD6wi4BcaR84W5WugeQ0TAHl4HNwx0j34HvOwLmYr02
         5KAgTbnsmlJzXtpPyLQgVw9ux1EEFdh8+ZCo9zQudhRN6vJwPbxmse3R6DLo4sg1qeur
         0zWd1G/RBstk9oV5t+mRwjDBi6wmPKUrk7HzJ9FXMIEOe1hWWAKv0HglrvWOat9EJmqC
         xVCAvJRzcoH7Q8k6v2WgzV8VIb0EQ+PWgcgsmb6tmq86Irzq1gXUdXl1XjYjRq6JUKOs
         jOAwPfAkT25Z+C3umaXpCI9B8QBh3anUp77E77TPS0eAwgJEGdNIJQHJXuPrKHAtB/V0
         2oOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291314; x=1797896114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0s3Dh5kHrVXxsqCCWTQjTBBMQqoaZjmR7RpS4FR7Ymk=;
        b=kyoLi4h6fHGPIIKxiJvmOxb4ZNTL4AZGdqw1heA1MnymAnCkCTUOABPmp2w10nWCPx
         6YSVWYq3o9W2Jxpio1OHGA9+8bt7pW0/PJozi6Gz3z+HcDH+btoy3Ud8p8e6lqzlF7It
         73wwVXiOFq4iGqubH55LuQN9HvSRDhAFXZ5kRyjBowc2UVOFGgYH5NrCZACpAXuN8aXD
         XP4SLKB1Ghg7izNr6WUyqrtdLjk9BDNvA7q6dxbE0f0pCxmF9z27yd+l9rU+syfixT1f
         hAGQz4VLPJSbRTBHJM8LgOVr+hpCNAXB/aglFWFyjTkoa8Kg7DLtISMqZb09wq9OsKdA
         DofQ==
X-Forwarded-Encrypted: i=1; AL+hErGGPUXdAxUkFjOsyRDr1Z/zPKbmfqCNJi+HwlqU0TEaznN4XAP/ZrKVgvXh0AxjBI9l4NC0FqxHzHpHXsZYQM8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vrNC/VLZ0vkSJRkFr0NS8JeockTn2Rx/jTxI0/bVK7wHkJrvQ
	ckC5nVf2o/QtKNxZ+bhYhoB3otlFod5RB+km1qET7bj6+EdKOF62aL+UEU5BdnUNEjM=
X-Gm-Gg: AZFdTZcfZkxFJnLIR8fcrVGXZInJgVZwMQWlWswS3L7hfe1sJiBa7uKFDHZdkWEqrNl
	HVPrelct1U6oqqR/mWrB7cJcOmMWK37f7l75yQdm9z7FRCewHYEOKQb26ldrEfW/5KWPbbcv4vY
	37RGwQ6mF7soUBwMYcHaX+erKXunPWUZ0tpIB1JvnwRxmaRtzqynHXZAW5jIWvn0lEAAAdCGrPU
	3+zsydo6HcXb8kGBJbZdnG+iK0LtBV1WYs7g5IgZD3y8yToBDh4k7YskPZ3GfERCq1chzB7X1h0
	QCiQDR7XrMQbABizRgidzuIsHocNNfCi9pLB2bkOxC+v9kJB7pQiwRXXlQAINRlDMmW2GUFO+Yl
	uyvo6IF1h84seSEQAThVRv3RfrlnNU1yfRorDeJSHH5zEn3lc779e2m7q8vhRlrTw3ehoHaHBEd
	orkbnz+8U9AZICc07oromZtNNWhsd4m4JxFSvqQ+ZNkbAonPW7D0lt301B5m0gJk2MeRYEvLMOE
	Axgdbb5FoKgWW0UznbVlG8xg+NXBFTUKC0bM3fl8Mu1N8Rn92gE9ii/LDGibdlmyEmb9iOYB+xC
	DJE0sEs4rMNWcRqNOuLkGfTyrALTTu0PfHwTXiTadY9SxIQEojqC8usGUhwhtxm/lUWCQJHbjnj
	9lCulgxad5I+uFX3pK2DA1NTEuqY=
X-Received: by 2002:a05:693c:2d8a:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38a40a6c481mr290631eec.9.1797291313800;
        Mon, 14 Dec 2026 15:35:13 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:12 -0800 (PST)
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
Subject: [PATCH net-next v7 08/12] amt: receive the AMT gateway control plane over IPv6
Date: Mon, 14 Dec 2026 23:34:50 +0000
Message-ID: <20261214233455.666983-9-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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

The previous patch added the IPv6 senders of a gateway, but amt_rcv()
could not take the replies: it checks the outer source with
ip_hdr(skb)->saddr, which on an IPv6 header is four bytes from the
middle of the address, and amt_advertisement_handler() parses only the
IPv4 form.

amt_rcv() takes the outer source by value with amt_outer_saddr() before
amt_parse_type() pulls, and checks it with amt_from_relay(): the
discovery address for an Advertisement, the learned relay address
otherwise, in the device's family, and nothing matches while the relay
is not known. amt_membership_query_handler() repeats the check for a
queued Query. The IPv4 half is "amt: reject a gateway Query or Data from
0.0.0.0" in net. IPv6 input delivers a packet from ::, which would match
a cleared relay address and, with a zero nonce, inject a Query or have a
relay create a tunnel, so amt_rcv() drops it in either mode.

amt_advertisement_handler() pulls the 24-byte form on an IPv6 gateway
and refuses an unspecified, loopback, multicast or IPv4-mapped relay
address; the V6ONLY socket could not reach the last. An IPv6 gateway
takes only the exact 24-byte form, which is this driver's policy:
s5.1.2.5 only has a gateway tell the forms apart by length. An IPv4
gateway keeps its minimum-length check.

The learned relay address is written from the event worker (the
Advertisement handler, and amt_clear_remote() when called from
amt_event_send_request()) and in process context (amt_dev_open() and
amt_dev_stop() call amt_clear_remote()), and read in softirq and, from
the next patch on, by amt_fill_info(), which no longer relies on RTNL. A
struct in6_addr is not copied in one access, so a reader could see half
of an old and half of a new address. It is published with
amt_set_remote_ipv6() under a seqlock, remote_ipv6_lock, and read with
amt_get_remote_ipv6(), one snapshot per packet, without a lock.
amt_clear_remote() forgets the relay in both families in the three
places that reset it, so a gateway taken down and up neither accepts
traffic from its previous relay nor, once amt_fill_info() reports it,
keeps reporting it. amt_route6() refuses a destination of ::, which a
gateway that has forgotten its relay holds, so a send to it fails with
-EINVAL: amt_send_ctrl_v6() counts a tx_error, and a dropped Membership
Update a tx_dropped.

IPv4 input refuses a source that is one of the host's own addresses as a
martian when it comes from the wire; IPv6 input delivers it, an anycast
address too. A relay answers a Discovery and a Request to their source,
so a forged one from the relay's own address would make it send to
itself over lo, where a rule such as "-i lo -j ACCEPT" lets it in. A
relay's amt_rcv() therefore drops such a packet. amt_saddr_is_local()
looks a unicast address up with ipv6_chk_addr() in the L3 domain of the
stream device, so an address on a slave of its VRF is found, a
link-local one only on the stream device itself and a tentative one not,
and an anycast address with ipv6_chk_acast_addr() in the whole
namespace. That function is not exported, so this patch exports it from
net/ipv6/anycast.c, as ipv6_chk_addr() is. A packet that arrives over lo
comes from the host itself and is not dropped, as for IPv4, so a gateway
on the relay's host still works. In a VRF every packet arrives on the
VRF device, so that exception cannot apply there.

A gateway must accept a zero UDP checksum on Multicast Data (RFC 7450
s5.2.3.3; a relay may use the RFC 6936 exception to RFC 8200 s8.1), so
an IPv6 gateway's socket does, and still verifies a non-zero one.
amt_rcv() drops a zero checksum on every other message (RFC 6936 s5). A
relay's socket keeps requiring it.

The Query and Multicast Data handlers dispatch on the inner family and
need no change. amt_v6() is still false for every device, because
nothing sets local_ipv6 until the netlink attributes of the next patch,
so none of this runs yet and the receive path of an IPv4 gateway is
unchanged.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c  | 161 ++++++++++++++++++++++++++++++++++++++-------
 include/net/amt.h  |   2 +
 net/ipv6/anycast.c |   1 +
 3 files changed, 140 insertions(+), 24 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 40c58ed0c..69e0be4e1 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -767,6 +767,10 @@ static struct dst_entry *amt_route6(struct amt_dev *amt, struct sock *sk,
 {
 	struct flowi6 fl6;
 
+	/* A gateway that just forgot its relay publishes ::. */
+	if (ipv6_addr_any(daddr))
+		return ERR_PTR(-EINVAL);
+
 	memset(&fl6, 0, sizeof(fl6));
 	fl6.flowi6_oif		= amt->stream_dev->ifindex;
 	fl6.flowi6_proto	= IPPROTO_UDP;
@@ -832,6 +836,69 @@ out:
 	return err;
 }
 
+/* Written from the event worker and process context, read in softirq. A
+ * struct in6_addr is not stored in one access, so it goes under a seqlock
+ * and each consumer takes one snapshot per packet.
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
+static void amt_clear_remote(struct amt_dev *amt)
+{
+	WRITE_ONCE(amt->remote_ip, 0);
+	amt_set_remote_ipv6(amt, &in6addr_any);
+}
+
+/* Whether a gateway's message came from its relay: the discovery address
+ * for an Advertisement, the learned relay address otherwise. An unknown
+ * relay (::) matches nothing.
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
+/* A unicast address is looked up in the stream device's L3 domain (a
+ * link-local one only on the device itself), an anycast address in the
+ * whole namespace. A gateway has no reason to send from either.
+ */
+static bool amt_saddr_is_local(const struct amt_dev *amt,
+			       const struct in6_addr *a)
+{
+	return ipv6_chk_addr(amt->net, a, amt->stream_dev, 0) ||
+	       ipv6_chk_acast_addr(amt->net, NULL, a);
+}
+
 static void amt_send_discovery_v6(struct amt_dev *amt)
 {
 	struct amt_header_discovery amtd = {
@@ -853,9 +920,11 @@ static void amt_send_request_v6(struct amt_dev *amt, bool v6)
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
@@ -1251,7 +1320,7 @@ static void amt_event_send_request(struct amt_dev *amt)
 		amt->qi = AMT_INIT_REQ_TIMEOUT;
 		WRITE_ONCE(amt->ready4, false);
 		WRITE_ONCE(amt->ready6, false);
-		WRITE_ONCE(amt->remote_ip, 0);
+		amt_clear_remote(amt);
 		amt_update_gw_status(amt, AMT_STATUS_INIT, false);
 		amt->req_cnt = 0;
 		amt->nonce = 0;
@@ -1405,7 +1474,7 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 	else
 		skb_set_inner_protocol(skb, htons(ETH_P_IPV6));
 	if (amt_v6(amt))
-		remote.ip6 = amt->remote_ipv6;
+		amt_get_remote_ipv6(amt, &remote.ip6);
 	else
 		remote.ip4 = remote_ip;
 	if (amt_udp_xmit(amt, sk, skb, &remote, amt->gw_port,
@@ -2753,27 +2822,45 @@ static bool amt_advertisement_handler(struct amt_dev *amt, struct sk_buff *skb)
 	struct amt_header_advertisement *amta;
 	int hdr_size;
 
-	hdr_size = sizeof(*amta) + sizeof(struct udphdr);
+	hdr_size = sizeof(struct udphdr) +
+		   (amt_v6(amt) ? sizeof(struct amt_header_advertisement_v6) :
+				  sizeof(*amta));
 	if (!pskb_may_pull(skb, hdr_size))
 		return true;
 
-	amta = (struct amt_header_advertisement *)(udp_hdr(skb) + 1);
-	if (!amta->ip4)
+	/* The forms differ only in length. An IPv6 gateway accepts only its
+	 * own: driver policy, not the RFC's.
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
@@ -2858,6 +2945,7 @@ static bool amt_membership_query_handler(struct amt_dev *amt,
 	struct ethhdr *eth, *oeth;
 	struct igmpv3_query *ihv3;
 	u8 h_source[ETH_ALEN];
+	union amt_addr saddr;
 	struct iphdr *iph;
 	int hdr_size, len;
 	u64 response_mac;
@@ -2871,7 +2959,8 @@ static bool amt_membership_query_handler(struct amt_dev *amt,
 		return true;
 
 	/* A deferred query may outlive a relay address change. */
-	if (ip_hdr(skb)->saddr != READ_ONCE(amt->remote_ip))
+	amt_outer_saddr(amt, skb, &saddr);
+	if (!amt_from_relay(amt, &saddr, false))
 		return true;
 
 	if (amtmq->nonce != amt->nonce)
@@ -3493,9 +3582,8 @@ drop:
 
 static int amt_rcv(struct sock *sk, struct sk_buff *skb)
 {
+	union amt_addr saddr;
 	struct amt_dev *amt;
-	__be32 remote_ip;
-	__be32 saddr;
 	int type;
 	bool err;
 
@@ -3506,10 +3594,28 @@ static int amt_rcv(struct sock *sk, struct sk_buff *skb)
 		kfree_skb(skb);
 		goto out;
 	}
-	remote_ip = READ_ONCE(amt->remote_ip);
 
 	skb->dev = amt->dev;
-	saddr = ip_hdr(skb)->saddr;
+	/* Snapshot the outer source before amt_parse_type() pulls. */
+	amt_outer_saddr(amt, skb, &saddr);
+	/* IPv6 input delivers a packet from ::. */
+	if (amt_v6(amt) && ipv6_addr_any(&saddr.ip6)) {
+		err = true;
+		goto drop;
+	}
+	/* IPv4 input refuses a source that is one of this host's own addresses
+	 * as a martian, IPv6 input does not. Answering a forged one would send
+	 * to ourselves over lo. A packet over lo is from this host, as for
+	 * IPv4, so a gateway on the relay's host still works; in a VRF the
+	 * incoming interface is the VRF device, so that exception cannot apply
+	 * there.
+	 */
+	if (amt_v6(amt) && amt->mode == AMT_MODE_RELAY &&
+	    skb->skb_iif != amt->net->loopback_dev->ifindex &&
+	    amt_saddr_is_local(amt, &saddr.ip6)) {
+		err = true;
+		goto drop;
+	}
 	type = amt_parse_type(skb);
 	if (type == -1) {
 		err = true;
@@ -3517,9 +3623,15 @@ static int amt_rcv(struct sock *sk, struct sk_buff *skb)
 	}
 
 	if (amt->mode == AMT_MODE_GATEWAY) {
+		/* RFC 6936 s5: a zero checksum only on Multicast Data. */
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
@@ -3531,7 +3643,7 @@ static int amt_rcv(struct sock *sk, struct sk_buff *skb)
 			}
 			goto out;
 		case AMT_MSG_MULTICAST_DATA:
-			if (!remote_ip || saddr != remote_ip) {
+			if (!amt_from_relay(amt, &saddr, false)) {
 				netdev_dbg(amt->dev, "Invalid Relay IP\n");
 				err = true;
 				goto drop;
@@ -3542,7 +3654,7 @@ static int amt_rcv(struct sock *sk, struct sk_buff *skb)
 			else
 				goto out;
 		case AMT_MSG_MEMBERSHIP_QUERY:
-			if (!remote_ip || saddr != remote_ip) {
+			if (!amt_from_relay(amt, &saddr, false)) {
 				netdev_dbg(amt->dev, "Invalid Relay IP\n");
 				err = true;
 				goto drop;
@@ -3687,7 +3799,7 @@ static struct sock *amt_create_sock(const struct amt_dev *amt)
 		udp_conf.family = AF_INET6;
 		udp_conf.bind_ifindex = amt->stream_dev->ifindex;
 		udp_conf.use_udp6_tx_checksums = true;
-		udp_conf.use_udp6_rx_checksums = true;
+		udp_conf.use_udp6_rx_checksums = amt->mode == AMT_MODE_RELAY;
 		udp_conf.ipv6_v6only = true;
 	} else {
 		udp_conf.family = AF_INET;
@@ -3756,7 +3868,7 @@ static int amt_dev_open(struct net_device *dev)
 	}
 
 	amt->req_cnt = 0;
-	WRITE_ONCE(amt->remote_ip, 0);
+	amt_clear_remote(amt);
 	amt->nonce = 0;
 
 	amt->status = AMT_STATUS_INIT;
@@ -3805,7 +3917,7 @@ static int amt_dev_stop(struct net_device *dev)
 	amt->ready4 = false;
 	amt->ready6 = false;
 	amt->req_cnt = 0;
-	WRITE_ONCE(amt->remote_ip, 0);
+	amt_clear_remote(amt);
 
 	/* Mark every tunnel dead first, so a concurrent amt_tunnel_expire()
 	 * sees ->dead and bails instead of freeing a tunnel in parallel; this
@@ -3975,6 +4087,7 @@ static int amt_newlink(struct net_device *dev,
 		amt->max_tunnels = AMT_MAX_TUNNELS;
 
 	spin_lock_init(&amt->lock);
+	seqlock_init(&amt->remote_ipv6_lock);
 	seqcount_spinlock_init(&amt->key_seq, &amt->lock);
 	amt->max_groups = AMT_MAX_GROUP;
 	amt->max_sources = AMT_MAX_SOURCE;
diff --git a/include/net/amt.h b/include/net/amt.h
index 967acaf38..823623b99 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -387,6 +387,8 @@ struct amt_dev {
 	__be32			remote_ip;
 	/* Outer remote ipv6 (learned from the Advertisement; :: in v4 mode) */
 	struct in6_addr		remote_ipv6;
+	/* Publishes remote_ipv6, which is too wide for a single access */
+	seqlock_t		remote_ipv6_lock;
 	/* Outer discovery ip */
 	__be32			discovery_ip;
 	/* Outer discovery ipv6 (v6 gateway only; :: in v4 mode) */
diff --git a/net/ipv6/anycast.c b/net/ipv6/anycast.c
index d66d0154a..49911c3ff 100644
--- a/net/ipv6/anycast.c
+++ b/net/ipv6/anycast.c
@@ -512,6 +512,7 @@ bool ipv6_chk_acast_addr(struct net *net, struct net_device *dev,
 	rcu_read_unlock();
 	return found;
 }
+EXPORT_SYMBOL(ipv6_chk_acast_addr);
 
 /*	check if this anycast address is link-local on given interface or
  *	is global

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291309;
	b=X/qtzK5vi7wIVFqGRa7MpDjhpQECNephWhIdfnwz2pZee58LTIG8YP/gC4FSS26F7ey0
	 K3ph8T7lGnwfPhis2QULe3vud5q5VA+QAuAExWC9dIbHXGPrhU8mfsi07e2BwwifM1lcF
	 XBXmNJnzUHrluq5/7YhiFXZlxFZqs1f0YyhrQXobogCbZlF8qjvuaXhPBCtXVJ9jvx0eY
	 b2WTSTmj/On4f0MR4QYNyh+OdhveRwyiz3JaYkjWbR/S5hpCYZUFoHARG0SOARy9ZzE2S
	 zdlh58ZlNoJ4neFPwhZTdptBRb75anLw8DP2lhDMK5EYuVwCiJLaWsuAYxpp4RJtq+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eXPRKe1rN7KftP0dWsnv6Bwt+NauFRQQHSr3F+/T+HU=;
	b=bxIzjGha6niNqHK4mhtdkbbyEjV4ldcpiXpjHnbtGX7hikcvYnJEtVzvfE+OOobZ+cwa
	 SZnhGv/oo7u8t/5VAyM0b0Ek4I4km92xw+qbWWeAQ79RJ31InerOVq64G4gB1TK6fytA0
	 yEaHwF2k6kcczgAFkDwejjg3VPXI/qoifUszqn6UoBrISagkHi9Gbga6cyS60/dmlXpnb
	 UmP08fsexS5lX0O3NnvIbgBKzqs2hxHWJr+9m9+BYfAIk6jz5UDZJbROzjI/kv5UPGX0D
	 5XPhusGzp9Cot7HblKq0u5dSpe5VyA7kAwFdjldRgGiPYOhrGUKSupuslCYjk3q7tyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=bvDDqgzs;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE4D606A688
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE4D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=bvDDqgzs
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so146923eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291308; x=1797896108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXPRKe1rN7KftP0dWsnv6Bwt+NauFRQQHSr3F+/T+HU=;
        b=bvDDqgzsnFg8m6CZax30I9xnLCl45nVsMZBMTsXzLEdsWDhONXQ8+mgKSD5f6cIunr
         zr3cGVU6sndCYNK4F7uOIIlXB4U7lt7v8d87oz7mAEHnKKib37Inyhjri1uiwmWCtCwy
         TWC9t6hrJZRGXMEO3QkI7zSTmMYLXpJm3I/wGSkYSzGeuzx4928ZzSPhO82FFBlc0Zw5
         P3mpCNIES4PTJrQGAfowEXdlsRHlz32ANhLazkGqZMHIT4rnOw4F5FepQAlGSrxNv8Px
         5HvGvv8xxnWgfxxYBM8FIpD1BcGEKDAufRTDvO9fILXSvRlLChQgNIz+D3FyrfNsVNvx
         v2jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291308; x=1797896108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eXPRKe1rN7KftP0dWsnv6Bwt+NauFRQQHSr3F+/T+HU=;
        b=K4E3HAPHRq028qdfKwIK91JFsVsJmCEXu2va3DxaMh24YBX7A8wTBh4o72Vwltt2eC
         OX5cSpE1KrX5oXK21eslWtYuJALGalyH0mtmfjwzgo0VqVqw34v9i/p2xQWSE8TuObFy
         2/Hvg21RnCkt8JR5ju3vA6TKKYJ/NOukW7XMCBJmQTWi7DsuaFuxY7akej2O//Gv4zLa
         HRD8OYF9IUBh06ojD7nhpi9E+I5ACtoQ+w3+TnLHqzpIgcsafGm38JYY7X5ljE/MSTCC
         RzanaxPgSVJwF9GtOa4cSX5IG1lGtJ5qtcwp14Z9G6s630GliK3ZoxnHs1/lMePz6fzo
         DSNA==
X-Forwarded-Encrypted: i=1; AL+hErF6+viwHQalBfLfV0ogDQ7ebYBeRYKduu5BPZ/pQ791mPbCGav1u/7/S6zER3GRylixYHdaZ1EeuBZmIV5SsIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJfv4E0JhGrFI7NFxfdHds7wXtNhqhNtJ/XeFN+LQB2ii9HuX4
	7Kj1WLZlgE3lD/s/KnwDsJVvnUmsmAysW3Svvd8A9VNjlxW+p5tGAMCAVUqnDo5cQl0=
X-Gm-Gg: AZFdTZce67ExXdJLQVwoki7VxUAu7JjxvSm0sVVkMKp04fYB3xWBdyGcHLCzxjt77YG
	NbOy7KACQ0ihDxAGWf82f1HSz77u/6hpIwhdUcPSbshzWwoME/DW1mIPoFpneReM1HuENZVCYHu
	bgQICTxLfNRhYF6A5xJ1lMj/ryk1uDvWieuvuYmdmDjpnu8ssZS0rrrTsxWusX2sTB0P63+kpgj
	atsL8x41AwAnix1D17x+u478ExEpfgwdJf4s7XArEWMmo74U41cn3BfJziC9gc8feQiq2t6TCaB
	miRnTFRS1cv3lIUwJS4dMzX8lP7cS/Z76W6mxnevww4dJk93BYO7v9CB0bxoECsUVmBATxfJttm
	aJpDRylJiyWyX8GINx+8g42I+JYByD8pmsO9U/R0N3Q7RHua9+M1xVjNEf8jiYPA2F0Bc0g20Dq
	An+GUQUizTbXOVf7VrLEoUMU5h7sNUfVRVYL75aUgKgPJdEDbkrkr9A7X5lYqhur/6bgP6jt+1H
	JlBZfAge6KigJ8WeY7IcA98DZC0tYKyki0bh0WtaP6vzIjRxGTuJHo8NouHswAMjY5wYoR2Dxii
	TM8V5WaohCOWWIUJ1lU0MZbmgAGKCQr602doag+uC/awxb1EzSeIUV1mSx7ecHJWodFYt0A0UOB
	9K3l8HVDlr+74HtO3KxAXHXqYVfU=
X-Received: by 2002:a05:7300:3b1a:b0:386:b494:8642 with SMTP id 5a478bee46e88-389fc90a273mr8909317eec.13.1797291307998;
        Mon, 14 Dec 2026 15:35:07 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:07 -0800 (PST)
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
Subject: [PATCH net-next v7 05/12] amt: forward multicast data over IPv6
Date: Mon, 14 Dec 2026 23:34:47 +0000
Message-ID: <20261214233455.666983-6-omar@blockcast.net>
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

amt_send_multicast_data() routes and sends the relay's copy of a
multicast packet only over IPv4. Size its headroom for the outer family
and send it through amt_udp_xmit(). A copy that cannot be sent is now
counted in tx_dropped, and an IPv4 one with no route is freed with
SKB_DROP_REASON_IP_OUTNOROUTES. The IPv6 route and MTU drops happen
before a copy exists and give no drop reason. The inner protocol stays
independent of the outer family.

RFC 7450 s5.3.3.6.3.2 forbids a Fragment header on Multicast Data over
IPv6, and s5.3.3.6.2.2 has a payload above the tunnel MTU dropped and,
if it came from an SSM source, a Packet Too Big sent to it. The scrub in
amt_udp_xmit() clears ignore_df, so ip6_fragment() would drop such a
packet and send the Packet Too Big to the relay itself.
amt_send_multicast_data() therefore routes first and compares the inner
packet with the route's MTU less the outer headers and the AMT header,
per segment with skb_gso_validate_network_len() for a GSO skb. A route
MTU below the outer headers gives a tunnel MTU of zero, not a wrapped
one.

A packet can match every tunnel, and an attacker can create tunnels, so
amt_dev_xmit() sends one Packet Too Big through icmpv6_ndo_send() after
walking all of them, with the smallest failing tunnel MTU. It is sent
only for an SSM group, ff3x::/32 (RFC 4607 s1); the source of an ASM
group is not told. A tunnel MTU below IPV6_MIN_MTU is left out, as a
smaller Packet Too Big is ignored.

An IPv4 payload above the tunnel MTU is fragmented to it before it is
encapsulated if its DF bit is clear (s5.3.3.6.2.1), on each tunnel's own
copy with ip_frag_init() and ip_frag_next(); every fragment is one
Multicast Data message. One with DF set, IP options or GSO is dropped,
without an ICMP error, as icmp_send() does not answer multicast.

ipv6_mc_check_mld() leaves the transport header just past the fixed IPv6
header, also for a packet it rejects as not MLD. amt_dev_xmit() puts it
back to the offset it had on entry, or the per-segment length of a GSO
skb would miss extension headers; the forwarding path counts them no
better, as in ip6_forward() and ip6_finish_output_gso().

The tunnel MTU follows the route's path MTU, as on every IPv6 UDP
tunnel. RFC 7450 s5.3.3.6.1 and s6.1 ask for a way to turn that off. The
IPv6 stack gives a tunnel none: udpv6_err() records the lowered MTU
before it looks up a socket, and "mtu lock" does not stop it. This
series adds none. A forged Packet Too Big, which anyone who can send
ICMPv6 to the relay can aim at a gateway's address, lowers the tunnel
MTU toward that gateway, down to 1230 (1280 less the 50 bytes of IPv6,
UDP and AMT headers), until the route exception expires, 10 minutes by
default, and every payload above it is dropped toward that gateway. A
forged value M with 1330 <= M < 1490 on a 1500 byte link, where the
device MTU is 1440, gives a tunnel MTU of M - 50, which the source of an
SSM group is sent if its payload exceeds it, and may apply to the group
for every receiver. Sending the Packet Too Big only for SSM narrows who
learns of it; it does not authenticate it.

amt_v6() is still false for every device, so on an IPv4 relay only the
tx_dropped accounting, the drop reason and the transport header restore
take effect.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 246 ++++++++++++++++++++++++++++++++++++----------
 1 file changed, 193 insertions(+), 53 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 537557c66..87d89420f 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -1240,25 +1240,57 @@ static void amt_req_work(struct work_struct *work)
 				 msecs_to_jiffies(100));
 }
 
-/* Route and send an AMT message to @daddr over the device's family. @dscp is
+/* A payload above the tunnel MTU gets no Fragment header, which RFC 7450
+ * s5.3.3.6 forbids. An IPv4 one with DF clear is fragmented to it
+ * (s5.3.3.6.2.1); an IPv6 one, and an IPv4 one with DF set, options or GSO,
+ * is dropped. The source of a dropped IPv6 payload is sent a Packet Too Big
+ * only for an SSM group (s5.3.3.6.2.2) and not below IPV6_MIN_MTU, which a
+ * source would ignore. The tunnel MTU follows the route's path MTU, as on any
+ * IPv6 UDP tunnel.
+ */
+static u32 amt_tmtu(const struct dst_entry *dst)
+{
+	u32 hlen = sizeof(struct ipv6hdr) + sizeof(struct udphdr) +
+		   sizeof(struct amt_header_mcast_data);
+	u32 mtu = dst_mtu(dst);
+
+	return mtu > hlen ? mtu - hlen : 0;
+}
+
+/* FF3x::/32 is SSM for any scope x (RFC 4607 s1). */
+static bool amt_group6_is_ssm(const struct in6_addr *group)
+{
+	return (group->s6_addr32[0] & htonl(0xfff0ffff)) == htonl(0xff300000);
+}
+
+static bool amt_tmtu_exceeded(const struct sk_buff *skb, u32 tmtu)
+{
+	if (skb_is_gso(skb))
+		return !skb_gso_validate_network_len(skb, tmtu);
+	return skb->len > tmtu;
+}
+
+/* Route and send an AMT message to @daddr over the device's family. Over
+ * IPv6 @dst may hold the route already looked up; it is consumed. @dscp is
  * for the IPv4 lookup only: IPv6 always routes on AMT_TOS.
  */
 static int amt_udp_xmit(struct amt_dev *amt, struct sock *sk,
 			struct sk_buff *skb, const union amt_addr *daddr,
-			__be16 sport, __be16 dport, dscp_t dscp)
+			__be16 sport, __be16 dport, dscp_t dscp,
+			struct dst_entry *dst)
 {
 	struct rtable *rt;
 	struct flowi4 fl4;
 
 	if (amt_v6(amt)) {
-		struct dst_entry *dst;
-
-		dst = amt_route6(amt, sk, &amt->local_ipv6, &daddr->ip6,
-				 sport, dport);
-		if (IS_ERR(dst)) {
-			netdev_dbg(amt->dev, "no route to %pI6c\n",
-				   &daddr->ip6);
-			return PTR_ERR(dst);
+		if (!dst) {
+			dst = amt_route6(amt, sk, &amt->local_ipv6,
+					 &daddr->ip6, sport, dport);
+			if (IS_ERR(dst)) {
+				netdev_dbg(amt->dev, "no route to %pI6c\n",
+					   &daddr->ip6);
+				return PTR_ERR(dst);
+			}
 		}
 		/* Unlike iptunnel_xmit(), udp_tunnel6_xmit_skb() does not scrub
 		 * the skb.
@@ -1357,26 +1389,15 @@ static bool amt_send_membership_update(struct amt_dev *amt,
 	return false;
 }
 
-static void amt_send_multicast_data(struct amt_dev *amt,
-				    const struct sk_buff *oskb,
-				    struct amt_tunnel_list *tunnel,
-				    bool v6)
+/* Encapsulate @skb as one Multicast Data message and send it to @tunnel.
+ * Consumes @skb and the reference to @dst, on every path.
+ */
+static void amt_send_data(struct amt_dev *amt, struct sock *sk,
+			  struct sk_buff *skb, struct amt_tunnel_list *tunnel,
+			  bool v6, struct dst_entry *dst)
 {
 	struct amt_header_mcast_data *amtmd;
-	struct sk_buff *skb;
-	struct iphdr *iph;
-	struct flowi4 fl4;
-	struct rtable *rt;
-	struct sock *sk;
-
-	sk = rcu_dereference_bh(amt->sk);
-	if (!sk)
-		return;
-
-	skb = skb_copy_expand(oskb, sizeof(*amtmd) + sizeof(*iph) +
-			      sizeof(struct udphdr), 0, GFP_ATOMIC);
-	if (!skb)
-		return;
+	int err;
 
 	/* amt_dev_xmit() pulled the Ethernet header without moving the mac
 	 * header. The tunnelled payload has no link-layer header, so the
@@ -1385,18 +1406,8 @@ static void amt_send_multicast_data(struct amt_dev *amt,
 	skb_reset_mac_header(skb);
 	skb_reset_inner_headers(skb);
 	if (udp_tunnel_handle_offloads(skb, true)) {
-		kfree_skb(skb);
-		return;
-	}
-
-	memset(&fl4, 0, sizeof(struct flowi4));
-	fl4.flowi4_oif         = amt->stream_dev->ifindex;
-	fl4.daddr              = tunnel->addr.ip4;
-	fl4.saddr              = amt->local_ip;
-	fl4.flowi4_proto       = IPPROTO_UDP;
-	rt = ip_route_output_key(amt->net, &fl4);
-	if (IS_ERR(rt)) {
-		netdev_dbg(amt->dev, "no route to %pI4\n", &tunnel->addr.ip4);
+		dst_release(dst);
+		DEV_STATS_INC(amt->dev, tx_dropped);
 		kfree_skb(skb);
 		return;
 	}
@@ -1410,17 +1421,134 @@ static void amt_send_multicast_data(struct amt_dev *amt,
 		skb_set_inner_protocol(skb, htons(ETH_P_IP));
 	else
 		skb_set_inner_protocol(skb, htons(ETH_P_IPV6));
-	udp_tunnel_xmit_skb(rt, sk, skb,
-			    fl4.saddr,
-			    fl4.daddr,
-			    AMT_TOS,
-			    ip4_dst_hoplimit(&rt->dst),
-			    0,
-			    amt->relay_port,
-			    tunnel->source_port,
-			    false,
-			    false,
-			    0);
+	err = amt_udp_xmit(amt, sk, skb, &tunnel->addr, amt->relay_port,
+			   tunnel->source_port, 0, dst);
+	if (err) {
+		DEV_STATS_INC(amt->dev, tx_dropped);
+		kfree_skb_reason(skb, SKB_DROP_REASON_IP_OUTNOROUTES);
+	}
+}
+
+/* RFC 7450 s5.3.3.6.2.1 has the relay fragment an IPv4 datagram with DF
+ * clear. Not done for one with IP options, which need ip_options_fragment(),
+ * or for a GSO skb, whose segments are not split here: those are dropped.
+ */
+static bool amt_can_frag4(const struct sk_buff *skb, bool v6, u32 tmtu)
+{
+	const struct iphdr *iph = ip_hdr(skb);
+
+	return !v6 && !skb_is_gso(skb) && iph->ihl == 5 &&
+	       !(iph->frag_off & htons(IP_DF)) &&
+	       tmtu >= sizeof(*iph) + 8;
+}
+
+/* Fragment @skb, an IPv4 datagram with DF clear, to the tunnel MTU @tmtu and
+ * send each fragment as one Multicast Data message. @skb is the caller's
+ * private copy, consumed here with the reference to @dst; each fragment is
+ * consumed by amt_send_data(), which holds a reference of its own.
+ */
+static void amt_send_frags4(struct amt_dev *amt, struct sock *sk,
+			    struct sk_buff *skb, struct amt_tunnel_list *tunnel,
+			    u32 tmtu, struct dst_entry *dst)
+{
+	unsigned int hlen = sizeof(struct iphdr);
+	struct ip_frag_state state;
+	struct sk_buff *frag;
+	int err = 0;
+
+	/* The fragments are copies, so an unfinished checksum is done first. */
+	if (skb->ip_summed == CHECKSUM_PARTIAL && skb_checksum_help(skb)) {
+		err = -EINVAL;
+		goto out;
+	}
+	/* The copy inherits oskb's cb, which is not an IPCB here. */
+	memset(IPCB(skb), 0, sizeof(*IPCB(skb)));
+	ip_frag_init(skb, hlen, amt_ip_hlen(amt) + sizeof(struct udphdr) +
+		     sizeof(struct amt_header_mcast_data), tmtu - hlen, false,
+		     &state);
+	while (state.left > 0) {
+		frag = ip_frag_next(skb, &state);
+		if (IS_ERR(frag)) {
+			err = PTR_ERR(frag);
+			break;
+		}
+		dst_hold(dst);
+		amt_send_data(amt, sk, frag, tunnel, false, dst);
+	}
+out:
+	dst_release(dst);
+	if (err) {
+		DEV_STATS_INC(amt->dev, tx_dropped);
+		kfree_skb(skb);
+	} else {
+		consume_skb(skb);
+	}
+}
+
+/* Send the relay's copy to one gateway. Over IPv6 a payload above the tunnel
+ * MTU is fragmented if it is an IPv4 datagram with DF clear. Any other is
+ * dropped and *@ptb lowered to that MTU, for amt_dev_xmit() to send one
+ * Packet Too Big after walking every tunnel.
+ */
+static void amt_send_multicast_data(struct amt_dev *amt,
+				    const struct sk_buff *oskb,
+				    struct amt_tunnel_list *tunnel,
+				    bool v6, u32 *ptb)
+{
+	struct dst_entry *dst = NULL;
+	struct sk_buff *skb;
+	bool frag = false;
+	struct sock *sk;
+	u32 tmtu = 0;
+
+	sk = rcu_dereference_bh(amt->sk);
+	if (!sk)
+		return;
+
+	if (amt_v6(amt)) {
+		dst = amt_route6(amt, sk, &amt->local_ipv6, &tunnel->addr.ip6,
+				 amt->relay_port, tunnel->source_port);
+		if (IS_ERR(dst)) {
+			netdev_dbg(amt->dev, "no route to %pI6c\n",
+				   &tunnel->addr.ip6);
+			DEV_STATS_INC(amt->dev, tx_dropped);
+			return;
+		}
+
+		/* The tunnel MTU is that of this tunnel's route, so each copy
+		 * is checked, and fragmented, on its own.
+		 */
+		tmtu = amt_tmtu(dst);
+		if (amt_tmtu_exceeded(oskb, tmtu)) {
+			if (amt_can_frag4(oskb, v6, tmtu)) {
+				frag = true;
+			} else {
+				dst_release(dst);
+				/* A Packet Too Big below IPV6_MIN_MTU is
+				 * ignored.
+				 */
+				if (tmtu >= IPV6_MIN_MTU &&
+				    (!*ptb || tmtu < *ptb))
+					*ptb = tmtu;
+				DEV_STATS_INC(amt->dev, tx_dropped);
+				return;
+			}
+		}
+	}
+
+	skb = skb_copy_expand(oskb, sizeof(struct amt_header_mcast_data) +
+			      amt_ip_hlen(amt) + sizeof(struct udphdr), 0,
+			      GFP_ATOMIC);
+	if (!skb) {
+		dst_release(dst);
+		DEV_STATS_INC(amt->dev, tx_dropped);
+		return;
+	}
+
+	if (frag)
+		amt_send_frags4(amt, sk, skb, tunnel, tmtu, dst);
+	else
+		amt_send_data(amt, sk, skb, tunnel, v6, dst);
 }
 
 /* Send a Membership Query in reply to an unauthenticated Request.
@@ -1465,7 +1593,7 @@ static bool amt_send_membership_query(struct amt_dev *amt,
 	else
 		skb_set_inner_protocol(skb, htons(ETH_P_IPV6));
 	return amt_udp_xmit(amt, sk, skb, daddr, amt->relay_port, dport,
-			    inet_dsfield_to_dscp(AMT_TOS));
+			    inet_dsfield_to_dscp(AMT_TOS), NULL);
 }
 
 static netdev_tx_t amt_dev_xmit(struct sk_buff *skb, struct net_device *dev)
@@ -1483,6 +1611,7 @@ static netdev_tx_t amt_dev_xmit(struct sk_buff *skb, struct net_device *dev)
 	struct iphdr *iph;
 	bool data = false;
 	bool v6 = false;
+	u32 ptb = 0;
 	u32 hash;
 
 	iph = ip_hdr(skb);
@@ -1507,6 +1636,9 @@ static netdev_tx_t amt_dev_xmit(struct sk_buff *skb, struct net_device *dev)
 		group.ip4 = ip_hdr(skb)->daddr;
 #if IS_ENABLED(CONFIG_IPV6)
 	} else if (iph->version == 6) {
+		bool th_set = skb_transport_header_was_set(skb);
+		int th_off = th_set ? skb_transport_offset(skb) : 0;
+
 		ip6h = ipv6_hdr(skb);
 		if (!ipv6_addr_is_multicast(&ip6h->daddr))
 			goto free;
@@ -1523,6 +1655,12 @@ static netdev_tx_t amt_dev_xmit(struct sk_buff *skb, struct net_device *dev)
 			}
 		} else {
 			data = true;
+			/* ipv6_mc_check_mld() moved the transport header just
+			 * past the fixed header; restore it, or a GSO skb's
+			 * segments look shorter than they are.
+			 */
+			if (th_set)
+				skb_set_transport_header(skb, th_off);
 		}
 		v6 = true;
 		group.ip6 = ipv6_hdr(skb)->daddr;
@@ -1576,8 +1714,10 @@ static netdev_tx_t amt_dev_xmit(struct sk_buff *skb, struct net_device *dev)
 			}
 			continue;
 found:
-			amt_send_multicast_data(amt, skb, tunnel, v6);
+			amt_send_multicast_data(amt, skb, tunnel, v6, &ptb);
 		}
+		if (ptb && v6 && amt_group6_is_ssm(&group.ip6))
+			icmpv6_ndo_send(skb, ICMPV6_PKT_TOOBIG, 0, ptb);
 	}
 
 	dev_kfree_skb(skb);

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185927;
	b=NDd+r76PLDIjC7y/TG8Dh+WcTnfXw6utJJv9DP5BcWQpYSA2Hpp8NBX4fcMHR26tIGPB
	 hcca/aTrdKMzU0ORT2EdfUq9s0IFF3Yb/9VkdVsLlWPK9ZN4bITEDaOHYS1bZAlnVkPL2
	 uCO3JTyGDiwEtMi0AlrEqh5l9KmA6ojMSfqA5P41MuSjHqiuMUqWGvBhXpn32CegqC5bH
	 svCuEIrwV2eV0RtjnrlN1NNLfI/OYMaQUhE/Zch5wXmJjo79hfVR8G4Wj6ZVrirIE3hQw
	 hFS0S9NKvtJT9MhIngXWXkgoqF5dIDzo/DYCWbxhJ+X4fsVi1tOtuHi3JcSpa4l3UwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FxdXjuxlL2FyVSZ2Fm5GMlj2Z1Q85ACuk3RvrvvDrKk=;
	b=PE3Ncm8URk+ZQWMlHllNO27dy1axKlwazqasYVPQXYoHDfgRTGldmnTrFNKcLTRbDdvt
	 FDv1z1eEADXIJp5TLduXHb7NVXbAwQxfrJlwJgEUfc1UvKPnfqIuA74PGZ+Ez96b58/zu
	 FC3+22Q16dBD9sUT7v1KA6Ka4lzCkI/6awDBPQ92r2Q9wQl10BmjAo6c9pJM0UpYUzp4H
	 SBj2pN4Ui+pZ7iQsWQs1vdH8553t3aMwWqnPutRY46kv5zdLe7AicyW3ZXo/nzZ8qxUGW
	 jt902TaA6uRE2x4yotsudzKaQdSvV6koO4gTJlHp7SKXXpAweo4JJbvjVJ2XJMpJD7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=UD+ZqEmW;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8658606A695
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 04:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8658606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=UD+ZqEmW
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385c497bf94so941912eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 20:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796185926; x=1796790726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxdXjuxlL2FyVSZ2Fm5GMlj2Z1Q85ACuk3RvrvvDrKk=;
        b=UD+ZqEmWg/1cuepr6IGXK3tgE4egjgJgtmAQWJWdTl1cUP0qQ17d8vnTmmzBLJILYa
         bBzYtJDLtMLQUUGMXtA//LwQFGeNYxSqSAuTXlWO4jkshCc9b7UElAPsrJXJQ9c1QvoW
         AYqBxqUbcQClSJhebNIcoRNy0EbDsAWP17ICPKxEY2E+1p3CeqpKiTgI5GZ8ctTmnPBC
         rji1d+a3Dt8rXg8ArO1zKTz3TiRCbdZBtu6QzUnFBMbfBOiutYlZabiUAD12pFXoBdRJ
         BCD8GQGORlks9H0UbST/o8BdJNbcD0Nihr7JSBK86wDBCc7pvqu2ZGoZxERm9gSBeYFo
         6xAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185926; x=1796790726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FxdXjuxlL2FyVSZ2Fm5GMlj2Z1Q85ACuk3RvrvvDrKk=;
        b=H3C4sD2yGvCgTz6HD6cbvYXhrWo+Pw/L0Qsn71RfqWO/ZYBE3P9BlI03CLKTED2yCe
         UmTW56+tzPN0IOtmg4k++uaMLM46u5ERkKE3GpRS06xZdnsl4uZyM/TGJ6UrkrU5gFF3
         R9h8cZ0Ij9utl3VXhwYYNJcAOEUQfcXpqPgaypMZnG2g6CW5cCsYObR3ZGuL8Kr0jR7m
         orKm77KDJamHqp8l5O67O/nlqKtz+47aS0RF5sDcDOqICm83YSZsXmv07Dk2bXYAqDOJ
         Pvl4HSr35MJoN688WvpUls9PiR9q6Mm7NU34BeJa9KIuxR+g+ThlTioUK2Z1dzwF9Del
         HROw==
X-Forwarded-Encrypted: i=1; AL+hErFbvsnzRdZD6IdT5C32tA4FASHgUfGGerbK1rLe73LbUyWnei1So20L1XVWCqcJRHfUj8clTG9fMtwil5EIH34=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PstLyItP60u6Sd4uwdaKjdPO3DAA+1cL28Oaa0Xo5qyKNvNzi
	uwchb2w+12d6ThEfuDtTv4FiLiTRgyxPAASg/0P836VXhuQDO4HHTM6m6iCewS4aFkQ=
X-Gm-Gg: AZFdTZcDimJ4RKINCs+xPRpIC2Lyrhvetd2RNF3nlqK+7132vVUhH9NOmqizNBoe93G
	e4SmxGvIhGYkxcSA2/j5pNOR1fxGqCcAx4/dPnndjUTgw3P1Ke3iN3pK/VFeJVGpAcAjfg35ZAp
	BdiNEWkRHcBap+1oKnp8G4cec+KMa5spZb/sqINtscL99ZiuPRIHhaSyxNuIbveEfzhkdT/H87P
	Fhc6dEY67Gg8B+AJtvmqUUkRgTIpdNFehWL5ylCb/7UYGdGcRJynfAK3xpYEgv2Rwl6DqimpR+o
	hg9hpTGpW+ctUg8gXQBKWgmdoF5gLUEtT0DJo3GzAKjI26FbbG0lNrwgZ0BxqIbwMd4POa2dXpS
	+MyrDaRbSLTa7XUyhn978wqadvptvnhpWxEjVVhL+k+ESiwDX3jHlfKdxSaj04MYN0WiVRsuENQ
	5m2XnZv6XdWhD6BRVs6nPEntGnki0xHwTfd83Yv8x22qGlQ4eD63XzElwAWldETKD2U6x9x8tBL
	kM10m0oQYZxWfNlPAi6m91PDmFFdKX06mqins+rzeWMfMJ8x3QwdSpGWgNTJIY8rw69ncQpUWYH
	ERsBPO763nBrOAhm5siOB46CMVhEtfTuKzfuwMH9yCR9kagg3jdmRVS4zBK5zRoAJ7CRIMhQSG6
	/BHJvuaFI4ZKKrH/sI9a+Eypm3MY=
X-Received: by 2002:a05:7301:1402:b0:386:119b:731c with SMTP id 5a478bee46e88-386119b9d83mr43403309eec.35.1796185926016;
        Tue, 01 Dec 2026 20:32:06 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm54632028eec.2.2026.12.01.20.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:32:05 -0800 (PST)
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
Subject: [PATCH net-next v6 02/12] amt: send the Relay Advertisement over IPv6
Date: Wed,  2 Dec 2026 04:31:50 +0000
Message-ID: <20261202043200.286260-3-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202043200.286260-1-omar@blockcast.net>
References: <20261202043200.286260-1-omar@blockcast.net>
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

A relay on an IPv6 outer transport must answer a Discovery with the
24-byte IPv6 form of the Relay Advertisement: a gateway tells the two
forms apart by the datagram length (RFC 7450 s5.1.2.5), and the relay
must use the family of the Discovery (s5.3.3.2).

Add struct amt_header_advertisement_v6 and amt_send_advertisement_v6(),
which sends it with a new amt_send_ctrl_v6(). The helper routes with
amt_route6(), which the later IPv6 senders share, and sends with
udp_tunnel6_xmit_skb(), which fills in the UDP checksum RFC 8200 s8.1
makes mandatory. Like the IPv4 senders it uses TC_PRIO_CONTROL and
AMT_TOS and passes no netdev, so control traffic stays out of the tunnel
stats. A drop after the hand-off to IPv6 output is therefore not counted
in tx_errors, which the IPv4 senders do for an ip_local_out() error.

The Advertisement is sent to the Discovery's source from its destination
(s5.1.2, s5.3.3.2), which may be an anycast or secondary address: a
gateway accepts only an Advertisement from the address it sent the
Discovery to. The relay address in the message stays local_ipv6. A
Discovery sent to a multicast group the socket receives, such as
ff02::1, or from ::, is not answered, as a multicast address cannot be a
source (RFC 4291 s2.7).

The IPv4 Advertisement is still sent from local_ip; changing that is a
fix of its own for net.

amt_v6() is still false for every device, so there is no functional
change.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 102 ++++++++++++++++++++++++++++++++++++++++++++++
 include/net/amt.h |  20 +++++++++
 2 files changed, 122 insertions(+)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 2f1b9cd04..e3c69ebf7 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -706,6 +706,74 @@ static void __amt_update_relay_status(struct amt_tunnel_list *tunnel,
 	tunnel->status = status;
 }
 
+static struct dst_entry *amt_route6(struct amt_dev *amt, struct sock *sk,
+				    const struct in6_addr *saddr,
+				    const struct in6_addr *daddr,
+				    __be16 sport, __be16 dport)
+{
+	struct flowi6 fl6;
+
+	memset(&fl6, 0, sizeof(fl6));
+	fl6.flowi6_oif		= amt->stream_dev->ifindex;
+	fl6.flowi6_proto	= IPPROTO_UDP;
+	fl6.daddr		= *daddr;
+	fl6.saddr		= *saddr;
+	fl6.fl6_dport		= dport;
+	fl6.fl6_sport		= sport;
+	/* Route on AMT_TOS too, for a policy rule that matches the DSCP. */
+	fl6.flowlabel		= ip6_make_flowinfo(AMT_TOS, 0);
+
+	return ip6_dst_lookup_flow(amt->net, sk, &fl6, NULL);
+}
+
+/* Send a control message from @saddr; returns 0 once handed to IPv6. */
+static int amt_send_ctrl_v6(struct amt_dev *amt, const struct in6_addr *saddr,
+			    const struct in6_addr *daddr,
+			    __be16 sport, __be16 dport,
+			    const void *msg, unsigned int len)
+{
+	struct dst_entry *dst;
+	struct sk_buff *skb;
+	struct sock *sk;
+	int hlen, err;
+
+	rcu_read_lock();
+	sk = rcu_dereference(amt->sk);
+	if (!sk || !netif_running(amt->stream_dev) ||
+	    !netif_running(amt->dev)) {
+		err = -ENETDOWN;
+		goto out;
+	}
+
+	dst = amt_route6(amt, sk, saddr, daddr, sport, dport);
+	if (IS_ERR(dst)) {
+		DEV_STATS_INC(amt->dev, tx_errors);
+		err = PTR_ERR(dst);
+		goto out;
+	}
+
+	hlen = LL_RESERVED_SPACE(amt->dev) + sizeof(struct ipv6hdr) +
+	       sizeof(struct udphdr);
+	skb = netdev_alloc_skb_ip_align(amt->dev, hlen + len +
+					amt->dev->needed_tailroom);
+	if (!skb) {
+		dst_release(dst);
+		DEV_STATS_INC(amt->dev, tx_errors);
+		err = -ENOMEM;
+		goto out;
+	}
+
+	skb_reserve(skb, hlen);
+	skb_put_data(skb, msg, len);
+	skb->priority = TC_PRIO_CONTROL;
+	udp_tunnel6_xmit_skb(dst, sk, skb, NULL, saddr, daddr, AMT_TOS,
+			     ip6_dst_hoplimit(dst), 0, sport, dport, false, 0);
+	err = 0;
+out:
+	rcu_read_unlock();
+	return err;
+}
+
 static void amt_send_discovery(struct amt_dev *amt)
 {
 	struct amt_header_discovery *amtd;
@@ -3008,6 +3076,21 @@ out:
 	rcu_read_unlock();
 }
 
+static void amt_send_advertisement_v6(struct amt_dev *amt, __be32 nonce,
+				      const struct in6_addr *saddr,
+				      const struct in6_addr *daddr,
+				      __be16 dport)
+{
+	struct amt_header_advertisement_v6 amta = {
+		.type	= AMT_MSG_ADVERTISEMENT,
+		.nonce	= nonce,
+		.ip6	= amt->local_ipv6,
+	};
+
+	amt_send_ctrl_v6(amt, saddr, daddr, amt->relay_port, dport,
+			 &amta, sizeof(amta));
+}
+
 static bool amt_discovery_handler(struct amt_dev *amt, struct sk_buff *skb)
 {
 	struct amt_header_discovery *amtd;
@@ -3024,6 +3107,25 @@ static bool amt_discovery_handler(struct amt_dev *amt, struct sk_buff *skb)
 	if (amtd->reserved || amtd->version)
 		return true;
 
+	/* The form follows the Discovery's family (RFC 7450 s5.3.3.2), and the
+	 * source is the address it was sent to, perhaps an anycast one.
+	 */
+	if (amt_v6(amt)) {
+		struct in6_addr saddr = ipv6_hdr(skb)->saddr;
+		struct in6_addr daddr = ipv6_hdr(skb)->daddr;
+
+		/* No answer to a Discovery sent to a group, as a multicast
+		 * address cannot be a source (RFC 4291 s2.7), or from ::.
+		 */
+		if (ipv6_addr_is_multicast(&daddr) ||
+		    ipv6_addr_any(&saddr))
+			return true;
+
+		amt_send_advertisement_v6(amt, amtd->nonce, &daddr, &saddr,
+					  udph->source);
+		return false;
+	}
+
 	amt_send_advertisement(amt, amtd->nonce, iph->saddr, udph->source);
 
 	return false;
diff --git a/include/net/amt.h b/include/net/amt.h
index ca35782f8..4c096590d 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -133,6 +133,26 @@ struct amt_header_advertisement {
 	__be32	ip4;
 } __packed;
 
+/* The IPv6 form of the Relay Advertisement: the same header and nonce, then
+ * a 16-byte relay address. A gateway tells the forms apart by the datagram
+ * length (RFC 7450 s5.1.2.5).
+ */
+struct amt_header_advertisement_v6 {
+#if defined(__LITTLE_ENDIAN_BITFIELD)
+	u32	type:4,
+		version:4,
+		reserved:24;
+#elif defined(__BIG_ENDIAN_BITFIELD)
+	u32	version:4,
+		type:4,
+		reserved:24;
+#else
+#error  "Please fix <asm/byteorder.h>"
+#endif
+	__be32		nonce;
+	struct in6_addr	ip6;
+} __packed;
+
 struct amt_header_request {
 #if defined(__LITTLE_ENDIAN_BITFIELD)
 	u32	type:4,

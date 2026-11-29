Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924018;
	b=iBk6FSw1l4682jZHo9UbWyhuYISg7cIbE1zqYNgEOthYNFiRkXIvHi9hLxEg9HMVZR89
	 2pQlYv0VTP1+QM9sYbRf5KrbDGpRquE6/6BtD0epjIb5lT7MCPVl1kkkANI/MAvxSxRyQ
	 YlCDyt9q58msPVteejHPo6Q3LhZYuaGTEMCQcaDbKtWsAxZm5ejDQsI9La7Qt3Oh8aWCo
	 G4fAhqxg36AaiFd7IJH1ctj5STTkBZwNCX3nc2SC4gFkQTSNv07BozG1Q9XlpTq8Af04E
	 lMQPWDTifRI16U9cg7RGHzXu5LJUP9UaENLoUSZSk1V+SPu+qvw9U/aYJnbheuLRC/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DChxuWi1QfV4n8QP1UzjQQITjBXMyISv+4oZQzrmx/Y=;
	b=ry4/W47mLWsB+y5G5T866ssCCnZoe11svlgjTexL1o5kiesKW4H6NHk/3d2BxxRI4zaH
	 1haBkFDm/ny0SNW1FJblwV1ba5eSNBM/DtBqiZY8wYM0JgCW2vy8FLb/38jCTNF74Smw0
	 v4U9/ycWhIG66sgEdYYtXSvf9lnFp/BE9utNOrectKBwDg/uTJwGBFuGNTuGYKuLlo34X
	 XGxXFE+IZxAhl6g3lWs7Dd5AVNrvnmlxNur5dMGAK2iR9O23MW+2DeAY+HKi6ULSZx7OO
	 1m9/Fg+ITsxB34uNmvTgY6t62UnoDqsie8wds1SRyLf52ttR/7vEqx3KuNWHFXG3KaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=lnEMYB79;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27E7606A333
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 03:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B27E7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=lnEMYB79
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5adf7eacdso48966c88.1
        for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 19:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1795924017; x=1796528817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DChxuWi1QfV4n8QP1UzjQQITjBXMyISv+4oZQzrmx/Y=;
        b=lnEMYB79u1Qc/dGP1+WL8KhzZajlm1CSrv/yBlJyijK+QQY1itqZejqao5NTcVoEwC
         brhrv2+b/s4UoyWwyXUkgK9vuJlN2H38z99Up5L7IksHmi9Z9iQdJBMMQZLAETqJTn7E
         7ZnL/VspuK0WdSowyxYx0Ia6SlpCHUuMpsyr99+Mra1tKUZMVqaef3j456woMt3u9GbB
         Z6j3k5ks8EQ0v3a5EAJG4ykpxS9QIOsGaacNV9cj8QlMTSbRQHRdkRZg4zh9NWo3uQvF
         m8YL1/ronotmZL5cBZwyMwRfDdcz+EuoU8mK7soCOwo4x4zeYQA2uY2iGN1z/ZtmURZB
         h4TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924017; x=1796528817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DChxuWi1QfV4n8QP1UzjQQITjBXMyISv+4oZQzrmx/Y=;
        b=BkT4vEz51urVYusDPd3VRY38bCJ2uT1etbtt94hA0h3PYt0TKPmYLVVsrIAbAnjPrw
         qUSskfBpKv9SDQBIY85HiRcWr6njgATcOYsl/VjY9ZD4exmo88CfO0E6GXnIx3MAbULA
         xjdNOGj6QW9FBRd0EVqcuoDYqq7LLkYuhw4ARYujjzZ6U9NlGvySVC3jtFjoQIEHEDRR
         Ru49AZe/yBQxQUHFVRqHVy65dToszArqnNpv9NjMqW+wPDnpUSeoExSK2gdqT8dUDx8B
         4vvG7PSbEMhXuqlZPyVOMHujSaY3q++SkkBHs4tamtKwxoM92B9scG2s0segfMPBVq/9
         XcCQ==
X-Forwarded-Encrypted: i=1; AL+hErEw9SRb3VmmJ2dbqw/M1YyQHbEwEqt9feuXnC58L1fY/fNJ9ZWtZBPnIE62j9HF97aM5/QoQ2r+A9j2TJpvkT0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jHYqUT5U4iIU2jWw3EXbEuhVFLT6aWzbkwGIwSg/c2knfxPTh
	r49Q6K6jwszr5TeSmBocc2Llohbcck+JhTtxCPm8M7lHNXbyXGooVgsRUtN+mpQQx1w=
X-Gm-Gg: AZFdTZd26bt6hd0N0tPSai+wNoQ0oO9gYGek0UqoDHwqn0iiA1EMBAHQSRM/Cu9girC
	8tPcshPuD3RQCo+exRU7W3YCn203jSM4L4mR90+Ss3gsCJ1GmZidtnPg0t2+eb7bzk4c25rbCca
	SHEVNdhVi11OIdBGCiHDJDLrTUe7kXGFndxmIohs2YTjTZ73ReKf6q927qFwCtDEbfI8ltMt7Zu
	rEEA31K/woP80BF66GhDAHEDNqg/LO8vHW6N2dGUbIygkjChRGFLrV7Lu76cwY1S/059kDOQ+Uq
	BChrXcXGSYpuva8GhrLj1E+kM5H1kcb3Eb8sul8OdHWLI6kJmTIwO+wiIRY/XF2uFvamVtszIjB
	KrO8sOBBwnApopInLmfGNyVPqLB72BqZPrkP+/PpCPF4+brcwh4CEzUx/uQnfwWrZeFdq52DXMk
	w0tDaqBw3/1cAwek6gpa7mgMofAXHHHAXtTOaOGhmo1gYrQGM+2pRPrcHakoImSgLRBJCmWUKb7
	x3tWdB8Uot4mJBoymuHB/5gxW4nW3cfaKrQ++ihVZ1CBwCEFqAP/uq2z2g3bJQLKSpPaQtWeDrC
	cIzeTJECi+evGoeeyA3vQPg7OGi7/zDOW3mVKIN7LLHJCHrRfk7XEiJn3ax4ENOB6DzZ7k+0Hpl
	PKV2F5x9jZQecoeNEr1WB18/qj5s=
X-Received: by 2002:a05:701b:260e:b0:1a9:c52f:655c with SMTP id a92af1059eb24-1b556900476mr32492820c88.36.1795924016803;
        Sat, 28 Nov 2026 19:46:56 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm61119077c88.4.2026.11.28.19.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:46:55 -0800 (PST)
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
Subject: [PATCH net-next v4 01/12] amt: create an AF_INET6 encapsulation socket for an IPv6 outer address
Date: Sun, 29 Nov 2026 03:46:41 +0000
Message-ID: <20261129034652.1853485-2-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129034652.1853485-1-omar@blockcast.net>
References: <20261129034652.1853485-1-omar@blockcast.net>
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

The amt device binds one AF_INET UDP socket on the relay port, so a
relay and its gateways can only talk AMT over IPv4. RFC 7450 defines
the protocol over either IP version: the Relay Advertisement carries
an IPv4 or an IPv6 relay address, and s5.2 selects the form from the
IP version of the outer header, so an IPv6-only access network needs
an IPv6 outer transport to reach the relay at all.

Add the outer IPv6 local address to struct amt_dev, and amt_v6(),
which reports the device's outer family from it. amt_create_sock()
binds an AF_INET6 socket for an IPv6 device. The socket sends and
verifies the UDP checksum, which RFC 8200 s8.1 makes mandatory over
IPv6, and it is V6ONLY, so that it does not also claim the IPv4
wildcard port, which an IPv4 amt device in the same netns may hold.

The socket is also bound to the underlying link, IFLA_AMT_LINK. The
IPv4 paths pass that link as the output interface, and an IPv4 route
lookup then only uses routes through it. An IPv6 lookup that has a
source address, as every AMT send does, treats the output interface as
a preference unless the socket is bound to a device, so without the
binding the outer IPv6 traffic could leave through another link while
the device's MTU and headroom are derived from this one. The binding
also keeps packets that arrive on other links away from the socket. A
link-local address is unique only on its link, and relay tunnels are
keyed on the gateway's address, so two gateways on different links
with the same link-local address would otherwise share a tunnel, and
the replies would go out the wrong link.

The new socket also hands ICMPv6 errors to amt_err_lookup(). This relies
on amt_parse_type() pulling the AMT header behind the transport header,
as "amt: pull the AMT header behind the transport header in
amt_parse_type()" in net makes it do, since on the error path skb->data
points at the quoted IPv6 header.

Nothing sets local_ipv6 yet. The netlink attribute that does is added
at the end of this series, once every path can use it, so there is no
functional change here.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 36 ++++++++++++++++++++++++++++++------
 include/net/amt.h |  2 ++
 2 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index b145ed3ca..3f3205d2d 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -90,6 +90,14 @@ static struct in6_addr mld2_all_node = MLD2_ALL_NODE_INIT;
 static struct mld2_grec mldv2_zero_grec;
 #endif
 
+/* The outer transport family is fixed when the link is created: an IPv6
+ * local address selects IPv6, otherwise the device runs over IPv4.
+ */
+static bool amt_v6(const struct amt_dev *amt)
+{
+	return IS_ENABLED(CONFIG_IPV6) && !ipv6_addr_any(&amt->local_ipv6);
+}
+
 static void __amt_source_gc_work(void)
 {
 	struct amt_source_node *snode;
@@ -3310,19 +3318,35 @@ drop:
 	return 0;
 }
 
-static struct sock *amt_create_sock(struct net *net, __be16 port)
+static struct sock *amt_create_sock(const struct amt_dev *amt)
 {
 	struct udp_port_cfg udp_conf;
 	struct socket *sock;
 	int err;
 
 	memset(&udp_conf, 0, sizeof(udp_conf));
-	udp_conf.family = AF_INET;
-	udp_conf.local_ip.s_addr = htonl(INADDR_ANY);
+	if (amt_v6(amt)) {
+		/* Bound to :: by the memset, and to the underlying link: a
+		 * bound socket makes every IPv6 route lookup strict about
+		 * the output interface, as the IPv4 lookup is, and receives
+		 * from that link only, where a link-local peer is unique.
+		 * V6ONLY keeps the socket off the IPv4 wildcard, so an IPv4
+		 * amt device can use the same port in the netns. The UDP
+		 * checksum is mandatory over IPv6.
+		 */
+		udp_conf.family = AF_INET6;
+		udp_conf.bind_ifindex = amt->stream_dev->ifindex;
+		udp_conf.use_udp6_tx_checksums = true;
+		udp_conf.use_udp6_rx_checksums = true;
+		udp_conf.ipv6_v6only = true;
+	} else {
+		udp_conf.family = AF_INET;
+		udp_conf.local_ip.s_addr = htonl(INADDR_ANY);
+	}
 
-	udp_conf.local_udp_port = port;
+	udp_conf.local_udp_port = amt->relay_port;
 
-	err = udp_sock_create(net, &udp_conf, &sock);
+	err = udp_sock_create(amt->net, &udp_conf, &sock);
 	if (err < 0)
 		return ERR_PTR(err);
 
@@ -3334,7 +3358,7 @@ static int amt_socket_create(struct amt_dev *amt)
 	struct udp_tunnel_sock_cfg tunnel_cfg;
 	struct sock *sk;
 
-	sk = amt_create_sock(amt->net, amt->relay_port);
+	sk = amt_create_sock(amt);
 	if (IS_ERR(sk))
 		return PTR_ERR(sk);
 
diff --git a/include/net/amt.h b/include/net/amt.h
index 9ba097127..ca35782f8 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -361,6 +361,8 @@ struct amt_dev {
 	__be16			gw_port;
 	/* Outer local ip */
 	__be32			local_ip;
+	/* Outer local IPv6 address, :: unless the outer transport is IPv6 */
+	struct in6_addr		local_ipv6;
 	/* Outer remote ip */
 	__be32			remote_ip;
 	/* Outer discovery ip */

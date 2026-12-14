Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291301;
	b=Is8VLcjXzfCQHtd6aBVp7b9TAs9UGQC2e56Yc9mHmsOJi/iGHK8TTDLqlAPhHAjhi02e
	 bEfOJ3swfV/6+Oc3xqbrCO3Q6YUNpvh4oXyJr0G90anFC1UL9FW4q6T2QUoar+uE38LBh
	 HUgvZJ2TJz5Jp7Fxfj9SVBavEKD/S/dD0gqrs7ZLlBqpNRKJiZN8yBrQnjaKyOc1uxOpx
	 qqK3otJtEMNB9FxQhMtye+tDQRMXwQnFDbeYwH9HGZF4W8DqsxC6FJOAteaOO2y0HuUO9
	 8dZL9iyXM3kFZv6j3ToRWlDgu25HlnWNaJHgcmnBVRqH0QTLb17ZCgMsZWlceqqjkzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L/3huCz5WlK3O0K4pmtEkJXyDPSUOT7DV5Pd8O8fS/k=;
	b=QFFeonD4E+15zS5o4U+JXnLV0LBKjz+kjs0WR+ncJioYo+ctmOYgYvV+SABiw6pD9rS8
	 6WC9Pgo3GkLoSbPaGt0Kiacam7s2th8L2p+/TQmbG6KXRyW84+7OXxgVkFaxCrTilfwmJ
	 9NT25HItG4MVNSi5ufkjT4TsnAhU2UvkNABnCGdS22HqI1jbntXDkeUku/CQEah4Lsva9
	 DwDD7sNKhG7MdRq5d1puthg3ykrn/mQruSAh/nApJfLp23eZ/opBumRkVfO/KmH0qyZGQ
	 NjnqTEXge+K3rCInP/Ko+0QFYTcVKT1sne9rgDiaYUODY1Hs9GXQQ8y7RsmoHPKFc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="OzWZDR/h";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56156606A32E
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56156606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=OzWZDR/h
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a18d15c4cso124016eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291300; x=1797896100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L/3huCz5WlK3O0K4pmtEkJXyDPSUOT7DV5Pd8O8fS/k=;
        b=OzWZDR/hUvTbCJ8/dGyTGcwLoVePLsZ3VPVysI/2fUnFqeXnaZUvrRjRE/ctwcbWAb
         S+M9m7gjKOj8ZcGoItLScWO4BsAABtAJ5IaIcwwpAAf1QK+Su11Ic7VdO7QQCxtb3zN0
         9JYobVc3teA7UwXZoSPYrMyaad8NiLwgISBXjAB+xdM/2PUg1jRoa1XTdNebpcQioTge
         ajAsYNobHPDeSYZ17lYIq4AJphcmOHtF6t/1/tiNxBN2ZDRk/g0C4l/w1VBaxjQKW66j
         Mrkkr78JuQfAb94+9EAI/58tXsIKYpKZD7LCtjWOZdqEmxUi7jAKZkGfao3MVk2Ya5TI
         EbCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291300; x=1797896100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L/3huCz5WlK3O0K4pmtEkJXyDPSUOT7DV5Pd8O8fS/k=;
        b=ufMof4RRNH8ssgXh3uS4UppUsFuRxhdSelm8ltw4In6EGaZo1xzl6f0aDSAaz2r+iX
         FVSMocTXej6FadL4PagwvrOSlEqpGxDuYDIfvtbfjsy4WQJD5o8QYbA7VL4mV2ge35jw
         l1sDWOepU3CgTAIm11S663rhHnSzyYbx+B+Y6iEuyIGEptFoWIhWBanEekfZm4z90SfQ
         MUsPcSgKjDTEeQ63Md+OtwSspH6NEB5hLvWyQSbZfNdRVwI9o2wgZ6vBLNfoenREJCLV
         ukKivedbgTjYCkmbARJQIYitY8bns+o8jnbeb5jQHNG07jkCDDTqo4yzXTtZd0aOiFQc
         RZYA==
X-Forwarded-Encrypted: i=1; AL+hErEthL6jIqDb+L9iBmfcy5tR4CFVEDRmo+MAehB2Uo+6Y33j3WxvCcYpShCH+VP9PbknpxyKJiOjJPux7ZkfpjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrmMFtAK7v3Z5riwEK6HHn2a5thI3HuGiqVeEXRXQ+XPfd8fKy
	mohHtP4E/uLBGYhr65fjwO2BDzZmxWHmtqH4X4k/Tlydhk8CiVbBMOLcdfbvkzmZmUs=
X-Gm-Gg: AZFdTZf0vhLOYnnXC9/gaaGJEXo5f4Yz0sXeOuC4ZdutR1bekkiwEMlRzybORs+79di
	qk2JRLsiyFeN06DLZP9SuX4OHqlUtHeVanIj3/1Rh1zVlMYae9nOx6OHnIi21UOzCfjOzFKvYvF
	9V81JSgp8qkoGyCzlQmkKHKop54LSYuuvHlfSAPqjqS1J0VMLS5MejyJOJxuhaePAEVMhvxV3AB
	ht/H+YwDd2/bwX5LEgVwdBkljpyO9xGl+IDw8/7Kyd6K89nFfqxyRF4eM44Cw+wmWXssuAzYqC3
	2xbd997jPQckD/fjwJ/YV3ZoIZqgLBKBGkmIgzoDCJOXzhAu8245VNtcs3LfkG9n/WHznFJYcZ8
	HDrsjdnUt3kSgj9a2sbBQkFmMvNLlGibEiooeLbxJ5IOf6vGWYcKEQTBAo56amUWMLP7Ff6wapW
	9Qyzi5TeMC15cFzyQrZ4USa73ua4a6+jYLonSikFrPlxDpzPK/HVjx9+DaMMmhVYHE1zm9ybiRz
	xqw8ZxpBiIDDOJjZ8XYVm2Xb/GoPnUqpFZzbPsfV5dbN6eRNB4Xbvh8kXyHWRrnqcUx+tNC4//j
	DRmPSPZsQvtviEbOc+4juGyxe2LGkIaN9KWbVi4fyYQa2HHJfwVPubVx6/84ig0KrcpCJ/MGf2a
	jZ3eX1qoUFqGOA2hedpZrtb5lJUs=
X-Received: by 2002:a05:7300:8c2b:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a4081f75emr414285eec.2.1797291300287;
        Mon, 14 Dec 2026 15:35:00 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:34:59 -0800 (PST)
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
Subject: [PATCH net-next v7 01/12] amt: create an AF_INET6 encapsulation socket for an IPv6 outer address
Date: Mon, 14 Dec 2026 23:34:43 +0000
Message-ID: <20261214233455.666983-2-omar@blockcast.net>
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

The amt device binds one AF_INET UDP socket, so a relay and its gateways
can only talk AMT over IPv4. RFC 7450 allows either: the Relay
Advertisement carries an IPv4 or an IPv6 relay address (s5.1.2.5), and a
relay must answer a Discovery received over IPv6 with the IPv6 form
(s5.3.3.2).

Add the outer IPv6 local address to struct amt_dev, and amt_v6(), which
reports the outer family from it. For an IPv6 device amt_create_sock()
binds an AF_INET6 socket that is V6ONLY, so that it does not claim the
IPv4 wildcard port, and that sends and verifies the UDP checksum (RFC
8200 s8.1).

The socket is also bound to IFLA_AMT_LINK. An IPv6 route lookup with a
source address treats the output interface only as a preference, so
without the binding the outer traffic could leave through another link,
and two gateways with the same link-local address on different links
would share a tunnel.

ICMPv6 errors go to amt_err_lookup(), which relies on amt_parse_type()
pulling the AMT header behind the transport header, as "amt: pull the
AMT header behind the transport header in amt_parse_type()" in net does.

Nothing sets local_ipv6 yet, so there is no functional change.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 34 ++++++++++++++++++++++++++++------
 include/net/amt.h |  2 ++
 2 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index b145ed3ca..2f1b9cd04 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -90,6 +90,12 @@ static struct in6_addr mld2_all_node = MLD2_ALL_NODE_INIT;
 static struct mld2_grec mldv2_zero_grec;
 #endif
 
+/* An IPv6 local address selects an IPv6 outer transport. */
+static bool amt_v6(const struct amt_dev *amt)
+{
+	return IS_ENABLED(CONFIG_IPV6) && !ipv6_addr_any(&amt->local_ipv6);
+}
+
 static void __amt_source_gc_work(void)
 {
 	struct amt_source_node *snode;
@@ -3310,19 +3316,35 @@ drop:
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
+		/* Bound to :: and to the underlying link: that makes route
+		 * lookups strict about the output interface and receives from
+		 * that link only, where a link-local peer is unique. V6ONLY
+		 * leaves the IPv4 wildcard port to an IPv4 amt device. The UDP
+		 * checksum is always sent (RFC 8200 s8.1); a gateway also
+		 * accepts a zero one on Multicast Data (RFC 7450 s5.2.3.3), and
+		 * amt_rcv() drops it on other messages.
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
 
@@ -3334,7 +3356,7 @@ static int amt_socket_create(struct amt_dev *amt)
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

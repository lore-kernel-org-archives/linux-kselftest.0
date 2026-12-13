Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797193211;
	b=ZGyPbOc4Sj4d2VtCopYWZJ5gJCAVReq0twKMr+dmZxiJfmVtXUF4eLCMbnjhvXYK4tEj
	 ACZHsEfJxHGAueLQVlFwf2F/zy97G+gHNd4eYg7dbUoQXbMXl+VDXD3Wh9hiswn/5GJmf
	 OFXJg2pR1COwWbkPmnUctFilVrVOD2+3mpmwpvqysM1v1y319wSlPM8XJKe7r9itA2Eau
	 rzjoFH2tRoejNC8lM3Y5hW9pogG4ddMgSS3c1Fcborh4WguJUHz3LcKX/AYo6bs3LMEae
	 /+dKe8KRoWzJ4nIJYI8BHVNvCFyVAzJxwK5F33hf+7DsSXf1SoQTbCLZNK/JIGsWGaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193211;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iY1qzxukmledWJ4A6BRP/Zn85p8yawVB3mmstGM2pp4=;
	b=UpWniYiLeDlWyd5nUTPFzYli3sGNnRCR5+wmQaLgA5oh4hHCVdSJ6Fny4DlWzJgm94BL
	 5PHPdP0ObpJTRGdH5rLwswTNXQlmSuSyuCm+RmzaOl6DGHzhPJY3+HBqo4Hq4vmHeGcIi
	 bepeQGcguXLE6Vi2ilZC7bV49hiHBXgr1QIOP3Od3pZPFsW+m0H4MeJCwcIWP2SIlCuyc
	 w+UKJGj0tSbsvhiY1UdI1ut8RMnQ8G3j0Tvh4HFxblPoKG5bgIJVT8RUZGm5nkJoE2W8J
	 5sOqvXh0pKhIkMK5mZiVBA4I4AVlFBZXFztNUAymRuFezOdu6HfQNkx0XWoajS2wyag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BI9vHbho;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F92606A32D;
	Sun, 13 Dec 2026 20:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BI9vHbho
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797193210;
	b=VCZAvar5jNjAtUjPhP1xC0/L7N0WrcY0E36CMSBxIzahh/da1lgkbytk3nZxxiaX1+y2
	 vD2ezhL7Fbao899+i2pDwSjI3kMYY5rbg2yt11PR3CiwC6d33FMSMm5dFPDwPawf1OHG3
	 PEs/izBsx0MglEZKgyOWswZJhyleHy23t2Tn75ymUj1gdNJzpGi9zKYaX4WZ76U5ihZxx
	 /FPGQJ8uRcMq1RV8YE0dUmtiEjdgPSsJpkCFnuquTUkLz6N1tbNmTT7IhADakPL+uSiat
	 teQadLevZihsWDBTSzo0HnlhBw0k2Js/Tt5aK6Jrum8+xY4hfiVPDBkX8JY5kPsa/ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797193210;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iY1qzxukmledWJ4A6BRP/Zn85p8yawVB3mmstGM2pp4=;
	b=YIIKdAFv8NXXYEH78b8uAJTt/v/FecYUEPU2kYj89VDH2DM1wrNNrZSSEmQhRVt8VyVn
	 2PiJygjBdMfRQojxrJmqr8bqn/ep/1Wdo5vQm96MbEb22dk69Zn5LSTdcTPXVhX3NfbZ7
	 0JPcALeJY3/szOuQswb9aqnIMZ8F8BgBEy7rkCPrmi65F5f9z3UhIokvGQPxwdidGo3Sb
	 Ntaru8/6vmKQqGdXraAUTv8Ph00HN0MLuRNfkzWqfxFH78IEF4Et9JKT5rKkcf11e8Ygq
	 yi6zzkgygG54pP+IS5Vtr2dgCBU1VjzAUi0QHKbo+llU294bl9ZpBzzFg/J/XV7P4ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 40B011F00936;
	Sun, 13 Dec 2026 20:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193210;
	bh=iY1qzxukmledWJ4A6BRP/Zn85p8yawVB3mmstGM2pp4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BI9vHbhoqiYdElIUy4D/1dO/yY+u1qnysp4lf8/jodDBeo39lvcbytsvxP8QGAtj2
	 94BcIeHciUKRhQFg0IjY4kx7u6wzRsrisDlKY0GqL6Ackugsi7VFnY5l88pDZdCV6J
	 Z2HIFtqkSILN8J48iZE4cDG+ivT/B+5S0tedNyzbE7BMPw20ow+eoxNhP/P4msnUt6
	 7HdyvreUFbkOQ+h+PSNtRYCnFR8fl0XR8zQpyEvK+KaH4eP7T65h6atOHJlUZnLvr/
	 H80X3eHIPKie8liDiacb3/X9VgWQQ7DaOenvahXjrFeSngyZclUlGGwk2CAO6PunZW
	 z0vgM7LMVdk3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BAA9C53694;
	Sun, 13 Dec 2026 20:20:09 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Date: Sun, 13 Dec 2026 21:20:03 +0100
Subject: [PATCH net-next 1/2] ip_tunnel: add a dst cache to the ip6
 lwtunnel state
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-vj_ip6_tun_dst_cache_v1-v1-1-46cc060776f6@free.fr>
References: <20261213-vj_ip6_tun_dst_cache_v1-v1-0-46cc060776f6@free.fr>
In-Reply-To: <20261213-vj_ip6_tun_dst_cache_v1-v1-0-46cc060776f6@free.fr>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797193208; l=3752;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=fx+UqTzamOQwQmb2SF2/+7gDDoZqvB/Rrh9AgeIGv5Q=;
 b=zhAuAtMSdwhhoQ6ZYcqRj8Zs+g2BOgpWTbkv8TdExDjThYU0pagD5X4jemPtwEZNee4IpawZQ
 AlRmF41q5LACYWoJBPGGlPUCnULF0SySFxJkHFmPRScltqu1asjH6iW
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
Reply-To: vjardin@free.fr
Content-Transfer-Encoding: 7bit

From: Vincent Jardin <vjardin@free.fr>

The state of "encap ip" has a dst cache since commit 3d25eabbbf67
("ip_tunnel: Add dst_cache support in lwtunnel_state of ip tunnel").

ip6_tun_build_state() does not initialize the one of "encap ip6":
dst_cache_get_ip6() returns NULL and dst_cache_set_ip6() keeps nothing.
A UDP tunnel in metadata mode (vxlan, geneve, bareudp) then calls
ip6_dst_lookup_flow() for each packet to an IPv6 remote !

It'll improve performance. Currrent, thec ost of the route to the
remote, for each packet is: O(R + L + A), where:
  R: the IPv6 policy rules before the one that gives the route

  L: the bits of the address that the walk of a FIB table tests

  A: the addresses of the L3 domain, among which a source address is
     chosen when neither the state nor the route gives one

Thanks to the cache, it becomes O(1): a per-CPU pointer and the check
that its route is valid

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
 net/ipv4/ip_tunnel_core.c |  9 +++++++++
 net/ipv6/ip6_udp_tunnel.c | 28 +++++++++++++++++++++++++++-
 2 files changed, 36 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/ip_tunnel_core.c b/net/ipv4/ip_tunnel_core.c
index 6c2855adff28..b82ac3481fa9 100644
--- a/net/ipv4/ip_tunnel_core.c
+++ b/net/ipv4/ip_tunnel_core.c
@@ -1027,6 +1027,14 @@ static int ip6_tun_build_state(struct net *net, struct nlattr *attr,
 		return err;
 	}
 
+#ifdef CONFIG_DST_CACHE
+	err = dst_cache_init(&tun_info->dst_cache, GFP_KERNEL);
+	if (err) {
+		lwtstate_free(new_state);
+		return err;
+	}
+#endif
+
 	if (tb[LWTUNNEL_IP6_ID])
 		tun_info->key.tun_id = nla_get_be64(tb[LWTUNNEL_IP6_ID]);
 
@@ -1094,6 +1102,7 @@ static int ip6_tun_encap_nlsize(struct lwtunnel_state *lwtstate)
 
 static const struct lwtunnel_encap_ops ip6_tun_lwt_ops = {
 	.build_state = ip6_tun_build_state,
+	.destroy_state = ip_tun_destroy_state,
 	.fill_encap = ip6_tun_fill_encap_info,
 	.get_encap_size = ip6_tun_encap_nlsize,
 	.cmp_encap = ip_tun_cmp_encap,
diff --git a/net/ipv6/ip6_udp_tunnel.c b/net/ipv6/ip6_udp_tunnel.c
index 32525a051a6f..0fd0a99383bc 100644
--- a/net/ipv6/ip6_udp_tunnel.c
+++ b/net/ipv6/ip6_udp_tunnel.c
@@ -113,6 +113,31 @@ void udp_tunnel6_xmit_skb(struct dst_entry *dst, struct sock *sk,
 }
 EXPORT_SYMBOL_GPL(udp_tunnel6_xmit_skb);
 
+#ifdef CONFIG_DST_CACHE
+/* The dst cache of a lightweight tunnel state lives as long as a dst of the
+ * route of that state. It only takes a route of the netns of the state, the
+ * one of the device when the state is on a route to the device: another
+ * netns may be freed before. And a route that keeps nothing: with a state or
+ * a bundle, two states could keep each other.
+ */
+static bool udp_tunnel6_dst_cacheable(const struct sk_buff *skb,
+				      const struct net_device *dev,
+				      const struct net *net,
+				      const struct dst_entry *dst,
+				      const struct dst_cache *dst_cache)
+{
+	const struct dst_entry *orig = skb_dst(skb);
+
+	if (!orig || !orig->lwtstate ||
+	    orig->lwtstate->type != LWTUNNEL_ENCAP_IP6 ||
+	    dst_cache != &lwt_tun_info(orig->lwtstate)->dst_cache)
+		return true;
+
+	return dst_dev(orig) == dev && net_eq(net, dev_net(dev)) &&
+	       !dst->lwtstate && !dst_xfrm(dst);
+}
+#endif
+
 /**
  *      udp_tunnel6_dst_lookup - perform route lookup on UDP tunnel
  *      @skb: Packet for which lookup is done
@@ -173,7 +198,8 @@ struct dst_entry *udp_tunnel6_dst_lookup(struct sk_buff *skb,
 		return ERR_PTR(-ELOOP);
 	}
 #ifdef CONFIG_DST_CACHE
-	if (dst_cache)
+	if (dst_cache &&
+	    udp_tunnel6_dst_cacheable(skb, dev, net, dst, dst_cache))
 		dst_cache_set_ip6(dst_cache, dst, &fl6.saddr);
 #endif
 	*saddr = fl6.saddr;

-- 
2.43.0



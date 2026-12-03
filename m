Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332168;
	b=wG9tej+7R3Wa9KqqUUvSdhua1Brvi9QOo0fmy+B59D4jOEtzonOwEbnivj6eZlbt6+B2
	 GZxj4+tUIsxH/Aq+t/SLvfpii7BK/3lxY+Z7hO6qw6ompj2uiCyML7ep1oq1ROunksJRR
	 kX6mpLi2vn9sRH48lRMKuDWyrg4CXjtQIfZgZ3ACTiiRbysnH4z3X4+PycDoQ0bRz0YzM
	 i5m0TXznrocgIkprK1X6jXShsDArG8vVY8eX/LJLY0ZNklT3+pBzQU4skbfdn6hd/CrPC
	 ZvvLoCfw3O+AAzdJjLkQDk+veSiEGqL/vjIPl69CJ8iTKA41IePZ0KYHrh460Uk2d5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=n8h5Jh0/r7mTnsveQrpfk7qAn+hMMUj8hfcy/DxUoy4=;
	b=Uv25afAt47fT5OEhG1pf6G96LVOU2eqZAEMs0XIZuWkhyNsVXFgdrQATf6dwmXdRcGJt
	 s+GXj+csI1SedCnKf+5prYmNvmjuJAQ66j54Dbkx/9zIawUuq/DGGMguciZi74i+DvBxb
	 GqSahXw4DkCN293A9jxheLO4pMnbanyTyfRY/5pbtft88Jw5qzkNldOGGnHRS/1FkFAbD
	 +U+yNtc5dwFXBFiuIY8RH3T3e/gyNlYn5z/3rLVN+y5uLZbZrpHj36Im93E1/IsijglRf
	 FkGxzggZIAJBre6tvtYRLNAFNAprPqvDewYYFJFJjuJY9ON6lJCK5N4Fl1K8QfXrCYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e6bvwt5y;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0CE060A2614
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 21:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0CE060A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e6bvwt5y
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0ac2d8225so2213925ad.3
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 13:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332167; x=1796936967; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n8h5Jh0/r7mTnsveQrpfk7qAn+hMMUj8hfcy/DxUoy4=;
        b=e6bvwt5ygwYMqqGfcQItpnyLO2by/96iVmgSBKQ83q2HbXi34/FxNOanfB95r4ZiJb
         h3LWloW658gFm7O6SCR1rTRmog2ui2JGBLfK5MD3dLrBetSWXaSe0p9h4L3nXjpu6TtH
         /ISzw5B1ATO0AKnoCSqA/nRZfR5CUt7SQPa54fg/WSk2k55vVw/Qm3fsEJ5x9r6B/Rhc
         DO9DPz2iFPDl2pQT0u++uwH6b4PLK/g2Lux0mja5MB643P551rcdU+w/24PguqeCcskN
         K/MEzpZt/Ay2ZaCxEetHHri8x1p0DoJcXgvj2L70E9OyyOwABTP2VZvO960WR89RszX7
         wTHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332167; x=1796936967;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8h5Jh0/r7mTnsveQrpfk7qAn+hMMUj8hfcy/DxUoy4=;
        b=TCF4znlEqzlT4i78UbB/Ex6UWPeh+uh4pWNwWEhEUTQXEbYzD+/z7L4S0Ta2xhbdy5
         bpzGKce6gk01mi3C+3UOFlPEMhUlwNCH8ZQugfGKAB3BI9svbkuX8ABMjrsFQ5TTKdt4
         nBFOUCDZQXp1Fd4JJL+XD6HyEY3zMaIOAULCy4VqSf5X2N0MkEsXeB0yH+Id0PRqiLLw
         b1/ZnGOKCUVGoi6cO/+O5k5qvg7WGQlb/Va4Mx0YzODTN1qHI8HK2jWu8tBOgG9RbRFL
         GwOChlK/xqlEnLRNCFtD1G9u9nHnHP20xvM+rl4DH0O9F7cqTY5el7fwPJiRiPj1LAWY
         6NuA==
X-Forwarded-Encrypted: i=1; AL+hErF9tDJ3cLDIW/70EUHdYNRjDQvuoXW3OmKG67UGjOgTirs/qpuuVo1sjN9lCkivIbh7wzyUALN9P97FO5kK0KI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kZCXJyucOFnUU4G7Iy8PiWRWpPHxNlR6NK6TVPcSPnprCzGi7
	bmAcaSyUsgnf1HwxZRR02dM5e54hE+NRxP0rdSokHVknEfwKxbv2S8DpBvvpLj805IPSuHbos59
	cLw==
X-Received: from plps15.prod.google.com ([2002:a17:902:988f:b0:2ef:f4a2:d75d])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2f90:b0:2ef:e0f6:b8f2
 with SMTP id d9443c01a7336-2f03f1dc68emr513266005ad.51.1796332166767; Thu, 03
 Dec 2026 13:09:26 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:17 +0000
In-Reply-To: <cover.1796329894.git.tavip@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796329894.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <1268787de8c80ea8c579d345843cd060418bee32.1796329894.git.tavip@google.com>
Subject: [PATCH net 07/10] net: kunit: test unreadable net_iov napi_gro_frags
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add KUnit regression tests in net_test covering unreadable net_iov skb
handling on napi_frags_skb() header-pull failure and NAPI GRO fragment
reuse in napi_reuse_skb(), verifying that pull failures free the skb
without crashing or leaking references, and that unreadable and
pp_recycle flags are cleared on reuse with balanced page_pool and
binding reference counts.

Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/net_test.c | 246 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 245 insertions(+), 1 deletion(-)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 47f5dc0fa5cf6..b939cc93e9050 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -515,9 +515,13 @@ static void ip_tunnel_flags_test_run(struct kunit *test)
 
 /* Netmem & SKB fragment refcounting */
 
+#include <linux/etherdevice.h>
 #include <linux/skbuff_ref.h>
-#include <net/netmem.h>
+#include <net/gro.h>
+#include <net/ip.h>
+#include <net/netdev_lock.h>
 #include <net/netdev_rx_queue.h>
+#include <net/netmem.h>
 #include <net/page_pool/helpers.h>
 #include <net/page_pool/memory_provider.h>
 #include <net/tcp.h>
@@ -1720,6 +1724,244 @@ static void netmem_ref_test_tcp_devmem_recv(struct kunit *test)
 	page_pool_destroy(pool);
 	percpu_ref_exit(&binding.ref);
 }
+
+struct netmem_unreadable_env {
+	struct net_devmem_dmabuf_binding binding;
+	struct page_pool *pool;
+	struct net_iov niov;
+	netmem_ref niov_nm;
+	long base_ref;
+};
+
+static void netmem_unreadable_env_cleanup(struct netmem_unreadable_env *env)
+{
+	netmem_clear_pp_magic(env->niov_nm);
+	netmem_set_pp(env->niov_nm, NULL);
+	page_pool_destroy(env->pool);
+	percpu_ref_exit(&env->binding.ref);
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(netmem_unreadable_env_cleanup_action,
+			    netmem_unreadable_env_cleanup,
+			    struct netmem_unreadable_env *);
+
+static struct netmem_unreadable_env *
+netmem_unreadable_env_init(struct kunit *test)
+{
+	struct page_pool_params pp_params = {
+		.order = 0,
+		.pool_size = 8,
+		.nid = NUMA_NO_NODE,
+	};
+	struct netmem_unreadable_env *env;
+	int ret;
+
+	env = kunit_kzalloc(test, sizeof(*env), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, env);
+
+	ret = percpu_ref_init(&env->binding.ref, dummy_percpu_ref_release,
+			      PERCPU_REF_INIT_ATOMIC, GFP_KERNEL);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	env->pool = page_pool_create(&pp_params);
+	if (IS_ERR(env->pool)) {
+		percpu_ref_exit(&env->binding.ref);
+		KUNIT_ASSERT_FALSE(test, IS_ERR(env->pool));
+	}
+
+	env->binding.area.niovs = &env->niov;
+	net_iov_init(&env->niov, &env->binding.area, NET_IOV_DMABUF);
+	env->niov_nm = net_iov_to_netmem(&env->niov);
+	netmem_set_pp(env->niov_nm, env->pool);
+	netmem_or_pp_magic(env->niov_nm, PP_SIGNATURE);
+	atomic_long_set(&env->niov.desc.pp_ref_count, 2);
+	env->base_ref = atomic_long_read(&env->binding.ref.data->count);
+
+	ret = kunit_add_action_or_reset(test,
+					netmem_unreadable_env_cleanup_action,
+					env);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	return env;
+}
+
+static void netmem_unreadable_add_frag(struct sk_buff *skb,
+				       struct netmem_unreadable_env *env,
+				       u32 off, u32 len)
+{
+	skb->pp_recycle = 1;
+	skb_add_rx_frag_netmem(skb, 0, env->niov_nm, off, len, PAGE_SIZE);
+	napi_pp_get_page(env->niov_nm);
+}
+
+static void netmem_unreadable_env_check(struct kunit *test,
+					struct netmem_unreadable_env *env)
+{
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&env->niov.desc.pp_ref_count),
+			2L);
+	KUNIT_EXPECT_EQ(test, atomic_long_read(&env->binding.ref.data->count),
+			env->base_ref);
+}
+
+struct gro_test_napi_ctx {
+	struct net_device *dev;
+	struct napi_struct napi;
+};
+
+static int dummy_napi_poll(struct napi_struct *napi, int budget)
+{
+	return 0;
+}
+
+static void gro_test_napi_cleanup(struct gro_test_napi_ctx *ctx)
+{
+	netdev_lock(ctx->dev);
+	__netif_napi_del_locked(&ctx->napi);
+	netdev_unlock(ctx->dev);
+	free_netdev(ctx->dev);
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(gro_test_napi_cleanup_action,
+			    gro_test_napi_cleanup,
+			    struct gro_test_napi_ctx *);
+
+static struct gro_test_napi_ctx *alloc_gro_test_napi(struct kunit *test)
+{
+	struct gro_test_napi_ctx *ctx;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+
+	ctx->dev = alloc_etherdev(0);
+	KUNIT_ASSERT_NOT_NULL(test, ctx->dev);
+	ctx->dev->features |= NETIF_F_GRO;
+	netif_napi_add_weight(ctx->dev, &ctx->napi, dummy_napi_poll, 64);
+
+	ret = kunit_add_action_or_reset(test, gro_test_napi_cleanup_action,
+					ctx);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	return ctx;
+}
+
+static void fill_tcp4_headers(struct sk_buff *skb, __be32 saddr, __be32 daddr,
+			      __be16 sport, __be16 dport, u32 seq, u32 ack_seq,
+			      unsigned int payload_len)
+{
+	struct ethhdr *eth;
+	struct tcphdr *th;
+	struct iphdr *iph;
+
+	skb_reset_mac_header(skb);
+	eth = skb_put_zero(skb, sizeof(*eth));
+	eth->h_proto = htons(ETH_P_IP);
+
+	skb_set_network_header(skb, skb->len);
+	iph = skb_put_zero(skb, sizeof(*iph));
+	iph->version = 4;
+	iph->ihl = 5;
+	iph->ttl = 64;
+	iph->protocol = IPPROTO_TCP;
+	iph->saddr = saddr;
+	iph->daddr = daddr;
+	iph->tot_len = htons(sizeof(*iph) + sizeof(*th) + payload_len);
+	ip_send_check(iph);
+
+	skb_set_transport_header(skb, skb->len);
+	th = skb_put_zero(skb, sizeof(*th));
+	th->source = sport;
+	th->dest = dport;
+	th->seq = htonl(seq);
+	th->ack_seq = htonl(ack_seq);
+	th->doff = sizeof(*th) / 4;
+	th->ack = 1;
+	th->window = htons(65535);
+
+	skb->protocol = htons(ETH_P_IP);
+	skb->ip_summed = CHECKSUM_UNNECESSARY;
+}
+
+static void netmem_unreadable_test_napi_pull_fail(struct kunit *test)
+{
+	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
+	struct gro_test_napi_ctx *ctx = alloc_gro_test_napi(test);
+	struct napi_struct *napi = &ctx->napi;
+	gro_result_t ret = GRO_NORMAL;
+	bool has_cached = true;
+	struct sk_buff *skb;
+
+	/* Attach only an unreadable net_iov without linear ETH_HLEN so
+	 * napi_frags_skb() fails header pull: verify napi_gro_frags() returns
+	 * GRO_CONSUMED without crashing, caching a dirty skb, or leaking the
+	 * net_iov reference. napi_get_frags() and napi_gro_frags() require
+	 * BH-disabled NAPI context.
+	 */
+	local_bh_disable();
+	skb = napi_get_frags(napi);
+	if (skb) {
+		netmem_unreadable_add_frag(skb, env, 0, 64);
+		ret = napi_gro_frags(napi);
+		has_cached = !!napi->skb;
+	}
+	local_bh_enable();
+
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	KUNIT_EXPECT_EQ(test, ret, GRO_CONSUMED);
+	KUNIT_EXPECT_FALSE(test, has_cached);
+
+	kunit_release_action(test, gro_test_napi_cleanup_action, ctx);
+	netmem_unreadable_env_check(test, env);
+}
+
+static void netmem_unreadable_test_napi_reuse(struct kunit *test)
+{
+	struct netmem_unreadable_env *env = netmem_unreadable_env_init(test);
+	struct gro_test_napi_ctx *ctx = alloc_gro_test_napi(test);
+	struct napi_struct *napi = &ctx->napi;
+	gro_result_t ret1 = GRO_NORMAL, ret2 = GRO_NORMAL;
+	bool readable = false, pp_recycle = true;
+	struct sk_buff *skb;
+
+	/* Merge two unreadable pp_recycle segments via napi_gro_frags() so
+	 * napi_reuse_skb() caches the second skb on napi->skb, then verify
+	 * the cached skb has unreadable and pp_recycle cleared.
+	 * napi_get_frags() and napi_gro_frags() require BH-disabled context.
+	 */
+	local_bh_disable();
+	skb = napi_get_frags(napi);
+	if (!skb)
+		goto out_bh;
+	fill_tcp4_headers(skb, htonl(0xc0000201), htonl(0xc0000202),
+			  htons(10000), htons(20000), 1000, 1, 64);
+	netmem_unreadable_add_frag(skb, env, 0, 64);
+	ret1 = napi_gro_frags(napi);
+
+	skb = napi_get_frags(napi);
+	if (!skb)
+		goto out_bh;
+	fill_tcp4_headers(skb, htonl(0xc0000201), htonl(0xc0000202),
+			  htons(10000), htons(20000), 1064, 1, 64);
+	netmem_unreadable_add_frag(skb, env, 64, 64);
+	ret2 = napi_gro_frags(napi);
+
+	skb = napi_get_frags(napi);
+	if (skb) {
+		readable = skb_frags_readable(skb);
+		pp_recycle = skb->pp_recycle;
+	}
+out_bh:
+	local_bh_enable();
+
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	KUNIT_EXPECT_EQ(test, ret1, GRO_HELD);
+	KUNIT_EXPECT_EQ(test, ret2, GRO_MERGED_FREE);
+	KUNIT_EXPECT_TRUE(test, readable);
+	KUNIT_EXPECT_FALSE(test, pp_recycle);
+
+	kunit_release_action(test, gro_test_napi_cleanup_action, ctx);
+	netmem_unreadable_env_check(test, env);
+}
 #endif
 #endif
 
@@ -1789,6 +2031,8 @@ static struct kunit_case net_test_cases[] = {
 	KUNIT_CASE(netmem_ref_test_try_coalesce),
 #ifdef CONFIG_INET
 	KUNIT_CASE(netmem_ref_test_tcp_devmem_recv),
+	KUNIT_CASE(netmem_unreadable_test_napi_pull_fail),
+	KUNIT_CASE(netmem_unreadable_test_napi_reuse),
 #endif
 #endif
 	{ },
-- 
2.56.1.915.g69d5ec7298-goog


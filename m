Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754606;
	b=Frq4bTsG1lX2ofyj1qaiWauRLUQ+h67FjJdC79LPJLHVJETp+LDSZuh6VScz6uK8rgHg
	 a1wihZzi1O4p0+6/HhcIuu1yocB00G3lb7mawjY9PpVTGeU+sI4uMHH42lcqQsKavb/SN
	 58TOIuVi/PDGy+1qp2YSKbDDbcsPFcRsmvaDqoMB6nMaExSJsDBkM4UXX5Dyobf8Y8UoV
	 YJQjMcw40xdGjPUDzMRXjD7CpudKK6LBvGlBO91PBrL48ZNySq9NZykN7bxPsnVjg4HOE
	 5u3eJEmgomPWyzMsEjP+3Oz+T4gGOXa4yLSsE2CNlRwaSOz1QWWXrgrBGEL+h1GY8Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754606;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=09P9eN6ayZWKF0daza5dQLcN4b5mDPJRZ/3fUgYd66Q=;
	b=UwO4fDtP8UQIMTp19TL7ShY+Jb+jAtOJnns0oZDLgyzr24jsCKjTLKWJKmn91tuxsdcy
	 1m3hHiKUtYw2M/C3TNAKXxYbTJnSb9zGyniL8YNtVrphQGVIPsw9By1wIYFCCq/gMnuma
	 /qN1az+MP7ob9cYXJHT0t4rQRSQj22oBDJkcYg5V9dHJtK0OxE5DLwA+Ow7qZMaHzSH+6
	 EDsCN/G00diV8oTQH0HskemsBphldaJ8BZxCHRAp6N/aABrsFWeKnRMd6JhKtLui6ZVGm
	 m5Sm/aSogdkuQW6b1l7cripvJHB4TjFYs56cjB8bUc5+PY2TBInvFfA6yuLun45vmRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=2Gem7ZlB;
	arc=none smtp.remote-ip=57.103.68.113
Received: from outbound.mr.icloud.com (mr-2001i-snip4-11.eps.apple.com [57.103.68.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094BE606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 18:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=2Gem7ZlB
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-3 (Postfix) with ESMTPS id CFA49180011E;
	Tue, 08 Dec 2026 18:30:01 +0000 (UTC)
X-ICL-RepId: 01a256eb-771d-7a77-a215-aad8b9a5ce6a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1796754605; x=1828290605; bh=09P9eN6ayZWKF0daza5dQLcN4b5mDPJRZ/3fUgYd66Q=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=2Gem7ZlBwtd2ouZM3KJ01Qhfj8802NLlZpvliyC9kxSrbKY1NVQC+1Pn7JFggbZDCastY5TxdyEWZsbSBEF+ifQYb/gKjEk04SY4/Jzn4tj5tk0U8TaTG25+nHL1qNzHyQHDnF2RstmL0gxSjDIrSJP7BIbSPeupo1SBfhD11uigFx5DjBluwS3HxYFU1vYcmNVXUZHKMhT+pXoUGtgYT+ChiB94E5V+fDIBiEPsmbozJB/j02usF5WRU2+KRZjLxc0hNt83zZo3AWW7NJdNnVszi3otUJPbFCjMVI8hcv2V0ep5c1IN0M31txZ+AE36TpGPjqzEPxTMyPnQC+5IzA==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-3 (Postfix) with ESMTPSA id 9FAC71800198;
	Tue, 08 Dec 2026 18:29:58 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vladimir Vdovin <deliran@verdict.gg>
Subject: [PATCH net-next v6 1/2] ipv6: Cache pmtu for all paths of a multipath route
Date: Tue,  8 Dec 2026 21:29:39 +0300
Message-ID: <20261208182940.78609-2-deliran@verdict.gg>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208182940.78609-1-deliran@verdict.gg>
References: <20261208182940.78609-1-deliran@verdict.gg>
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
X-Proofpoint-ORIG-GUID: UZ5CF4w9RH3qKRynA8IrQf766yzSsibN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NiBTYWx0ZWRfXwikADyRy614R
 yEs2jLly+eMrBG+WHPhKzDKFsxHwPLz4O39Bgs7F8IA2yWUY9vBNg0ER4XJbxwaav9cyD5020qL
 TALFEHLIpWikV1bUEWiBWyudqgPP1h8=
X-Authority-Info-Out: v=2.4 cv=ZdWIpcVA c=1 sm=1 tr=0 ts=6b184cab
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Lz8lNifEoAKVmCoaIBl5:22 a=qoRLEZb8q2pKxhZBWFtH:22 a=VwQbUJbxAAAA:8
 a=BS8sR8SsLkcdlyQr_0kA:9
X-Proofpoint-GUID: UZ5CF4w9RH3qKRynA8IrQf766yzSsibN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NiBTYWx0ZWRfX6Y7dC7xFgTXh
 sXB5CiflParkh9L/D9rIoG0je2JmQ+vxIKlzuKY66IHfxxuXIvHBY28GJR5TaxvHeNuj+B8/zRE
 7vrXbCFx++yd25spBPwnpUN0VXibe68j0CqbHq0WUJGtMt2kCVIcttgluhJDSgmgnsoSKRVPP1t
 V5023/27b+9bQvRz2ybfuql6EVCYrMufSY+S1v3LmBO8wPmzWNQzVCrDhETcGL1QPgZ7bK2ohT3
 zDwFfRpUPWGW65JXP/2NkHe3/il47uXzSPkBg+vXqVnBYfcZHjXERSVubIilvJZaf06HRNCIMf8
 E3eaTsg2C9qUBWAdvXq13kjTt8PpejdN+U8XCbGFg6LAOz1Qj+K5dLbzn7pQLc=
X-JNJ: AAAAAAABBJ4/boEk+Dbi7TFiRP9pnM1HmUOnAtXPJ8lROp6u85jXMKKNO2GeRalZ1UaHxx
 GvM28bRU5iZXlACo/uT/71Udm5k3PrxbXStcHvt7OrRPodd0yYGHq2JnLH1LtDLwrp6zYk
 /CN6rmK6RNN6jTrkr+JHSYKdUPNq86JuJu4KjRCfbLwrxEyeI8mXN8qsOfmYfh9V2jbqHu
 0STwtmYWC6X5lHyqDV9VinSDhi0370bqXb5giVXsPHr2Lbt1qg0sETznqIWCROBJs3WsA1
 eYHyjRDJndMB0bPyrJJzb4bByqNeGkEr+M21mFuDUUoZU0nh70BGus2llyqHW8dgAoUw8x
 wqmyKl0SlL0GG2c4s1BepFZwGEQ2ynO2+l9OxAvLjtWVLFVm5Ncu/35kuxsR97KlpPWULm
 6BuDO62yyeKuPUkNf1ksIcByt8QIchkVfyvF4XFX4PW39uCslXzbwvVIxjPmIAUuDSQdwQ
 qXNtLPTLiXZVgqBDd/5Q7B5Wn+zXb7u02MTSq3pOZFR+3k1bm8WzsSGbC0znkLUXrcEINy
 hC9mgDMklOpGgm403ur6HCk+kKTkHcbdLhgDgvDi5C2qIOwh/dXU//Nswl4LD6LTcFqNca
 cO21a8lSTmz8npVYRSww0YiLx4z1xNfR4NrImzZcKjZgZfMxCJvxQ9khok/zsVEkRDGYuf
 MpPSFgsEhPOwvzzeuT6oTgaXtjNznMrl/vqhcRo9Gf3IFsqmf2YU644Z/Vx0cVhUdG3X/5
 UR2ht0CCOA/n1E07CyjYaWj2Ib3Ryte/nlDbA94sugvGXCfktuWWNS86d7EW+F5UNpeY0j
 5Vb9e3UjJZbh7CLClbLP6dRl22DphBnfAQXJAoQeKqCg6phYNq1V53BN4BwJUfUh/FYro6
 u7snM=

When IPv6 receives a Packet Too Big, the route lookup can select a
different nexthop from the one the original packet used. The lookup can
be constrained by the incoming interface. For an unbound socket, the
lookup can hash the flow without its protocol or ports. If the exception
lands on the wrong path, the sender keeps using the old PMTU and
oversized packets continue to be dropped.

Update the PMTU on each path of the multipath route, as IPv4 does since
commit 7d3f3b4367f3 ("net: ipv4: Cache pmtu for all packet paths if
multipath enabled"). Compare the reported MTU with the MTU in use on
each path. If it is lower, update the existing exception in place to
preserve any gateway learned from a redirect, or create an exception if
none exists. One Packet Too Big can thus create up to one exception per
path.

Keep the early return when the reported MTU is at least the MTU of
the looked-up dst. If the lookup selects a different nexthop from the
one the quoted packet used, the original path can miss the update.
This requires different nexthop MTUs with the PMTU between them, or
an exception that was flushed or evicted on the original path while
the looked-up path kept its exception. The latter case resolves when
the remaining exception expires. Handling these rare cases would add
complexity, and IPv4 makes the same trade-off.

For legacy multipath routes, skip siblings that are no longer in the
FIB. For routes that use nexthop objects, check for a blackhole as each
nexthop is visited. A concurrent replacement can install a blackhole
after the route lookup.

Link: https://lore.kernel.org/netdev/ad29493c-9e48-4a94-b327-e47af3a9d137@kernel.org/
Signed-off-by: Vladimir Vdovin <deliran@verdict.gg>
---
 net/ipv6/route.c | 119 +++++++++++++++++++++++++++++++++--------------
 1 file changed, 84 insertions(+), 35 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index d3c77941d2cf..818a07b986d6 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -2918,12 +2918,64 @@ static bool rt6_cache_allowed_for_pmtu(const struct rt6_info *rt)
 		(rt->rt6i_flags & RTF_PCPU || rcu_access_pointer(rt->from));
 }
 
+struct rt6_pmtu_arg {
+	struct fib6_result	res;
+	const struct in6_addr	*daddr;
+	const struct in6_addr	*saddr;
+	u32			mtu;
+};
+
+static int rt6_nh_update_pmtu(struct fib6_nh *nh, void *_arg)
+{
+	struct rt6_pmtu_arg *arg = _arg;
+	struct fib6_result *res;
+	struct rt6_info *rt;
+
+	res = &arg->res;
+	res->nh = nh;
+	rt = rt6_find_cached_rt(res, arg->daddr, arg->saddr);
+	if (rt) {
+		/* Keep any gateway learned from a redirect. */
+		if (arg->mtu < dst6_mtu(&rt->dst)) {
+			rt6_do_update_pmtu(rt, arg->mtu);
+			fib6_nh_update_exception(nh, res->f6i->fib6_src.plen,
+						 rt);
+		}
+		return 0;
+	}
+
+	if (arg->mtu >= fib6_mtu(res))
+		return 0;
+
+	rt = ip6_rt_cache_alloc(res, arg->daddr, arg->saddr);
+	if (rt) {
+		rt6_do_update_pmtu(rt, arg->mtu);
+		if (rt6_insert_exception(rt, res))
+			dst_release_immediate(&rt->dst);
+	}
+
+	return 0;
+}
+
+/* A concurrent replace can install a blackhole after the route lookup.
+ * Check the nexthop passed to this callback before caching an exception.
+ */
+static int rt6_nexthop_update_pmtu(struct fib6_nh *nh, void *_arg)
+{
+	if (container_of(nh, struct nh_info, fib6_nh)->reject_nh)
+		return 0;
+
+	return rt6_nh_update_pmtu(nh, _arg);
+}
+
 static void __ip6_rt_update_pmtu(struct dst_entry *dst, const struct sock *sk,
 				 const struct ipv6hdr *iph, u32 mtu,
 				 bool confirm_neigh)
 {
-	const struct in6_addr *daddr, *saddr;
+	struct rt6_pmtu_arg arg = { .mtu = mtu };
 	struct rt6_info *rt6 = dst_rt6_info(dst);
+	const struct in6_addr *daddr, *saddr;
+	struct fib6_info *f6i, *sibling;
 
 	/* Note: do *NOT* check dst_metric_locked(dst, RTAX_MTU)
 	 * IPv6 pmtu discovery isn't optional, so 'mtu lock' cannot disable it.
@@ -2954,47 +3006,44 @@ static void __ip6_rt_update_pmtu(struct dst_entry *dst, const struct sock *sk,
 		/* update rt6_ex->stamp for cache */
 		if (rt6->rt6i_flags & RTF_CACHE)
 			rt6_update_exception_stamp_rt(rt6);
-	} else if (daddr) {
-		struct fib6_result res = {};
-		struct rt6_info *nrt6;
-
-		rcu_read_lock();
-		res.f6i = rcu_dereference(rt6->from);
-		if (!res.f6i)
-			goto out_unlock;
+	}
 
-		res.fib6_flags = res.f6i->fib6_flags;
-		res.fib6_type = res.f6i->fib6_type;
+	if (!daddr)
+		return;
 
-		if (res.f6i->nh) {
-			struct fib6_nh_match_arg arg = {
-				.dev = dst_dev_rcu(dst),
-				.gw = &rt6->rt6i_gateway,
-			};
+	rcu_read_lock();
+	f6i = rcu_dereference(rt6->from);
+	/* A route on its way out of the tree takes no exceptions */
+	if (!f6i || !rcu_access_pointer(f6i->fib6_node))
+		goto out;
 
-			nexthop_for_each_fib6_nh(res.f6i->nh,
-						 fib6_nh_find_match, &arg);
+	arg.daddr = daddr;
+	arg.saddr = saddr;
+	arg.res.f6i = f6i;
+	arg.res.fib6_flags = f6i->fib6_flags;
+	arg.res.fib6_type = f6i->fib6_type;
 
-			/* fib6_info uses a nexthop that does not have fib6_nh
-			 * using the dst->dev + gw. Should be impossible.
-			 */
-			if (!arg.match)
-				goto out_unlock;
+	if (f6i->nh) {
+		nexthop_for_each_fib6_nh(f6i->nh, rt6_nexthop_update_pmtu,
+					 &arg);
+		goto out;
+	}
 
-			res.nh = arg.match;
-		} else {
-			res.nh = res.f6i->fib6_nh;
-		}
+	rt6_nh_update_pmtu(f6i->fib6_nh, &arg);
 
-		nrt6 = ip6_rt_cache_alloc(&res, daddr, saddr);
-		if (nrt6) {
-			rt6_do_update_pmtu(nrt6, mtu);
-			if (rt6_insert_exception(nrt6, &res))
-				dst_release_immediate(&nrt6->dst);
-		}
-out_unlock:
-		rcu_read_unlock();
+	/* The walk ends at f6i. Stop if it leaves the list. */
+	list_for_each_entry_rcu(sibling, &f6i->fib6_siblings, fib6_siblings) {
+		if (!READ_ONCE(f6i->fib6_nsiblings))
+			break;
+		if (!rcu_access_pointer(sibling->fib6_node))
+			continue;
+		arg.res.f6i = sibling;
+		arg.res.fib6_flags = sibling->fib6_flags;
+		arg.res.fib6_type = sibling->fib6_type;
+		rt6_nh_update_pmtu(sibling->fib6_nh, &arg);
 	}
+out:
+	rcu_read_unlock();
 }
 
 static void ip6_rt_update_pmtu(struct dst_entry *dst, struct sock *sk,
-- 
2.56.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240893;
	b=Ar3ah438aBi4HlXLIwo+6DnPGSzKyN19AcO6rPqGnZMlCoKO55E/gIxqGl9XW+zRPsOK
	 DYUi0m7Ix6FjdNmvwfEM6xNQrEIyt66YG65t/ejRzmrtMTy8arHj9wywkDRqvIxHjguZD
	 1W8Uh2lS5p95IPxQY4zcqHEN3Vyr250S2PgWKlPug9KlfLncvBMtejNcQmhGL8M+FOp2s
	 4cnPOGqyxbl2wVZ6/n8ybwc7MJ2yzbLG8wa/9e+zmuMXtgpI8C6rSEVlaUZaFodA0msm6
	 gnNxM7f/Kzg9DO1084jATo1Z5zPtFAtrvvyA497gJOlnKqA7cZMZBTOGb+pm1VBE14w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240893;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=pPgFKsntKqKazTkJ8OmIdUKLNz8FzuEHLy8gA1sJY7w=;
	b=UZpEqC2Fo4FDbZeE5okvcPS2WKy2a/PAHL7LMWwOO7nKJDp9z7E0ywxmNjfdXL/DKVPb
	 lF9iJQZDtNPVdgzLj3HnRlrSd4LXCgcbp0sewPCT5RaLTYUxvtx/WLtALXuV5Bi/Rq3zh
	 t8blaBcgq1mXfCJ8fkBgWaRbx8MGmbmEg4ajEYCmJrMmPdhJHbH247NYLKru9NGbD5ItN
	 32BLxfJdYn10jb6TGGhIvDxQBypRcIz6QYdlIH+fZLZEl3oke5XFzCqstjD7voGfTfxas
	 ACoQxAc9ogsx77L1Uk2y9lTUzIiAVdhY8mZYmTqqjNtcLzPf0u9cdu3bA9PfUlTa+hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b="Euz/ZFT8";
	arc=none smtp.remote-ip=57.103.79.73
Received: from outbound.st.icloud.com (st-2005k-snip4-11.eps.apple.com [57.103.79.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF02606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 09:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=Euz/ZFT8
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-20-percent-0 (Postfix) with ESMTPS id 1C39D18007A2;
	Mon, 14 Dec 2026 09:34:48 +0000 (UTC)
X-ICL-RepId: 01a273e7-9ed0-7a01-bc42-27ad0a1e0699
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1797240892; x=1828776892; bh=pPgFKsntKqKazTkJ8OmIdUKLNz8FzuEHLy8gA1sJY7w=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=Euz/ZFT8VkqcDabNRfZdyiyLAUHXAd89Pkir1IbcKmhZtNUwbNRoTcx3w2mffBSVADlj69Hp8AYsUbJc/zVEr7mLJAyvv2JgHPzEUAQZiGNAaldbYfVAVQJM97g7iC3kwNgBqOditlrkCfirK4HGit1zkm2Z3h8MGspYHoSQpxXKcJ3xKNohmnFu9OGGMFspviJqCBX9XXJBIw1PE1ouebDwTe08H3CUF9QizfdwcFQiorb9ZHw8b32ZrlhGfjH1x36p5I3pJdsrBP+/47MpdYkF4aO1VNchVS/Eg50hiltI1J+j5v2DCd7peN+rfXEdy+u8V9Q/ffroGzSRSw+Wkw==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-20-percent-0 (Postfix) with ESMTPSA id 6F285180042B;
	Mon, 14 Dec 2026 09:34:44 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vladimir Vdovin <deliran@verdict.gg>
Subject: [PATCH net-next v7 1/2] ipv6: Cache pmtu for all paths of a multipath route
Date: Mon, 14 Dec 2026 12:34:27 +0300
Message-ID: <20261214093428.38906-2-deliran@verdict.gg>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214093428.38906-1-deliran@verdict.gg>
References: <20261214093428.38906-1-deliran@verdict.gg>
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
X-Authority-Info-Out: v=2.4 cv=T9QZ3PKQ c=1 sm=1 tr=0 ts=6b1fb83a
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=c8vfPlyRl1mTKFn8zNL0:22 a=bDOeu6LTRK7_zQhwhcr3:22 a=VwQbUJbxAAAA:8
 a=BS8sR8SsLkcdlyQr_0kA:9
X-Proofpoint-ORIG-GUID: wWeZdnkVf8GsR3HuPVcCDswMggiiw-kl
X-Proofpoint-GUID: wWeZdnkVf8GsR3HuPVcCDswMggiiw-kl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXzferdGmM3yrW
 LOFdvdYwOa8x1yTE1xMgEBkxLOae4wSuxYGrZt0CYTZmjdWrquxUGBoodsugRTCvjFbqnCBfGQW
 QKb8rmf/9lSnu4nLQKpmEpbjAwMClrs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX3QvS//sXdOdN
 Zvb//S1N/p+Max5pMcN6s5jnwhWEhW2Ha2yaNKdURlY6m73ekRXGsitejazxRReEHAkMbhyuRY/
 +/9hktPjhYpF2dfse/G0shLUgM5h65UEyewJtcy5oonjXXJrZtWUJ7OlOyHM/ZX/ZHSOenCv8ik
 5S7p8U58mbO0cbCji2uRqMDY84FzHqyAgiWmIU4dgvNIZ9ouga19C2EGaeDaQR+DxCI14xVlUBg
 v7hqwv7lYkO1K4SRlWm4UtDDrLdDCUmnG58XVnFgxppF4f3KFqmImwlgxn1TfLh39AVCs9Vq9do
 H1M7cvGlXLu79Ge+odEUhdz98FKLgbjHxdUSiB+Kvy7p8D7E/gaK/QZm6CvGdU=
X-JNJ: AAAAAAABIL+dHgF++u33yIvmxGzRtq8trNd0VnpCV80EjZ8zLAWlv/BNZH70biGFKaV1yO
 z4/QSvPUhtU35qrgu8LFXsb5/GRYnDiLGRT03jJQ/qdqqnknCGVwEMLMfxICbIGUzuf4q/
 0Q0p2DzILTTuM052qAH9jtKFkcoNbBJgO0XYCKNjBPPcNJKebdgzpNmxJGFRgSkjBUVtxh
 zw4umBBUYK0vLJcMFQ0HlpFba36sRUttyJrqoosFxyn/TeyIhtULQDjv06y0/9gChbAtrk
 217HWy3kGK7T8qHyn5l5aU63gzSxIgGFeuAtE95FLnYZlfE2VI2Aylsw80hyGVEXghfanp
 rmexVtPWyu986kWUM1lrJ3/Ha8NfiKFKDPhXagDT8ew3ll+z6RO8FSxK03fGT8+Hiv6w89
 UKxJG6VIEd4PzMmzVZ1JcPbsSN7Zd0JN3MwCCCqyQwpiMHZUoxff3rYHlFivPc36ncS9KD
 ZMWU1shC5Jt+fo+Ow6ZlYyZPmL6ph1QkYFdbfPcLBWPD29n3xDIQdh0oUGa2kX6yVf3zPk
 2PJafPva7t+OKI1fvW3tcqLNsQiAfUFBmQGR+XujMIm8aOuJ66iqB/C6Dh+gn8qIXZhq1L
 dlUsBqH/DpToHWKyor4wdqg8CePW3y7Rj3juf4XtNvFH+mDwP5xlR4sjjHa89/50J1lSh0
 ddiww8ip2m8l36PqZgQyzlWVyufNydhjedXzucWE2MCyX4Talh1pohaU2X5RdmvY8xSLTQ
 iqJN8e8en+7uUiMaadb7aai9TrgAVwKkL/ySWjEau+nake5UapbAgz2Tbbt6s15No/xwFA
 qXKKLRvacCKYm4ZgRdJsbpAxlsDlJEcQrTj7+X/8Rw==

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
index 7abf78b62338..dca8f8f771e6 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -2919,12 +2919,64 @@ static bool rt6_cache_allowed_for_pmtu(const struct rt6_info *rt)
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
+		if (rt->dst.error || rt6_insert_exception(rt, res))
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
@@ -2955,47 +3007,44 @@ static void __ip6_rt_update_pmtu(struct dst_entry *dst, const struct sock *sk,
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


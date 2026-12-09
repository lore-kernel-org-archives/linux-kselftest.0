Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812696;
	b=a561oblXMw0SDy/8VFxf/KyyBJQZMmHvI93GZkgnmLMBECoWWU+xAu7PzTb/B6HSEi0M
	 ohOd0gRYNJpjTrYc23R9/e6+JK8I1Rh2tBbzyM84MfygRJ2wI0kZMwQnz/F9r2VWxNQgL
	 uTdmyTq0o0jFgZOqTIwt+XwdTQvQEtVKYL5QwPFcxU5Cz/G8pNXrs7y9TyMP1UvY012Cs
	 I+LBRnAk1iduQ1KBKmt+lfiibWMUPquSRV+d+GZNKDJVPDWTs0NbM51kIADYIrgKEKJRg
	 wRZdoWsqNCHPz9GgYxlJDRQcpFdGjh3NZJCy6LcHZ/+8NfI4yJ70fdaalGfhHWkJS/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812696;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=paLl8+vsHvJL00mNczrgGc3J8z60AnjSEYcmd4DZxAI=;
	b=2qWWP3tLbWLfvsKtnD1KwKV3LA6lEjkm/W2JkrEekEtAzd0t3HmV7RZv6kk0Fie/YQ8Y
	 nNyFmbCQBuOL86KdWQhEQ4UH4KnR6W37sLP2mKM7HjaCXQ9DCydk5uhK+lYbzK+a19nWY
	 glXs5ukXwHuvsmoAF8fmQ8I8oMKShiHiiGwRiVsF4620CHOspFXIVot4l3Po2vUR0LnJL
	 IUV0jL31m54GOHUtEnYEonotW+tn4TEdUROxBAP3m22dS5eWDuYOxOwvHucDC/o7kNfG+
	 YWTNiTJMVnXHN3BuCo8gIGweXWgOKjva6hvJlKuxUBDGdscOg7krR7KgAZLtgFHQp7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ky4ubOif;
	arc=none smtp.remote-ip=195.10.208.47
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C1D606A32D;
	Wed,  9 Dec 2026 10:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ky4ubOif
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jkskC61VDz3xcL;
	Wed, 09 Dec 2026 11:38:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796812691;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=paLl8+vsHvJL00mNczrgGc3J8z60AnjSEYcmd4DZxAI=;
	b=ky4ubOifNeA4WQrhtSkWr63ZVJD91Biy37IOYqTwGsrasKyxOOA226vLWZd94D/5kcCE8G
	Kc0STGhzgVVNyn29dAbrJJGHRkTfFCBfBfT5I2KPcbLTd3ZnaM9YoC1p4SNdfEMsMcf0a5
	JOelEw6C7AsFzwOdgRd/idkKP6X4MhH0bdFI+uYARo4U6EWD8ZfcqxFtkBU+MJWDO7F1m9
	jeqNp1JXFEz/kRWtzu92F98Atla3YILSR5N/pwIkjadzc2o/5Jax+tZXXupqR7P6Co+khl
	7cOVnLKHTxDlXahIpD3eudHHWgnJO+X3TMUBWQuKPkGdgxnhOswMWdI5FsOIeg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: [PATCH ipsec v4 1/2] xfrm: advance the route generation when policies are removed
Date: Wed,  9 Dec 2026 11:37:52 +0100
Message-ID: <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796810617.git.ralf@mandelbit.com>
References: <cover.1796810617.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jkskC61VDz3xcL

Only xfrm_policy_insert and xfrm_set_default advance the IPv4 and IPv6
route generations. Deleting, flushing or expiring a policy does not, so
a route that a socket cached while an allow policy without templates
matched its flow keeps validating after that policy is removed, and the
socket keeps sending in plaintext although a policy requiring IPsec now
matches. xfrm_policy_insert also advances the generation before
unlinking the policy that the new one replaces, which can still be
matched until then, since the new policy can be linked behind it.

Advance the generation once a policy is unlinked by a delete, once after
all policies are unlinked by a flush, and after the replaced policy is
unlinked by an insert. xfrm_policy_delete also runs from the policy
timer, in softirq context, where the IPv6 bump, a walk of the FIB, would
run once for each expiring policy, so leave it to a work item, which
coalesces the expiries into one walk in process context. Until the work
runs, an IPv6 socket can still send through a route cached while the
policy was in place. This also applies to a hard XFRM_MSG_POLEXPIRE,
which goes through xfrm_policy_delete as well. The IPv4 bump is a plain
atomic_inc, so order the unlink before it. Socket policies
only apply to their own socket and are left out.

Fixes: ee8372dd1989 ("xfrm: invalidate dst on policy insertion/deletion")
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
 include/net/netns/xfrm.h |  1 +
 net/xfrm/xfrm_policy.c   | 58 +++++++++++++++++++++++++++++++++-------
 2 files changed, 49 insertions(+), 10 deletions(-)

diff --git a/include/net/netns/xfrm.h b/include/net/netns/xfrm.h
index b73983a17e08..56dc62c0c148 100644
--- a/include/net/netns/xfrm.h
+++ b/include/net/netns/xfrm.h
@@ -55,6 +55,7 @@ struct netns_xfrm {
 	struct xfrm_policy_hash	policy_bydst[XFRM_POLICY_MAX];
 	unsigned int		policy_count[XFRM_POLICY_MAX * 2];
 	struct work_struct	policy_hash_work;
+	struct work_struct	policy_genid_ipv6_work;
 	struct xfrm_policy_hthresh policy_hthresh;
 	struct list_head	inexact_bins;
 
diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index d2e938d4db9a..82d24a9e7425 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -1569,6 +1569,25 @@ static struct xfrm_policy *xfrm_policy_insert_list(struct hlist_head *chain,
 	return delpol;
 }
 
+static void xfrm_policy_bump_rt_genid(struct net *net, unsigned short family)
+{
+	if (family == AF_INET) {
+		/* Order the policy change before the new generation */
+		smp_mb__before_atomic();
+		rt_genid_bump_ipv4(net);
+	} else {
+		rt_genid_bump_ipv6(net);
+	}
+}
+
+static void xfrm_policy_genid_ipv6_work(struct work_struct *work)
+{
+	struct net *net = container_of(work, struct net,
+				       xfrm.policy_genid_ipv6_work);
+
+	xfrm_policy_bump_rt_genid(net, AF_INET6);
+}
+
 int xfrm_policy_insert(int dir, struct xfrm_policy *policy, int excl)
 {
 	struct net *net = xp_net(policy);
@@ -1589,16 +1608,13 @@ int xfrm_policy_insert(int dir, struct xfrm_policy *policy, int excl)
 
 	__xfrm_policy_link(policy, dir);
 
-	/* After previous checking, family can either be AF_INET or AF_INET6 */
-	if (policy->family == AF_INET)
-		rt_genid_bump_ipv4(net);
-	else
-		rt_genid_bump_ipv6(net);
-
 	if (delpol) {
 		xfrm_policy_requeue(delpol, policy);
 		__xfrm_policy_unlink(delpol, dir);
 	}
+
+	/* Advance the route generation only once the replaced policy is gone */
+	xfrm_policy_bump_rt_genid(net, policy->family);
 	policy->index = delpol ? delpol->index : xfrm_gen_index(net, dir, policy->index);
 	hlist_add_head(&policy->byidx, net->xfrm.policy_byidx+idx_hash(net, policy->index));
 	policy->curlft.add_time = ktime_get_real_seconds();
@@ -1695,6 +1711,7 @@ xfrm_policy_bysel_ctx(struct net *net, const struct xfrm_mark *mark, u32 if_id,
 				return pol;
 			}
 			__xfrm_policy_unlink(pol, dir);
+			xfrm_policy_bump_rt_genid(net, pol->family);
 		}
 		ret = pol;
 	}
@@ -1735,6 +1752,7 @@ xfrm_policy_byid(struct net *net, const struct xfrm_mark *mark, u32 if_id,
 					return pol;
 				}
 				__xfrm_policy_unlink(pol, dir);
+				xfrm_policy_bump_rt_genid(net, pol->family);
 			}
 			ret = pol;
 			break;
@@ -1835,10 +1853,12 @@ int xfrm_policy_flush(struct net *net, u8 type, bool task_valid)
 		spin_lock_bh(&net->xfrm.xfrm_policy_lock);
 		goto again;
 	}
-	if (cnt)
+	if (cnt) {
+		rt_genid_bump_all(net);
 		__xfrm_policy_inexact_flush(net);
-	else
+	} else {
 		err = -ESRCH;
+	}
 out:
 	spin_unlock_bh(&net->xfrm.xfrm_policy_lock);
 	return err;
@@ -1875,10 +1895,12 @@ int xfrm_dev_policy_flush(struct net *net, struct net_device *dev,
 		spin_lock_bh(&net->xfrm.xfrm_policy_lock);
 		goto again;
 	}
-	if (cnt)
+	if (cnt) {
+		rt_genid_bump_all(net);
 		__xfrm_policy_inexact_flush(net);
-	else
+	} else {
 		err = -ESRCH;
+	}
 out:
 	spin_unlock_bh(&net->xfrm.xfrm_policy_lock);
 	return err;
@@ -2365,6 +2387,16 @@ int xfrm_policy_delete(struct xfrm_policy *pol, int dir)
 
 	spin_lock_bh(&net->xfrm.xfrm_policy_lock);
 	pol = __xfrm_policy_unlink(pol, dir);
+	/* The policy timer calls this in softirq context, so leave the IPv6
+	 * FIB walk to process context, once for all the policies that expire
+	 * together. Socket policies only apply to their own socket.
+	 */
+	if (pol && dir < XFRM_POLICY_MAX) {
+		if (pol->family == AF_INET)
+			xfrm_policy_bump_rt_genid(net, AF_INET);
+		else
+			schedule_work(&net->xfrm.policy_genid_ipv6_work);
+	}
 	spin_unlock_bh(&net->xfrm.xfrm_policy_lock);
 	if (pol) {
 		xfrm_policy_kill(pol);
@@ -4296,6 +4328,8 @@ static int __net_init xfrm_policy_init(struct net *net)
 	INIT_LIST_HEAD(&net->xfrm.inexact_bins);
 	INIT_WORK(&net->xfrm.policy_hash_work, xfrm_hash_resize);
 	INIT_WORK(&net->xfrm.policy_hthresh.work, xfrm_hash_rebuild);
+	INIT_WORK(&net->xfrm.policy_genid_ipv6_work,
+		  xfrm_policy_genid_ipv6_work);
 	return 0;
 
 out_bydst:
@@ -4318,6 +4352,10 @@ static void __net_exit xfrm_net_pre_exit(struct net *net)
 	xfrm_policy_flush(net, XFRM_POLICY_TYPE_SUB, false);
 #endif
 	xfrm_policy_flush(net, XFRM_POLICY_TYPE_MAIN, false);
+	/* Before IPv6 goes away. A policy deleted by its timer before the
+	 * flush queued the work under the policy lock.
+	 */
+	disable_work_sync(&net->xfrm.policy_genid_ipv6_work);
 }
 
 static void xfrm_policy_fini(struct net *net)
-- 
2.56.1


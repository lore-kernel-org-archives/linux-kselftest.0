Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510619;
	b=1SOCDMaKmaKIERKeHRFR5+A+WHxllLrEROVoSFmmqaSQ2rQ6LBScrupqz23YoCGKdHZF
	 TMdKuvr9u8QjTFNUhfklwAcHwe8JrVdh0BeQype0gm3y6X16SG7b/PgSve8Jnm9q939Jl
	 z3Ucc7nNaxt4ZDuxAZAxfp9jESEIupfRjnE1tD9vPmzTmQ7EHvrS+9FGaYt4DWj0YoU6w
	 mvPH8/7uSkDxoeK9rB2iqCOf5rkQltUIC4uR8P4qKv7LHZN+Z63fRELSWdado95+2CNOa
	 fEO8v2+mYLFHi5gc8F0/ByrZ9lPMnd1IX+bJ6dvWBph04qorznyAOLsf44fubVZfrEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510619;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:X-Lms-Return-Path:
	 Content-Type:Cc:Content-Transfer-Encoding:In-Reply-To:X-Original-From:
	 To:Mime-Version:X-Mailer:Subject:Date:References;
	bh=pSJkx0kC26CK66Z1hRu8QAX9+WH8yvQeSXXQIlE7wts=;
	b=XDAudHBo19U3qGj6fInB9OuFhdGS5W5trMgILUa6K6ycczHL0Wu3NziG0FPfDx+xMKxh
	 AmowIVU6+Ayt5KKAqBXWdHzcSvBCZZy8gjUju6HSi79yIYcmnxypvGyHoXFrwwvSeEqyK
	 Uv76cjaKwK5+CZ7jcjaqpjw6/mucHEGBmoM7O/Hx3kZR/xZkR+2JvAhd+bECn8C1Xj8lB
	 eSZKafzESxuMhyueJ5nr69m5+WgIUS8uYGWTr2O5FJBX0N14fjSss9Y42KPQa9fD5Y+FN
	 r/r5KVRe9HKTGvqSbGfNoWwdLXRFdt89d2OBn49s2V5XhCWK+BsC3rNxIYBcrgaBtrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=MeHcX3U0;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21CA606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 12:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=MeHcX3U0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797510615; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=pSJkx0kC26CK66Z1hRu8QAX9+WH8yvQeSXXQIlE7wts=;
 b=MeHcX3U0ZndekRyWbfGjV3cIlH7U3+uv8PkzCdp3tOvWBkXOqDtZO5vGpJEMbGKw9GFNh6
 O7BnfHBjoZJ66n3RXA+Yo30Rkivqc+voXbsrhRtwVkhGUe4i5VN1tQjsG0WNn1VviUigKZ
 TtKym8AjbudQZ8ZxqCFudpBos6+errPe8hdMEM5j21RjGJzO0MqhbtoiGUmUIcnC30aY+v
 WyBRyUiEDXywaNpkjJshJh2di2emN0mk/5XmJdCs722hEJCQY9wULnSHyO7MaJ3yYviAaz
 mAD/U4Kl3+IvNGruDBQtfwMHhg1m0wD0yzBPDCEVAFAbCVFMwccEGuxHmeow9g==
From: "Wang Liang" <wangliang.w@bytedance.com>
Message-Id: <20261217122929.38361-2-wangliang.w@bytedance.com>
X-Lms-Return-Path: <lba+26b23d5d6+67a7c9+vger.kernel.org+wangliang.w@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <willemb@google.com>, 
	<horms@kernel.org>, <shuah@kernel.org>, 
	<linux-kselftest@vger.kernel.org>, 
	"wangliang.w" <wangliang.w@bytedance.com>
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261217122929.38361-1-wangliang.w@bytedance.com>
X-Original-From: Wang Liang <wangliang.w@bytedance.com>
To: <netdev@vger.kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.50.1
Subject: [PATCH net v2 1/2] vxlan: reset destination cache on MAC migration
Date: Thu, 17 Dec 2026 20:29:28 +0800
References: <20261217122929.38361-1-wangliang.w@bytedance.com>

From: "wangliang.w" <wangliang.w@bytedance.com>

When a learned MAC moves to another VTEP, vxlan_snoop() updates the
remote IP address without invalidating the remote destination's route
cache. Subsequent unicast packets can therefore use the previous VTEP's
cached route even though the outer destination address has changed.
If the two VTEPs require different underlay routes, this can prevent
unicast traffic from reaching the new VTEP.

Reset the destination cache before updating the remote IP address, as
vxlan_fdb_replace() already does. The reset lazily invalidates all per-CPU
entries without freeing cached routes in the receive path. This applies
to both IPv4 and IPv6 outer tunnels.

LLM assistance (TRAE) was used to review a supplied cache-invalidation
proposal against the VXLAN and dst_cache source. It affected the
one-line fix, the associated reproducer, and this changelog. Prompt
summary: verify cached-route behavior during learned-MAC migration,
prepare a minimal upstream fix and regression coverage, and validate it
before and after the change on a two-CPU VM.

A network-namespace reproducer confirmed the issue on an unpatched
upstream kernel: the FDB migrates correctly, but unicast delivery fails
after warming the caches on two CPUs. With this change, delivery
succeeds for IPv4 and IPv6 in both migration directions.

Fixes: 0c1d70af924b ("net: use dst_cache for vxlan device")
Cc: stable@vger.kernel.org
Signed-off-by: wangliang.w <wangliang.w@bytedance.com>
---
 drivers/net/vxlan/vxlan_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index d11028b37472..6ee071cd2d28 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -1482,6 +1482,7 @@ static enum skb_drop_reason vxlan_snoop(struct net_device *dev,
 				    "%pM migrated from %pIS to %pIS\n",
 				    src_mac, &rdst->remote_ip.sa, &src_ip->sa);
 
+		dst_cache_reset(&rdst->dst_cache);
 		rdst->remote_ip = *src_ip;
 		vxlan_fdb_notify(vxlan, f, rdst, RTM_NEWNEIGH, true, NULL);
 	} else {
-- 
2.50.1 (Apple Git-155)

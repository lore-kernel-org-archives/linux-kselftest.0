Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706892;
	b=u4BrKL5jHkTakjYat7X3TClCiumV7JUhfI8nNX+04O0DrcGCi33V/ol+nO4N7veFAMaH
	 fqHs6PCo6FcFMvuwHn65ly9PuBbpsFDNsqI8/lFBh3P48E9IAdk+8kGvFWH6RNNXuB2G7
	 wnPzbzRx3PPCoHcFrMzFvsOchyT2uKhO97E47hYcu3LVfg4WXTWga12GmT4QSqsMFD8AG
	 sWetTSI8+Z3dehxxzh7KXmM97KS/MjV70Uh3J/SqLblCACk3180EoI0XWB8RFAPBzUAj/
	 PWfhLAv0T0DDzlkmnORf9e6PvA5304f4lDybUVAuIX9F2uF5sX8frxlNh77kodhxJXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706892;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:Content-Type:
	 X-Lms-Return-Path:Content-Transfer-Encoding:References:Subject:Date:
	 Mime-Version:X-Mailer:X-Original-From:To:Cc:In-Reply-To;
	bh=pSJkx0kC26CK66Z1hRu8QAX9+WH8yvQeSXXQIlE7wts=;
	b=3O04+TqyP2TxCBnSffTDSya8rIUWZsNCm8qzrKzhRt1oXO2smpNW2wKYAOyw34zVmVYR
	 a5DU9HOdkr4asIBLuYg2rc8xnad9bW76mRIA0XfqT8X97rczs8UKLoJJbuxL/WuHg+QDH
	 /kYQGu32xnrBbiqChwLDIuKwGCmJ8E6OjI3Mgzs3oAwERenbwE8/t/2Vc50hCufQFequY
	 6zDsq2Iwv35SRXEZuPjyjIaAH2hjeVyG+/vpUX9v6h/8nTFwLVx9BshPW0HY8nvIp/z3V
	 WVVpWThzMvDA+kxIPONpbqqd+1caw3NPnrue2WnxPNsdYdR3ydbnRx4EN6lKchikagw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=eXzh6X5+;
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396EE606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 05:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=eXzh6X5+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796706889; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=pSJkx0kC26CK66Z1hRu8QAX9+WH8yvQeSXXQIlE7wts=;
 b=eXzh6X5+Ml1+3tLa28wo42wdSlZWayL0O3SNgSTglsrbhnJH4Ya+SlPkNm0hIY60uJy0FE
 DDciXFHkpbJXcUsTKCjL4yd2j7CFsei8imVUfQt/GwV6TEtWs2woyMPDWrBcYPkJqpBqsX
 AKj/CwTiyM16Nw9Vum3t/jmRO2BK5ITTzaylEkWy+ooSwu6W8Uxz8Hp6ySKiwHeMy934X6
 dpt9z9EfwDlLlXydRR3spRc4UrUA65VfWmrQ+5JXEa/QFhP9ZDesw6I8za+spWIyMJ7Ivw
 G9QA2wRnJwLP25R11tDGBlsLhk6y+z2qlRMdQ60Jd460xWw/mXARcQZ0GlPZCw==
From: "Wang Liang" <wangliang.w@bytedance.com>
Message-Id: <20261208051402.62287-5-wangliang.w@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b179248+8cbd57+vger.kernel.org+wangliang.w@bytedance.com>
Content-Transfer-Encoding: 7bit
References: <20261208051402.62287-4-wangliang.w@bytedance.com>
Subject: [PATCH net 1/2] vxlan: reset destination cache on MAC migration
Date: Tue,  8 Dec 2026 13:14:04 +0800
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
X-Original-From: Wang Liang <wangliang.w@bytedance.com>
To: <netdev@vger.kernel.org>
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <willemb@google.com>, 
	<horms@kernel.org>, <shuah@kernel.org>, 
	<linux-kselftest@vger.kernel.org>, 
	"wangliang.w" <wangliang.w@bytedance.com>
In-Reply-To: <20261208051402.62287-4-wangliang.w@bytedance.com>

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

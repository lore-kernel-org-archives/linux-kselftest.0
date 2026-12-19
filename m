Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679655;
	b=vkUdSoOMkHIDyV8LaXwH6TJS68vNahljIg4MFdw2drUHp6vOIWF3KlGtcF9GUtpl+KR9
	 +XRINF7OzSWyVOexYMBSY/KbDHoX7I2rtiiZHvbP5CvBT8H51FqG/Qkl3bC3EetYV5gZs
	 wy+2QQXncuYSILZQaQ/vrdhvLBvTcKjGlYk3kBWfbzK1Ma8bgmpVZxMKZ1H17lMWF39qY
	 PLXYtKnYPLSzHZhomGg1SnAO/XnJ3oyf2Vns4Y49hz2u4yY9dUi5kjDUv+u4dEbPAvy4a
	 Fz42eJwD5kgqM2gW8vH4vz6h/t4ubGjED3Ak06uVw4QXYy7un5RvDdZNNb7sFIaAtzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qxp0s4vldk7BnbtRPknzBIqKw2EY/0xyl6ozc28aPko=;
	b=Gl0rswhVaqQNAGV2F8d6z6Gvyf/MmxmbUZXR2WB5lIAAgvH/uHa3556QAy84OmA+jibZ
	 0TqdwKgDyJ93cMV2fBsf4DDqC8TOqUwEwhFo47Nvm7osvfL4q/xQ4mYqkLuuCyxQNZ5us
	 BqbS7XP7UaQUPzgN+rn3tbNu3Kxa9d4cutQHipaCGNorAfvZZTbfHSahIQr956NHdYZAo
	 Z4TvAij+35SXeR5cDC6kgd/yQ6EiireUzssd8I1L9JrcS30n86UYGUui4wYeAFhIUo+dl
	 6E+GNpZ7hA1Tn0kinTv0XlGbCvLLU7H+D8EJBtVeiOuAFyMO/8jQ6q28Y9ForARMcWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kK1BbD47;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7C1606A685
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 11:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE7C1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kK1BbD47
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c566cf8359cso433984566b.0
        for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 03:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679653; x=1798284453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxp0s4vldk7BnbtRPknzBIqKw2EY/0xyl6ozc28aPko=;
        b=kK1BbD47HesasBZCe7Sc5WhU5oRp4dCwUoMXfE1O9x0SpazGrIoRd3Wmwsdrs4ZPjB
         3H73B/VzVXF4v3sOhz5k+kOxjvgVpyQFs5fQdWOYrO+RcH0CNPg1NSHsm3Jc14FSnxjN
         Sw3NqvCya278EQzcmrXLa4SbADi+l2kPBELfRYvc0pIzPBRlhjb4rhveGXpRvf0/kSyC
         WSue6hLDYi/1acmWx19Jk59Lrc7Z8AoCBIAraZf2Mif79eQlzyl/7sZaRV/kEHRWxghw
         yK+5ymH7zhGQjKBRnK/RY8HFf+9hfwjejichDL+l1MOLqSUXNrfOV0rqlOng1xHD5QVT
         M07Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679653; x=1798284453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qxp0s4vldk7BnbtRPknzBIqKw2EY/0xyl6ozc28aPko=;
        b=RWVO3RIUPb8FFknwYPkK7ivfkBPZ1AuImH1DMSXlkbDENbBg7SGmzniK5OWMUnoiD5
         tUvizZc6hhg9nNGZGxwvtsp1aPO/agvloWGQXTwcJWja73E8s9Q/w0nodwNpokcA5sRR
         8CG7loRGzRESajm63gKIn0nCGyx48KRhcBb133YPSMQ2BRQ1oAQ/HAlVA/rrKaL/XPSu
         eAjAIO+qVgR2wl592MwEfnUvFf0ucjkdm7ZuxTgt/sc2aCQiUDL1Gz44Tunv1m5MJ3+G
         4SnCEfk0gPXSUZx1A7z8R6NkGMuylIxIHVI/QPwAuh+tgOj3nA1/fEt6VQUYAQ4o7dVl
         bv8Q==
X-Forwarded-Encrypted: i=1; AL+hErHf51d4172nSgNYZX1h8p1wQVMlPPLC+rNEJlzy01cNJQTdo/1c7kXzuDEeMcwZBe1m/GRDkhZ89eagSMOpIUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0tSQQitNrLq4dP412e0w5ZuwBa5m+BGB52kEP9LhnO4hfMbkV
	PI3QbZR7wgLS9XGjNJu3UJdHZpvZ9GIm2GnyXue6gg1Zr16kRS9H74D9qIhaAKOeaQ==
X-Gm-Gg: AZFdTZf0q0a3eO2Ndth49Ec+Q8UVvBicV/uIGMiooaG2M6Irr6sFKPu2BW8yg8cAOGg
	rHAUD/c9AezG+n7gF2cpYgZAhf+tgifXtyEFJ0zrPp/e2Gzi2tvKK70cPXAF9Kng/hFqURQ9Dvr
	P87p9Y/u14r5Dx/m3T3hT9LftDP4WWfglpU7UAIzJDVmkV9Lb6/rRjmNPNxHUaMegTx7eoCai3n
	1yt2BpJPk5ImI0qplunBeGqPvYi0tuHaypE8kJ3ayhZ0KYm8UzCb10any9QqDKS2GJ4E+WUk4Uz
	XyDDV/B3u8VBRUzpFILAKlFk8sQnsVrVVsak6pJoMvM8CmXzjb5FbxNZyaxX8ouLGaQsMZJla8b
	8n0oByw7d/Wh2DSZuE3pVJQEKojHpcTNZytVvSMGdXEaHzg3g3qZUNzCPQtXOHp8iCcwrXX+yaN
	/2lFiAvQogWM5jMgQ7mZ2Jjm8Aw+L9SQooLYM4CgbvsX19BZF20HekWKXlMg3WtNjXar4QcJ8wA
	VdXLDEDEkgl0VIoR9CnWs6ANDBXbzrMOiK2ZDQ/S3SHcAx0Wiw6JdmCdPChQfmni9FJmV63ytPT
	lfkRysrxauXEMBPr78Y1fvEOMSUNFghrxvolkdyU0hnP/4cOYTZ6FQHpwNj+ZxkMnp1wO5U0IRl
	TqdashaqJXDGXHPRmndscnSJP1E4g6EvbgTAKhiuQpZopxCLvmArRHQGSwvMd0P3KpnSOHr3eke
	LUSYGkwgNXgnbnzZrTJH60tOvILsTXWOrKnOi4M8xN5zDR3XkEMvlAvLoFEbn2NHjreT8CYR0VP
	APWOlm5CKs+QcCR83qRd1EkK1QToUu+MbLCfeMFhmar5pDf0MLXU6K8TVCfTIQ4r5KitDzsOmix
	Bg2px66FA3CHhplY+jKFmoeHsr0tjhyweA==
X-Received: by 2002:a17:907:660a:b0:c55:455d:18d1 with SMTP id a640c23a62f3a-c599c739334mr68127666b.35.1797679653034;
        Sat, 19 Dec 2026 03:27:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de47sm33560566b.70.2026.12.19.03.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:27:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Eric Woudstra <ericwouds@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Gleb Pesin <dormancygrace@gmail.com>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next v12 1/3] net: bridge: fill a forward path only to a port that forwards
Date: Sat, 19 Dec 2026 12:27:28 +0100
Message-ID: <20261219112730.2589380-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219112730.2589380-1-julius@bairaktaris.de>
References: <20261219112730.2589380-1-julius@bairaktaris.de>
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

br_fill_forward_path() resolves the destination port from the fdb and
checks only that the vlan exists on it. A port in STP blocking, learning
or disabled state, or an MST vlan that is not forwarding on it, still
gets a path, so the flowtable transmits straight to a port the bridge
itself does not deliver to (should_deliver()).

Add br_port_forwards(), the port and vlan part of should_deliver(), and
fill a path only to a port it accepts.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/bridge/br_device.c  |  2 +-
 net/bridge/br_forward.c | 26 ++++++++++++++++++++++++++
 net/bridge/br_private.h |  1 +
 3 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/net/bridge/br_device.c b/net/bridge/br_device.c
index 0a1ce9e59a4d4..f5860e88dbe95 100644
--- a/net/bridge/br_device.c
+++ b/net/bridge/br_device.c
@@ -402,7 +402,7 @@ static int br_fill_forward_path(struct net_device_path_ctx *ctx,
 		return -1;
 
 	dst = br_fdb_dst_port(f);
-	if (!dst)
+	if (!dst || !br_port_forwards(dst, path->bridge.vlan_id))
 		return -1;
 
 	if (br_vlan_fill_forward_path_mode(br, dst, path))
diff --git a/net/bridge/br_forward.c b/net/bridge/br_forward.c
index 321e63495548c..3015b28905bd4 100644
--- a/net/bridge/br_forward.c
+++ b/net/bridge/br_forward.c
@@ -31,6 +31,32 @@ static bool should_deliver_vlan(const struct br_fwd_dst *fwd,
 	return br_allowed_egress(nbp_vlan_group_rcu(fwd->port), skb);
 }
 
+/**
+ * br_port_forwards - whether a bridge port forwards a frame in a vlan
+ * @p: the destination port
+ * @vid: the vlan of the frame, 0 without vlan filtering
+ *
+ * The port and vlan part of should_deliver(), for a frame filtered at input.
+ * Called under RCU.
+ *
+ * Return: true if @p forwards a frame in @vid.
+ */
+bool br_port_forwards(const struct net_bridge_port *p, u16 vid)
+{
+	struct net_bridge_vlan *v;
+
+	if (!br_mst_is_enabled(p) && p->state != BR_STATE_FORWARDING)
+		return false;
+
+	if (!br_opt_get(p->br, BROPT_VLAN_ENABLED))
+		return !vid;
+
+	v = br_vlan_find(nbp_vlan_group_rcu(p), vid);
+
+	return v && br_vlan_should_use(v) &&
+	       br_vlan_state_allowed(br_vlan_get_state(v), false);
+}
+
 /* Don't forward packets to originating port or forwarding disabled */
 static __always_inline bool should_deliver(const struct br_fwd_dst *fwd,
 					   const struct sk_buff *skb)
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 4125289f72648..6e184fdf0f552 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1054,6 +1054,7 @@ int br_dev_queue_push_xmit(struct net *net, struct sock *sk, struct sk_buff *skb
 void br_forward(struct net_bridge_dst dst, struct sk_buff *skb,
 		bool local_rcv, bool local_orig);
 int br_forward_finish(struct net *net, struct sock *sk, struct sk_buff *skb);
+bool br_port_forwards(const struct net_bridge_port *p, u16 vid);
 void br_flood(struct net_bridge *br, struct net_bridge_vlan *v,
 	      struct sk_buff *skb, enum br_pkt_type pkt_type,
 	      bool local_rcv, bool local_orig);
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242691;
	b=mukylT60sKUZNQptgQLQhVhoCfNXdKRllE7hhdBV6R+yD383hVnyAEGAU+0HYpBw2zVC
	 n/QhJP22s6kIN++/m41BCa064JX4kvhi5x8a2TtOFbQQzelg0CqmP2poOYie55u3+OKzt
	 FZFOg8sdC36Y/B9yd8OkaHxYT58g27x8xBzLs7HkJMc4C+1OwVgPfWevkH2D99Hje/pOo
	 fBX4xwauKM9sr3a582dRRCZkzMNFeZpr8WoBgGcnJaZhcEBJaLPtbJFQTArbG98iT38qI
	 cpxLr/Sn5DFHIYFUY87Gl6VJgScMzBzJTBRdLR86b01GDJQMDgyPf0o+U8LbNIVysJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242691;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=o+CFlCKC0nwJgs1juWHCtAlOEC6Xh3Gt5mWJxZZKN7g=;
	b=MyxIuyhyA/oGMqRd92iu5CUH0yCWX3dB7NcCgVtdpuJuejl4lPuL7Y089ELmyz5yRV2I
	 PzgeSx6s9wMGQ24D1F/SvhIwi/UgkT2twWaRR51r9Q9OgcHaVdf+1XpR1wtLK+x62dLhD
	 ABsbkTeR2A/nTh5HJgsBF+bqOSt77eu+HXoO0dD+aonDDv3Z6gjcH6ielVW4t+cWZX/kF
	 07R7y3G88Ep8Tmqhwcfb/FxYA3KkRSmnQeZ/LE3U9drP7/ahZbnqfEIkzmmEAVT8kS56O
	 n7Ny0iAMrAHLZKO+HXbgXoI2MMtJn8VNCURMPR1JqSu27AoQqZzwoXIPFdUFPtY3uUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=BXpj7XcS;
	arc=none smtp.remote-ip=117.135.210.8
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594E6606A32D;
	Mon, 14 Dec 2026 10:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594E6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=BXpj7XcS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=o+
	CFlCKC0nwJgs1juWHCtAlOEC6Xh3Gt5mWJxZZKN7g=; b=BXpj7XcSvc3vBLwQeJ
	JeMxr6Pfj1RTh5HuGGrxA/j9s/EB3yF/HcxddIrBsRI8Yjpy7dJ8PE7O+soMU44c
	L7L/1N4/i6knPOUmlr5k9y1CVfKc7/KfqWiNwBtwKED9gD+wzahi2WoWxcjxIgQB
	bG6q/5xnQZ/lH+LEogml89bIs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXn8wYvx9r6MS0Ew--.17660S3;
	Mon, 14 Dec 2026 18:04:10 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: willemb@google.com,
	shuah@kernel.org,
	sd@queasysnail.net,
	netdev@vger.kernel.org,
	horms@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xiaolinkui@kylinos.cn
Subject: [PATCH net v2 1/3] vlan: saturate VLAN_HLEN subtraction in the MTU limit
Date: Mon, 14 Dec 2026 18:04:04 +0800
Message-Id: <20261214100406.2291385-2-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214100406.2291385-1-xiaolinkui@126.com>
References: <20261214100406.2291385-1-xiaolinkui@126.com>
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
X-CM-TRANSID:_____wDXn8wYvx9r6MS0Ew--.17660S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr17Zw4DXw4fJr4kZF1xAFb_yoW5tFy7pr
	yDAFW7JrWktF9YvF109an5WF4SqF1kt3y0yrnYy3WFyw45GFySqFW8Ka9xGr1jvFWkWFy3
	tFsrZr4jkF4DKF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uy5lnUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBlRqYb2sfvxqjqQAA3j

From: Linkui Xiao <xiaolinkui@kylinos.cn>

vlan_dev_change_mtu() and vlan_newlink() compute the largest MTU a VLAN
may use over its lower device as real_dev->mtu - VLAN_HLEN when the
lower device cannot offload the VLAN header (macsec). The subtraction
is unsigned and does not saturate.

macsec sets min_mtu to 0 and macsec_change_mtu() only checks the upper
bound, so the lower MTU can legitimately end up at or below VLAN_HLEN:

  ip link set macsec0 mtu 2
  ip link add link macsec0 name v type vlan id 10

v then gets MTU 4294967294 (0xfffffffe), above its own max_mtu of
ETH_MAX_MTU, and "ip link set v mtu 9000" passes the -ERANGE check as
well. Both values were confirmed on an unpatched kernel.

Add a vlan_max_mtu() helper in vlan.h that performs the
netif_reduces_vlan_mtu() check and saturates the subtraction at 0, and
use it in both places. A VLAN created over such a macsec device now
gets MTU 0, and oversized manual MTU changes are rejected with
-ERANGE. The two propagation paths are converted to the helper by the
next patch, so all four sites compute the limit the same way.

The wrap was reported by the Sashiko AI review of v1 and confirmed with
the reproducer above. The fix was developed with the help of an AI
coding assistant (Codex CLI). Build tested; the selftest in patch 3
covers this case and fails on an unpatched kernel.

Fixes: 18d3df3eab23 ("vlan: use a valid default mtu value for vlan over macsec")
Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
---
 net/8021q/vlan.h         | 10 ++++++++++
 net/8021q/vlan_dev.c     |  5 +----
 net/8021q/vlan_netlink.c |  3 +--
 3 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/net/8021q/vlan.h b/net/8021q/vlan.h
index 4930e6e86109..c23704e2a04b 100644
--- a/net/8021q/vlan.h
+++ b/net/8021q/vlan.h
@@ -115,6 +115,16 @@ static inline netdev_features_t vlan_tnl_features(struct net_device *real_dev)
 	return 0;
 }
 
+static inline unsigned int vlan_max_mtu(struct net_device *real_dev)
+{
+	unsigned int max_mtu = real_dev->mtu;
+
+	if (netif_reduces_vlan_mtu(real_dev))
+		max_mtu = max_mtu > VLAN_HLEN ? max_mtu - VLAN_HLEN : 0;
+
+	return max_mtu;
+}
+
 #define vlan_group_for_each_dev(grp, i, dev) \
 	for ((i) = 0; i < VLAN_PROTO_NUM * VLAN_N_VID; i++) \
 		if (((dev) = __vlan_group_get_device((grp), (i) / VLAN_N_VID, \
diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
index 401ae08f16f4..c51a6b9b1256 100644
--- a/net/8021q/vlan_dev.c
+++ b/net/8021q/vlan_dev.c
@@ -179,11 +179,8 @@ static netdev_tx_t vlan_dev_hard_start_xmit(struct sk_buff *skb,
 static int vlan_dev_change_mtu(struct net_device *dev, int new_mtu)
 {
 	struct net_device *real_dev = vlan_dev_priv(dev)->real_dev;
-	unsigned int max_mtu = real_dev->mtu;
 
-	if (netif_reduces_vlan_mtu(real_dev))
-		max_mtu -= VLAN_HLEN;
-	if (max_mtu < new_mtu)
+	if (vlan_max_mtu(real_dev) < new_mtu)
 		return -ERANGE;
 
 	WRITE_ONCE(dev->mtu, new_mtu);
diff --git a/net/8021q/vlan_netlink.c b/net/8021q/vlan_netlink.c
index 8c0c33cff453..47fdb14fe086 100644
--- a/net/8021q/vlan_netlink.c
+++ b/net/8021q/vlan_netlink.c
@@ -178,8 +178,7 @@ static int vlan_newlink(struct net_device *dev,
 	if (err < 0)
 		return err;
 
-	max_mtu = netif_reduces_vlan_mtu(real_dev) ? real_dev->mtu - VLAN_HLEN :
-						     real_dev->mtu;
+	max_mtu = vlan_max_mtu(real_dev);
 	if (!tb[IFLA_MTU])
 		dev->mtu = max_mtu;
 	else if (dev->mtu > max_mtu)
-- 
2.25.1


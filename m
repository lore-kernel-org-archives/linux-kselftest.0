Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192652;
	b=uF5drh/SB8LWYfbjIdboyv1MY+K8PridCPhFBAJ8h568+tEqrdFAL2bBX2RzGUFNYzh5
	 sgVuhy7XNnQylok0A7xbGbE3cnUYix7m42qvLcvLp7D/f6bNwZhTA3tCauO94F9GqCBr2
	 BFQrpjO7gpzTW8JXduegcInahzh3/ES9k64qBKLk7M1Rc9PF5oPqgn7dU/CrEbseFQz5K
	 LBISxUjTpTKxEyymt/uiGNnPdXzpiug4W1cklMxkd6vOXsRfNiMmwLiJ9s+Ldlls0IE+v
	 iEirgwqC0Q/zhLN59/4lEv3GXd54UOwFmoqyOm2OCptqfbnTqvlmCg0ePInrk4HrZmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192652;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=94UGm1dV8IT/RWlbj+3v0Lez+h28x6/AbWr55LofHEE=;
	b=rVvZv89TLSHzzQvzeZoAbDfHsww1FD9ZMnAY53qRn4el6ZltnpHv1ZdLJuioCzs9ghDP
	 G/MpPxfs5nwEmAsr54xPMHeS+CrPKaAKAwXBXEYbBhEATiTvYNxmTBcw0+o/VEtT7nnmy
	 y6JDWM8BfY0LwbjREzq75kdHMsZLEkNRkyikVkLrY732oIV2aLtrmUm93nL9bQMXM0Ble
	 bqgHw79CBsbjZOT9Yph/T0c52vdtgqCW/2OV/r7fuCk50wjT1KvJbth4kw4MTN9EHo8HX
	 fejAMV8ZgLoZ9lDjC/rYgPO6gu5ewzqMgiYzE49HAjHRXnYl0ZZvcEAx9OSPzrRj1tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=RbJvO5C9;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E97A606A31A;
	Fri, 25 Dec 2026 09:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E97A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=RbJvO5C9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=94
	UGm1dV8IT/RWlbj+3v0Lez+h28x6/AbWr55LofHEE=; b=RbJvO5C9sYLsD5hr7m
	FuCuS4mWi85m9JlM+RdTufzwnUDJmyBBpacm9Iv9wLA37WgDC5+DDNnlbnOuILR3
	QvImz31o/0PzhmalijPxaxmUkh1N33f5sAZf3APt2A8D85ZKTJwArbxrXFlGv9eq
	71pq9KsqafIVbmUyEiPno9tlA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3X63ePS5rMwWxCg--.17277S3;
	Fri, 25 Dec 2026 17:56:49 +0800 (CST)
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
Subject: [PATCH net v3 1/3] vlan: saturate VLAN_HLEN subtraction in the MTU limit
Date: Fri, 25 Dec 2026 17:56:42 +0800
Message-Id: <20261225095644.186852-2-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225095644.186852-1-xiaolinkui@126.com>
References: <20261225095644.186852-1-xiaolinkui@126.com>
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
X-CM-TRANSID:_____wD3X63ePS5rMwWxCg--.17277S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr17Zw4DXw4fJr4kZF1xAFb_yoW5KF4kpr
	yDAF47XrWktF9Yvw1v9an5WF4SqF4kt3y0yrn0y3WFyw4UXFySqFW8Ka9xGr1jvFWkWFy3
	tFsrZr4jkF4DKF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uyc_-UUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBqQHtxGsuPeGdUwAA3W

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

The wrap was confirmed with the reproducer above. The fix was
developed with the help of an AI coding assistant (Codex CLI). Build
tested; the selftest in patch 3 covers this case and fails on an
unpatched kernel.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179690193271.3148.7137054189173343652@kernel.org/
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


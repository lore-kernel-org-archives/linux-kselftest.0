Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708998;
	b=IzUxLgxE+msWJ/sQoJHM9HqqD5ffQHfzSY2bra7d5g/56EY97P/8R8Z8h25WAS/furtM
	 La3NIbqP2nssI6TsIdacULPLox341BHEukfCcjzOpplsAtcZtbPn7feGrcxYryQqVioZl
	 x47BQfd0jKFFeMSPNWQHblbnY5HU/elRPu/JEiOWeH5DBVljDPKVb44HIjDywVYl6LQSa
	 S8htRRivHq3XbCfHB0wDFuCwuwhIDdq+HFjbaVDdu1kmC3iW69mrWC3yQ1nvQHMrlus2R
	 tsiiTyYxaOdyqwex8qMIyQEjfh3CTAHNQJvdakQjBZk5IIcWhO2tBVqzKOCx/dhv25g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708998;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=OHXOpjLuJZE5HLBtM70MNcdOGMUtvkinzgpduLOHwHA=;
	b=EIA9tKG14CAfwwfhnHO2AbbVYJS6i6Pw20iwVObq3zYpxSwNLNAWfg65OmPhfWMnBQ6h
	 jYBYRiQb2dzhT+1pKZl6srrf4aq52m3NyPBaIGb4d9su8C7tXfb7Y4mPHIv5vlHIoMXgI
	 6092wbZpagcYAlASPkC3JKXFqQrjOSMNdyiUpka/cwZKlOpH8aR/Fcjf0G8F0LytIW19A
	 lZM/pGuBZsHGaIiYSeJqZ+rZMxfEn2yl79ktb+qFJ2c80S5UsLxrpSPXv9kKJXFgtKBOj
	 2GMzVbKnOeQYq+KLKFZOeVk4qelx1pnBru6VTVLDD44/fg2oUJMw7+EWupo3sfWTT5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=neIcERmE;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B9E606A31F;
	Thu, 31 Dec 2026 09:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B9E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=neIcERmE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=OH
	XOpjLuJZE5HLBtM70MNcdOGMUtvkinzgpduLOHwHA=; b=neIcERmEXoaJCWSmA8
	5REQTLgUAm95EiEwKSmlVSn/xEwjcaG8hX2oDBad+q69bvxYjigKsDJY+0Zwk2mD
	j7SF5CqgX+0Tuw2ATI/7bbb4iJvfgARIk3e0NHZHD08bfirFJevv1ZnOmp4ObQ6C
	Fjk4i6jfAhg/f4SWUu+fziugQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3LwDQHjZrjO_PFw--.55515S3;
	Thu, 31 Dec 2026 17:22:27 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	shuah@kernel.org,
	sd@queasysnail.net,
	horms@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xiaolinkui@kylinos.cn,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net v4 1/3] vlan: fix MTU limit and propagation over macsec
Date: Thu, 31 Dec 2026 17:22:18 +0800
Message-Id: <20261231092220.3157792-2-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231092220.3157792-1-xiaolinkui@126.com>
References: <20261231092220.3157792-1-xiaolinkui@126.com>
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
X-CM-TRANSID:_____wD3LwDQHjZrjO_PFw--.55515S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxtrW5AF17AFW5WryxXrWxXrb_yoW3WrWrpF
	W0kF9rKrWktasY9F1v9w48WF1Fqw4kJw4IkrnYy3WFk3y5XFyfZrW0ga9xGFy8ZFWvyFy5
	tFsrZr4DKF4DCF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UVrWwUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBlBMk+ms2HtOkVQAA34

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

The automatic MTU shrink propagation does not enforce the limit
either: vlan_device_event() only schedules VLAN_WORK_MTU when
vlandev->mtu > dev->mtu, and vlan_dev_work() clamps to real_dev->mtu.
For a macsec lower device that target is rejected by
vlan_dev_change_mtu() with -ERANGE, the error is ignored, and the VLAN
device keeps an MTU that the lower device can no longer carry,
blackholing full-size packets:

  ip link add lower0 type dummy
  ip link set lower0 up mtu 1500
  ip link add link lower0 name macsec0 type macsec encrypt off
  ip link set macsec0 up
  ip link add link macsec0 name vlan10 type vlan id 10
  ip link set vlan10 up
  ip link set lower0 mtu 1400
  # macsec0 clamps to 1368, vlan10 stays at 1464 instead of 1364

Add a vlan_max_mtu() helper in vlan.h that performs the
netif_reduces_vlan_mtu() check and saturates the subtraction at 0, and
use it in vlan_dev_change_mtu(), vlan_newlink() and both propagation
paths, so all four sites compute the limit the same way. A VLAN
created over such a macsec device gets MTU 0, oversized manual MTU
changes are rejected with -ERANGE, and the propagation paths clamp to
vlan_max_mtu(real_dev) whenever the VLAN MTU exceeds it.

When the macsec MTU drops to VLAN_HLEN or below, the saturated limit is
0, which is a valid VLAN MTU: vlan_setup() sets min_mtu to 0. Clamping
existing VLANs to 0 keeps creation, manual changes and propagation
consistent, and preserves the pre-existing clamp-to-0 behavior for a
macsec device at MTU 0. Lower devices that do not reduce the VLAN MTU
keep following real_dev->mtu, including down to 0.

The limit enforcement and the propagation paths are changed in a
single patch on purpose: converting only vlan_dev_change_mtu() first
would make the propagation clamp fail for macsec MTUs 1 to 3, which
used to succeed through the wrapped limit, leaving a bisection window
with an oversized VLAN MTU.

The netif_set_mtu() return value in vlan_dev_work() stays ignored:
with the propagation paths and vlan_dev_change_mtu() computing the
same limit, the -ERANGE failure described above can no longer occur.
A clamp can still fail silently, e.g. when a notifier vetoes the change
(netif_set_mtu() only logs errors that carry an extack message), and
the VLAN then keeps its old MTU as before. Do not add a print here: an
unratelimited one could be triggered repeatedly from userspace. Update
the VLAN_WORK_MTU comment to match the new behavior.

Both issues were confirmed with the reproducers above on an unpatched
kernel. The fix was developed with the help of an AI coding assistant
(Codex CLI). Build tested; the selftest in patch 3 covers these cases
and fails on an unpatched kernel.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179690193271.3148.7137054189173343652@kernel.org/
Closes: https://lore.kernel.org/netdev/179854006632.2435140.7600000369400430933@kernel.org/
Fixes: 18d3df3eab23 ("vlan: use a valid default mtu value for vlan over macsec")
Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
---
 net/8021q/vlan.c         |  7 +++++--
 net/8021q/vlan.h         | 12 +++++++++++-
 net/8021q/vlan_dev.c     | 13 +++++++------
 net/8021q/vlan_netlink.c |  3 +--
 4 files changed, 24 insertions(+), 11 deletions(-)

Tested on v7.4-rc6 (x86_64 VMware VM): the four bug-detecting selftest
cases fail without the fix and all five cases pass with the full
series. The full selftest output is included below the --- line of
patch 3, and the manual verification of the legacy ioctl creation
path in patch 2.

diff --git a/net/8021q/vlan.c b/net/8021q/vlan.c
index ec9a7cc8afc74..de146e27ba814 100644
--- a/net/8021q/vlan.c
+++ b/net/8021q/vlan.c
@@ -415,14 +415,17 @@ static int vlan_device_event(struct notifier_block *unused, unsigned long event,
 		}
 		break;
 
-	case NETDEV_CHANGEMTU:
+	case NETDEV_CHANGEMTU: {
+		unsigned int max_mtu = vlan_max_mtu(dev);
+
 		vlan_group_for_each_dev(grp, i, vlandev) {
-			if (vlandev->mtu <= dev->mtu)
+			if (vlandev->mtu <= max_mtu)
 				continue;
 
 			netdev_work_sched(vlandev, VLAN_WORK_MTU);
 		}
 		break;
+	}
 
 	case NETDEV_FEAT_CHANGE:
 		vlan_group_for_each_dev(grp, i, vlandev)
diff --git a/net/8021q/vlan.h b/net/8021q/vlan.h
index 4930e6e861091..a8eae98e11078 100644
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
@@ -126,7 +136,7 @@ void vlan_filter_drop_vids(struct vlan_info *vlan_info, __be16 proto);
 /* netdev_work events propagated from the real device, see vlan_dev_work(). */
 enum {
 	VLAN_WORK_LINK_STATE	= BIT(0), /* sync up/down with real_dev */
-	VLAN_WORK_MTU		= BIT(1), /* clamp mtu to real_dev's */
+	VLAN_WORK_MTU		= BIT(1), /* clamp mtu to vlan_max_mtu(real_dev) */
 	VLAN_WORK_FEATURES	= BIT(2), /* re-inherit real_dev features */
 };
 
diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
index 401ae08f16f47..768a8fe1dd19a 100644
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
@@ -1096,8 +1093,12 @@ static void vlan_dev_work(struct net_device *vlandev, unsigned long events)
 		}
 	}
 
-	if ((events & VLAN_WORK_MTU) && vlandev->mtu > real_dev->mtu)
-		netif_set_mtu(vlandev, real_dev->mtu);
+	if (events & VLAN_WORK_MTU) {
+		unsigned int max_mtu = vlan_max_mtu(real_dev);
+
+		if (vlandev->mtu > max_mtu)
+			netif_set_mtu(vlandev, max_mtu);
+	}
 
 	if (events & VLAN_WORK_FEATURES)
 		vlan_transfer_features(real_dev, vlandev);
diff --git a/net/8021q/vlan_netlink.c b/net/8021q/vlan_netlink.c
index 8c0c33cff4539..47fdb14fe0866 100644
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


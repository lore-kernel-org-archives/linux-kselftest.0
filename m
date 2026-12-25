Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192661;
	b=yCiYrIMIfFHvqfW4WMlKapHzs3NOiovfEyACB+kIXaErswyvdcNQOGXfzgGfN5cVbNu6
	 5qufX+hYeX+2sv+N6dIGQjonExydyXQoQgUO/Amgk4YB5qzOYKXHLHU//ZylYT3tFPUOI
	 9+JoHo+tEPqe3TziOFV31z/2Tpu6MWH3ZBDBKH4xQJgzmgr8u/Kcgoo8Q7gdR+NLoOpQC
	 oklQrzdtU8IR8fpatVTIstJ7KRTnrANCPXUi9aRu8LkENhWfONHF543ds7dApzxxO+LBf
	 Uvq9XuT3Rg6vxeoA89OGJ3SXJvBles+C1BrS/iNQ5pEcNvCvh26BXXn0SlyRqFQbLSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192661;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=E9OKZjyCJ759QE3aI+3D53e/EPhftoJ4Ajw2s8wAZdQ=;
	b=hdh6akBRDo/ii3599Zc7tOZz3LHpmWuFvwjDp9MZdhYf5z0+pMMCS1xCu87WFTqIQNyz
	 cFQHrLHg3MFwG3tyuCnB83Nycaeo6i2liRb/eYQplJeBs6JHgdmoPqie37eAB5ABDhNyO
	 R+tnipjE20kHnj8eard6czEvs3k1DmZmbhTR5jK4kjwQ+XpQNs+IEPdd2hd6k/nV6DSx3
	 UgJPBHnwmVDe+bcHxdOzK8a7+PipJ5CZFAtRU7ZezXT5TPSieKg3lg7BjN0XpHA81nwKs
	 sDjaGtEpRMACThqv9cWE44HxPUet7k6aJk0DF0Jvgr51s7f06pLvqMbuv4n0O/q5FnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=pGwRvUsS;
	arc=none smtp.remote-ip=117.135.210.8
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05AE606A31A;
	Fri, 25 Dec 2026 09:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=pGwRvUsS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=E9
	OKZjyCJ759QE3aI+3D53e/EPhftoJ4Ajw2s8wAZdQ=; b=pGwRvUsSLiXCcdRIde
	cLovjDKiejnEI97RCcrF1FTd/d2flFMHZ5Iibkn5FFSJARrsQGjl//gQvmIjXdCT
	NN5ePh+ErWnlU1E6MawwNwLRXhPRbO7sxUVvn4cv2sRn0xbkUPNSgCzAP6Wc7fxB
	17LhHEeM3niZXI8rRnkiYEu3Q=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3X63ePS5rMwWxCg--.17277S4;
	Fri, 25 Dec 2026 17:56:50 +0800 (CST)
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
Subject: [PATCH net v3 2/3] vlan: fix MTU propagation over macsec
Date: Fri, 25 Dec 2026 17:56:43 +0800
Message-Id: <20261225095644.186852-3-xiaolinkui@126.com>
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
X-CM-TRANSID:_____wD3X63ePS5rMwWxCg--.17277S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw15Gr4DuFWkKw45Kr13XFb_yoWrAr4UpF
	W8GF9xKrWktasa9Fs7tw48Xr10gr4kJw4Fkr98Aa1rC398JFyfurWrKasxGFyUXFWvyFW5
	J39rXr1kWF4DGF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U9IDcUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBlQLtxGsuPeKzhgAA3R

From: Linkui Xiao <xiaolinkui@kylinos.cn>

A VLAN over macsec can use at most real_dev->mtu - VLAN_HLEN bytes,
because macsec cannot offload the VLAN header. vlan_newlink() and
vlan_dev_change_mtu() enforce this limit, but the automatic MTU shrink
propagation does not: vlan_device_event() only schedules VLAN_WORK_MTU
when vlandev->mtu > dev->mtu, and vlan_dev_work() clamps to
real_dev->mtu. For a macsec lower device that target is rejected by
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

Compute the effective limit with vlan_max_mtu() in both propagation
paths and clamp to it whenever the VLAN MTU exceeds it. When the macsec
MTU drops to VLAN_HLEN or below, the saturated limit is 0, which is a
valid VLAN MTU: vlan_setup() sets min_mtu to 0 and vlan_newlink()
already assigns 0 to a VLAN created over such a macsec device. Clamping
existing VLANs to 0 as well keeps creation, manual changes and
propagation consistent, and preserves the pre-existing clamp-to-0
behavior for a macsec device at MTU 0. Lower devices that do not reduce
the VLAN MTU keep following real_dev->mtu, including down to 0.

Do not add a warning on netif_set_mtu() failure: it already reports
validation errors through net_err_ratelimited(), and an extra
unratelimited print here could be triggered repeatedly from userspace.
Update the VLAN_WORK_MTU comment to match the new behavior.

This issue was found and the fix developed with the help of an AI
coding assistant, and confirmed with the reproducer above on an
unpatched kernel.

Fixes: 18d3df3eab23 ("vlan: use a valid default mtu value for vlan over macsec")
Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
---
 net/8021q/vlan.c     | 7 +++++--
 net/8021q/vlan.h     | 2 +-
 net/8021q/vlan_dev.c | 8 ++++++--
 3 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/net/8021q/vlan.c b/net/8021q/vlan.c
index ec9a7cc8afc7..de146e27ba81 100644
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
index c23704e2a04b..a8eae98e1107 100644
--- a/net/8021q/vlan.h
+++ b/net/8021q/vlan.h
@@ -136,7 +136,7 @@ void vlan_filter_drop_vids(struct vlan_info *vlan_info, __be16 proto);
 /* netdev_work events propagated from the real device, see vlan_dev_work(). */
 enum {
 	VLAN_WORK_LINK_STATE	= BIT(0), /* sync up/down with real_dev */
-	VLAN_WORK_MTU		= BIT(1), /* clamp mtu to real_dev's */
+	VLAN_WORK_MTU		= BIT(1), /* clamp mtu to vlan_max_mtu(real_dev) */
 	VLAN_WORK_FEATURES	= BIT(2), /* re-inherit real_dev features */
 };
 
diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
index c51a6b9b1256..768a8fe1dd19 100644
--- a/net/8021q/vlan_dev.c
+++ b/net/8021q/vlan_dev.c
@@ -1093,8 +1093,12 @@ static void vlan_dev_work(struct net_device *vlandev, unsigned long events)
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
-- 
2.25.1


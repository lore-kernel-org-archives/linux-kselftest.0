Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242696;
	b=TarlN2fh7kSqXChq9lGxnlEyGOOB8tiRJ6YOJ098w4fSYzaiAXTXOkgs9VfWOfHGHZ0j
	 O+XHFUyLgezxXzKJwXx2xQjDzCNJQiS0nF1TwWRrHloxIDpSPBvQhBGUrojPzgvbS/TY/
	 S5VGVFmCsVswSCBDHUqHFLvWMfZuYikeKVUZ9Yb+CCwmU6M2Q9pf7BGkqyi84pahk4jr+
	 isTzQPNYyGVYW0WT4vJtOEGJ1uKFEOzTmOZmdWllkyUniho/8irbDj7/dg7Wh5hTskFu4
	 OJCXZPZXEt4E0HpfV24DuFoc/Cc8hhOTR9Q20qmepqLlg9kv6R1+nUEwUXgv7OGehcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242696;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=SyhceBORbtvGk/4oI3yHSt+HdrOxPLKYmrWzVoV3nao=;
	b=3GZ1nHdhWRnSnp4hmF4SIDsPg7WSDqS5+d8VXUj5BGMbJu5mbUcIoRFIvcmcwzglARrW
	 GFRaSJCF8cf5uSFtS/SIGDzTMnyZDIfgsJ4giMoZ1Ki9hcF6sFKJSzwOd6gJA4ECpcR8q
	 N/4B4I1Kfs04WKcIjn++jOmb5AWUHcsDhFi4TEgF7UwrZTjgt4Ei91WzVN2xIQkrDs6HH
	 AUx9X+j/qsYCIvXb42ps9EKIckrwlHGu16E4fpgdW9s6GCJvWt0pjyj5zSPG3QGxxXSuZ
	 CJ5Cyn4lMw0k7J9GqZjVkU8qrAtJQeIFW0KPCDy6YboV05ju5llYnJTKqMPLNwSnbtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=TyDqulrk;
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1394606A32D;
	Mon, 14 Dec 2026 10:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1394606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=TyDqulrk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Sy
	hceBORbtvGk/4oI3yHSt+HdrOxPLKYmrWzVoV3nao=; b=TyDqulrkFzc+xqX9Iw
	vTTKc6v6VDC8Gp1VllIQtDwFAZ+RjxmFBwl56rhjx2MmgXlge/z6QS/HhKWEtoiA
	+6pstkKPRUgzvUIwCLj0Eujnu9KnI3Rys/RYOAPEzLQZXnA4grv67499BpjBp2gx
	D3N7q6Ko53xKQFmN2tRQzC3Es=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXn8wYvx9r6MS0Ew--.17660S4;
	Mon, 14 Dec 2026 18:04:11 +0800 (CST)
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
Subject: [PATCH net v2 2/3] vlan: fix MTU propagation over macsec
Date: Mon, 14 Dec 2026 18:04:05 +0800
Message-Id: <20261214100406.2291385-3-xiaolinkui@126.com>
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
X-CM-TRANSID:_____wDXn8wYvx9r6MS0Ew--.17660S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw15Gr4Duw1UXr4ktr48tFb_yoWrXF4kpF
	W8CF9xKrWktasa9Fn2qw48Xr10gr4kJws5Cr95Aw4rC3y5JFyfurWrK3ZxGFWUXFWvyFW5
	J39Fvr1kWF4DGF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U92-5UUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBlRuYb2sfvxujwQAA3L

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
paths. When the lower device reduces the VLAN MTU and the saturated
limit is 0, there is no meaningful clamp target, so leave the VLAN MTU
alone. Limit this skip to netif_reduces_vlan_mtu() devices so that
other lower devices reaching MTU 0 (e.g. dummy) still clamp their VLANs
to 0 as before. Do not add a warning on netif_set_mtu() failure: it
already reports validation errors through net_err_ratelimited(), and
an extra unratelimited print here could be triggered repeatedly from
userspace. Update the VLAN_WORK_MTU comment to match the new behavior.

This issue was found and the fix developed with the help of an AI
coding assistant (Codex CLI), and confirmed with the reproducer above
on an unpatched kernel.

Fixes: 18d3df3eab23 ("vlan: use a valid default mtu value for vlan over macsec")
Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
---
 net/8021q/vlan.c     | 7 +++++--
 net/8021q/vlan.h     | 2 +-
 net/8021q/vlan_dev.c | 9 +++++++--
 3 files changed, 13 insertions(+), 5 deletions(-)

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
index c51a6b9b1256..369aa3cf84e6 100644
--- a/net/8021q/vlan_dev.c
+++ b/net/8021q/vlan_dev.c
@@ -1093,8 +1093,13 @@ static void vlan_dev_work(struct net_device *vlandev, unsigned long events)
 		}
 	}
 
-	if ((events & VLAN_WORK_MTU) && vlandev->mtu > real_dev->mtu)
-		netif_set_mtu(vlandev, real_dev->mtu);
+	if (events & VLAN_WORK_MTU) {
+		unsigned int max_mtu = vlan_max_mtu(real_dev);
+
+		if (vlandev->mtu > max_mtu &&
+		    (max_mtu || !netif_reduces_vlan_mtu(real_dev)))
+			netif_set_mtu(vlandev, max_mtu);
+	}
 
 	if (events & VLAN_WORK_FEATURES)
 		vlan_transfer_features(real_dev, vlandev);
-- 
2.25.1


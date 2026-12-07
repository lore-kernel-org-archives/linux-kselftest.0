Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631715;
	b=ZSAe9biGHIHNy1Z2OneXEF2QUnfgIxjYLBNhMDz88uyNfDYJ162HQ/mzmvPjkg3RNdHz
	 A4Z7bGVImLH5gDnFjq+1sBop5SkSfyeo/9qBAJMoJHZrbQN3z/u+3oO9yw3jEx+5weANJ
	 sKVHcC4/BBQyBNVyQerLthkYYBOJiseQIcCDt62gG94NpnmpUvPnHsSaj/+ZaYZ1oauQL
	 o1jJPUDIp9BKJNKTZuHMj50wDhgw0RAbygrwjsxAhNSpBdhW6WCVMKcAXGNJ0z/X7/qE6
	 9KDzk9B77IoxFIJaYdBRTksF6zPXcrwDOZ9yHNHviG6etDE+bwhL5WeP8mwhDM/KLtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631715;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=j4Xigas6z8/SaLUOdoDcIxvGCmpWW6tlR3XIXeOiXOI=;
	b=UaEkgbiN3Bofvsuz2NCRySVC6xO8d4m29JxYCWfbNT7D1OZXyCNx4I27schFDgOUQ0Qg
	 mWkfyAnsipfojA6QkAshAMp4SPvCkRVH+04y715L8ljKd4eSxulBHjNa4/sAJFV3zv8oO
	 mABje8GywfYyph5uIWwtgyhnqOsQYbXlksmhO7fmSr84TT1aXvcYWY+oIqqckbhg1un6h
	 EGy4WfSwIC+ooIEHBIEXFC1JHTVTI3pIedz6Cta56oaSp+1tWusb/Hh0q0MXU31L8N1Ja
	 DsMOkMTBgHvm+mv7OWWkqr+kkVukf1yyMcpJa49qwWzrjlTin587ezzwvPnTq57HjAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b="Lqnk/e+3";
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201CD606A31D;
	Mon,  7 Dec 2026 08:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 201CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Lqnk/e+3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=j4
	Xigas6z8/SaLUOdoDcIxvGCmpWW6tlR3XIXeOiXOI=; b=Lqnk/e+3exIqBSZaWZ
	2EWyNMzRX1Hui5gSxy1Wpe39ainv4+jbEa1/IOGKygc4fIaiPVWawuUZOrpqLjmW
	4EGAZzNYnKkRs8LkgK4unVhyhUySnCe8yuBBXhIGMpWSx2qmSfuc1dtDBHJUeKk9
	QaJdjmV5d1flWWVG4CG8p3Qcg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3f6xjbBZr8Q2FEA--.51195S3;
	Mon, 07 Dec 2026 16:20:54 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linkui Xiao <xiaolinkui@kylinos.cn>
Subject: [PATCH net 1/2] vlan: fix MTU propagation over macsec
Date: Mon,  7 Dec 2026 16:20:49 +0800
Message-Id: <20261207082050.1768398-2-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261207082050.1768398-1-xiaolinkui@126.com>
References: <20261207082050.1768398-1-xiaolinkui@126.com>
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
X-CM-TRANSID:_____wD3f6xjbBZr8Q2FEA--.51195S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw15Gr4xJr43ur13Xr13urg_yoWrJw4xpa
	yUKFy3KrWkta4SkFyxtw48Wr1Fqa1xJws5Ar9Iyw4rC345JF93WrW0gFnxGFyUXFWkAay5
	JrZF9r1UWF4DCF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uga9-UUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBqQeUa2sWbGe71QAA3J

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

Compute the effective limit in both paths, mirroring
vlan_dev_change_mtu(). macsec has min_mtu 0, so the lower device MTU
can legitimately end up at or below VLAN_HLEN: saturate the subtraction
at 0 to avoid the unsigned wrap-around, and skip the clamp when the
result is 0. There is no meaningful MTU to clamp to once the lower
device cannot carry even a VLAN header, so leave the device alone
rather than setting a degenerate zero MTU. Warn if netif_set_mtu()
fails (a notifier veto or -ENODEV) instead of dropping the error
silently.

This issue was found and the fix developed with the help of an AI
code review agent (Codex CLI), and confirmed with the reproducer
above.

Tested with the reproducer on v7.4-rc1 in a VM:

  initial: lower0=1500 macsec0=1468 vlan10=1464
  after lower0 mtu 1400: macsec0=1368 vlan10=1364 (allowed max 1364)

The next patch adds a selftest covering this scenario and the case
where the macsec MTU drops below VLAN_HLEN.

Fixes: 18d3df3eab23 ("vlan: use a valid default mtu value for vlan over macsec")
Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
---
 net/8021q/vlan.c     | 10 ++++++++--
 net/8021q/vlan_dev.c | 17 +++++++++++++++--
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/net/8021q/vlan.c b/net/8021q/vlan.c
index ec9a7cc8afc7..5eba03831ce3 100644
--- a/net/8021q/vlan.c
+++ b/net/8021q/vlan.c
@@ -415,14 +415,20 @@ static int vlan_device_event(struct notifier_block *unused, unsigned long event,
 		}
 		break;
 
-	case NETDEV_CHANGEMTU:
+	case NETDEV_CHANGEMTU: {
+		unsigned int max_mtu = dev->mtu;
+
+		if (netif_reduces_vlan_mtu(dev))
+			max_mtu = max_mtu > VLAN_HLEN ? max_mtu - VLAN_HLEN : 0;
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
diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
index 401ae08f16f4..640bdcef938b 100644
--- a/net/8021q/vlan_dev.c
+++ b/net/8021q/vlan_dev.c
@@ -1096,8 +1096,21 @@ static void vlan_dev_work(struct net_device *vlandev, unsigned long events)
 		}
 	}
 
-	if ((events & VLAN_WORK_MTU) && vlandev->mtu > real_dev->mtu)
-		netif_set_mtu(vlandev, real_dev->mtu);
+	if (events & VLAN_WORK_MTU) {
+		unsigned int max_mtu = real_dev->mtu;
+		int err;
+
+		if (netif_reduces_vlan_mtu(real_dev))
+			max_mtu = max_mtu > VLAN_HLEN ? max_mtu - VLAN_HLEN : 0;
+
+		if (max_mtu && vlandev->mtu > max_mtu) {
+			err = netif_set_mtu(vlandev, max_mtu);
+			if (err)
+				netdev_warn(vlandev,
+					    "failed to clamp MTU to %u: %pe\n",
+					    max_mtu, ERR_PTR(err));
+		}
+	}
 
 	if (events & VLAN_WORK_FEATURES)
 		vlan_transfer_features(real_dev, vlandev);
-- 
2.25.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708998;
	b=rDJ7QYDucqMHP1nJFItownj39rAwz3+aEO5f6hpPA7ekYPrMd9qP1KgFemm/EEMqPjIW
	 T1PrGqYcrUW+MEBbo9rToi9RlUm2BI/z2jYz56mci7JzLbfwkdIo5Iz0jJNzdn/xjnot2
	 M0jP8yYOPEz5C2bDzOj6E/OcDqgKfcXrXGkNzIO0DrudKtJFMnKEbM30iC6fCGsNP7VJw
	 wDaXgSwi8F5+xMfvF/Dy+JTYFDrT04c0ueOz/EqmdUwTX0HT+k4qGC+jMDlc9DkoPAwsk
	 Z+CTg4+nMH/0ouWRirIjIZiLB+gFma9Qfn/UAoN/+NdbdW29jKOSuQZqAtz6P/a7J8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708998;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0QvPmiLy3BoTcx/tYJ9ZDzcLGqBuzONDUHel7O9nHLM=;
	b=TDrTptvljkARSl0gEgoKd9xqv8EFtBfD31apmYT+feWGGpGj+vKv0OShuGFX+51SNTvj
	 iXtuLcgTwlBvUAlUHVUF7MInlkD2ZPAhqB2MI7RABp/IcAqoMEpGqZLRfrOvZiK4BAbB3
	 QmB/EJYVZCA8YXiuGFU/Jcw+UzpPpjFV0Ge/Lb9bKGWhFtfjvVWcYX+JSS0WOJafeeqc2
	 clzP9+iOIjaFHyujRFgldYKC5eWVIz6s9/IIziSIuZyJwbKbsfxQi0DRof03NIYJR1Lu3
	 5825wuUP59GWQsLuBNj2UNjS9NudzY9jvMImDWtSk0GEVAwKQF8ccaB/tcj+W5KDidw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=WfmsdSQ4;
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7F3606A687;
	Thu, 31 Dec 2026 09:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C7F3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=WfmsdSQ4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0Q
	vPmiLy3BoTcx/tYJ9ZDzcLGqBuzONDUHel7O9nHLM=; b=WfmsdSQ4PqHlHLqdSH
	iteMQQymFG4lkmf6JoKgiOtV1x1LzZCMmEfGhTs3f9i+Nqgy87Oe7OjPA5PsVdsh
	zL3Sw//3Ae6RUeuDKg3QU7oOOIzKZzwp4WDLqFfB1b44atHT/Sf6HMWlEHq4yvca
	0V7XL7GUjCa7O3dCkc2RSD25Y=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3LwDQHjZrjO_PFw--.55515S4;
	Thu, 31 Dec 2026 17:22:29 +0800 (CST)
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
Subject: [PATCH net v4 2/3] vlan: use vlan_max_mtu() in the legacy ioctl creation path
Date: Thu, 31 Dec 2026 17:22:19 +0800
Message-Id: <20261231092220.3157792-3-xiaolinkui@126.com>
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
X-CM-TRANSID:_____wD3LwDQHjZrjO_PFw--.55515S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxAFWrur1Utr43WF1xCFy3urg_yoW5Cry5p3
	yjkFyDCaykKr1SvFyv9w48uay8X3W5Xw45Zwsrtw1Yk3Z8Ar9YvFW0gFsaqFyjkrWkXr1Y
	qrsxu345uF4UuFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j8R6wUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBqBUl+2s2HtXCYQAA3W

From: Linkui Xiao <xiaolinkui@kylinos.cn>

SIOCSIFVLAN with ADD_VLAN_CMD does not go through vlan_newlink():

  vlan_ioctl_handler() -> register_vlan_device() -> register_vlan_dev()

register_vlan_device() copies the lower device MTU verbatim, so a VLAN
created this way over a macsec device starts above the limit that
vlan_newlink() and vlan_dev_change_mtu() enforce. With a macsec MTU of
1468 it gets 1468 instead of 1464, and with a macsec MTU of 2 it gets 2
instead of 0. A full-size packet on that VLAN exceeds the lower device
MTU once the VLAN tag and macsec overhead are added, and
macsec_encrypt() drops it.

Use vlan_max_mtu() here as well so the ioctl and netlink creation
paths share the same limit.

The gap was pointed out by Sashiko AI review of the vlan_max_mtu()
series and confirmed by code inspection. The fix was developed with
the help of an AI coding assistant (Codex CLI). Build tested; the
selftest in patch 3 covers the netlink creation path.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179854006497.2435140.10321003091394999850@kernel.org/
Fixes: 18d3df3eab23 ("vlan: use a valid default mtu value for vlan over macsec")
Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
---
 net/8021q/vlan.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The selftest in patch 3 covers the netlink creation path. The ioctl
path was verified manually on v7.4-rc6 + this series (x86_64 VMware VM)
with a small C helper issuing SIOCSIFVLAN / ADD_VLAN_CMD, the same
ioctl as "vconfig add macsec0 <id>" (shown as addvlan below). lower0
is a dummy device at MTU 1500, macsec0 uses encrypt off:

  # ip link show dev macsec0
  3: macsec0@lower0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1468 qdisc noqueue state UP mode DEFAULT group default qlen 1000
  # addvlan macsec0 10; echo $?
  0
  # ip link show type vlan
  4: macsec0.10@macsec0: <BROADCAST,MULTICAST> mtu 1464 qdisc noop state DOWN mode DEFAULT group default qlen 1000
  # ip link set macsec0 mtu 2
  # addvlan macsec0 20; echo $?
  0
  # ip link show type vlan
  4: macsec0.10@macsec0: <BROADCAST,MULTICAST> mtu 0 qdisc noop state DOWN mode DEFAULT group default qlen 1000
  5: macsec0.20@macsec0: <BROADCAST,MULTICAST> mtu 0 qdisc noop state DOWN mode DEFAULT group default qlen 1000

The VLAN created over macsec0 at MTU 1468 gets 1464 (1468 - VLAN_HLEN);
at macsec MTU 2 the new VLAN gets 0 and the existing VLAN is clamped
to 0 by propagation. The same steps on an unpatched kernel (v5.4)
yield 1468 and 2.

diff --git a/net/8021q/vlan.c b/net/8021q/vlan.c
index de146e27ba814..a4b13ce2c11e7 100644
--- a/net/8021q/vlan.c
+++ b/net/8021q/vlan.c
@@ -264,7 +264,7 @@ static int register_vlan_device(struct net_device *real_dev, u16 vlan_id)
 	/* need 4 bytes for extra VLAN header info,
 	 * hope the underlying device can handle it.
 	 */
-	new_dev->mtu = real_dev->mtu;
+	new_dev->mtu = vlan_max_mtu(real_dev);
 
 	vlan = vlan_dev_priv(new_dev);
 	vlan->vlan_proto = htons(ETH_P_8021Q);
-- 
2.25.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242708;
	b=WC802atTOYWS8P+PjVC9ZgJGvwd6xDEg1GJRJu6z7uV7jol1zoh9QjygICZRp8VnWNGt
	 +DzXbrExSfMEh4Cqix9hpf4ho7cVwGsElSvoPdNOqQleP8LoqNUv6n9QWXaXwi8kCuBiz
	 4WNt8+eH5Tj2uDdsQO16bQPQtEt8mquqXg3v+9H7MTw7RJcOx0de+R6UljdtGePwJ8NKF
	 8/6QhX5UgS2gEXzpzwvq7US7/1o5vKTyAb+ySFXwwnNYEXlyP8h2yrHhQuwuyfvHziUFM
	 NwkM9OgKLkVEcVaxseJMY9XDWZg4XyBox/x5qGSss4wQPH1pm1xBShCH5bPgt14wZ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242708;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=LcRznrO8WvAX9YewGxSU1+mlBDy7QdxVqT1z/El4DXQ=;
	b=tZ8ql0xWGCTFfOdyFvu248Mru1jaL0LFPSgqOKWCODMVcnwv8TWiPjGPSZtsCn/ZDJhB
	 /+s4GRth8QwJaaE1bhlDuQK+WRoUTwSG+h/+8dQH0FqovcfuuC4vGCU+5UFqpsAjTYRPY
	 Cf40zA622rhD7kywcNSaZAldEMeDxD3FDIUkOhHcVFuWsJNTFdUXdAre8Xmfo0ED/jX7m
	 wPCtoQBUkAcxl0kX4gsQEzsecZ7LH1MIkrf31ZatKMCBhZIHz/OhXndp9sAxAmBnY2Mr1
	 bIU1sXFvlAiWolHohH1Jui2eK3741Bo7E2PTjWP/REbgOAV5ztTLYIlvVGxI4docjaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=qVCFOZyn;
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5F6606A31D;
	Mon, 14 Dec 2026 10:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=qVCFOZyn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Lc
	RznrO8WvAX9YewGxSU1+mlBDy7QdxVqT1z/El4DXQ=; b=qVCFOZyn669Q/xtFGy
	5cmXxiHIkXgQGMDqCLc+ONqZkFj1xJljo6ZJPPGylEvZvZGGp2GrBmg7If412mba
	Uk4qQomAZB+uPCJp9+eLmYmWNk6Xgpb2E//DQrjLZGZE8motKk3ENp9PiRFDyY7Z
	3KAfTq7TOlOmOoFpbR79xXh20=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3N+MAvx9rSPoAFQ--.53871S2;
	Mon, 14 Dec 2026 18:03:46 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	shuah@kernel.org,
	sd@queasysnail.net,
	netdev@vger.kernel.org,
	horms@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/2] vlan: fix MTU propagation over macsec
Date: Mon, 14 Dec 2026 18:03:41 +0800
Message-Id: <20261214100342.2290836-1-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179690193271.3148.7137054189173343652@kernel.org>
References: <20261207082050.1768398-2-xiaolinkui@126.com> <179690193271.3148.7137054189173343652@kernel.org>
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
X-CM-TRANSID:_____wD3N+MAvx9rSPoAFQ--.53871S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJryfKry5tFykZFWkCr48JFb_yoW8try3pF
	W5AF4rWrWDtF48ua429a1xuw1Fgrs5Aw4rG3WDG34UC345uFyI9rWIka13CFW7AFsxAw1j
	yrsFyrWDGa18CFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEEfO3UUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBqAKSaWsfvwIt-QAA3I

Hi,

Thanks for the review. All four issues are legitimate and I will send a
v2 addressing them. Per-issue responses below.

> [Medium] the saturating limit is open-coded twice, and
> vlan_dev_change_mtu() / vlan_newlink() do not saturate

Confirmed. macsec sets min_mtu = 0 and macsec_change_mtu() only checks
the upper bound, so "ip link set macsec0 mtu 2" is accepted and both
sites wrap real_dev->mtu - VLAN_HLEN to 0xfffffffe. I reproduced this on
an unpatched kernel: a VLAN created over macsec0 at MTU 2 gets MTU
4294967294, and "ip link set vlan mtu 9000" is accepted.

v2 adds a vlan_max_mtu() helper in net/8021q/vlan.h that performs the
netif_reduces_vlan_mtu() check and saturates the subtraction at 0, and
uses it in all four sites: vlan_dev_change_mtu(), vlan_newlink(),
vlan_device_event() NETDEV_CHANGEMTU and vlan_dev_work(). This fixes the
wrap and removes the duplication (the Low issue). The wrap fix is split
into its own patch with the same Fixes: tag, since the wrapping lines
come from 18d3df3eab23.

> [Medium] the "max_mtu &&" check applies to every lower device

Confirmed, this was a regression in v1. A non-macsec lower device at
MTU 0 (e.g. dummy) must still clamp its VLANs to 0. v2 limits the skip
to the netif_reduces_vlan_mtu() case:

	if (vlandev->mtu > max_mtu &&
	    (max_mtu || !netif_reduces_vlan_mtu(real_dev)))
		netif_set_mtu(vlandev, max_mtu);

The VLAN_WORK_MTU comment in vlan.h is updated to match, and the
selftest gains a mtu_shrink_to_zero case (VLAN over dummy, lower MTU set
to 0) to guard this behavior.

> [Medium] unratelimited netdev_warn() enables log flooding

Confirmed. netif_set_mtu() already reports validation failures through
net_err_ratelimited(), and the extra print can be triggered repeatedly
(e.g. dummy at MTU 100000, or a team port veto). v2 drops the extra
warning entirely and relies on the existing ratelimited reporting in
netif_set_mtu().

> [Low] duplicated max_mtu calculation

Addressed by the shared vlan_max_mtu() helper described above; all four
callers now use it.

v2 will be sent as a 3-patch series (saturation fix, propagation fix,
selftest) with the two new selftest cases.

pw-bot: cr


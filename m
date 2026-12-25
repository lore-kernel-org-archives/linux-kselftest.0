Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192683;
	b=g5g2WsTUn020nUJSCcwMBCioxgMkSMsYaXLNPE8cwDdDpM2mN+Z90sowTvc1XH8G61Os
	 ZKxMGlahV+xlruPtlQA6D9G5biz3/sBx8OnJBn3nV++Uq6RBkiivLCjnohukaqpoZybak
	 S2w/zRwKKQm1ck2/k8xXeq++87YftNHRwfLCKWNCtDfvyjxrprMjaPIHgAwVwBiPp+u90
	 dKa/fhKB5ucb4QFL5FJTj3Ydm1KU4jVpS27HHARsGemIPu4KCGXyZixdS0A2VNYXdIeyB
	 XY3SeCjq0W2iO5JE8d5USaV8XU6Nvo1o0v0sZhuKOUCPS40/ZQPhtOl8rW3ZZL9l/QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192683;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EdkFmig84NdymEuQZfMu+gm8qsTQ8NZQ4S4Kfx2lp5Q=;
	b=4paVaZ+3YXUmfwtxJjhppAly6H2pcYql0n0hm8iCz5cUtx99f8iolH1peauKgPsGqyMb
	 /A1Y1F14Sg0PNrCcw1POhsPrc4MNEPO3UiIY0EalGkUdEwRBWn7N4OTYZX4yNIhwyTxv/
	 0z8FN+32wLaSW6I0Z8zzAsVH48xy2O3G3Q+3AKHKPm2Qob2icBPEFe6nar3tmWCza+iSE
	 dr6xEIyG+FjDqmwwMtCkx3augGRkIwP5ZrqZ/Qpms8lYJEij+M6uyKJNxLVWbpq/7fkNv
	 xF12A7iybidrctmFLigSD35/L72/0MtjpUS848cNG2u1ZGXozROwWNzV6T/rkZ6WMfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=MWXHIgzl;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF814606A31A;
	Fri, 25 Dec 2026 09:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF814606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=MWXHIgzl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ed
	kFmig84NdymEuQZfMu+gm8qsTQ8NZQ4S4Kfx2lp5Q=; b=MWXHIgzlXCux5sdEVG
	lplWODZo9C8ftRf2tUqjkb5ru5nc0KR23wKEvquCqqcn3lNeZP1q3ETp4h3iOU2F
	wTafGZNi8HwuiynvfpEqwQj1jMYIwFi1rf8UBRGUlYGMN7/KTkwDJwQc/bKPNckM
	F7XG2r2vgW/MsrVc5fK3FiBNY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3_wfNPS5raWZ+Fw--.27959S2;
	Fri, 25 Dec 2026 17:56:31 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: Paolo Abeni <pabeni@redhat.com>,
	sd@queasysnail.net
Cc: netdev-bot+sashiko@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	willemb@google.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	horms@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xiaolinkui@kylinos.cn
Subject: Re: [PATCH net v2 2/3] vlan: fix MTU propagation over macsec
Date: Fri, 25 Dec 2026 17:56:27 +0800
Message-Id: <20261225095627.186309-1-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <34e774c2-9807-4922-a569-286858575413@redhat.com>
References: <20261214100406.2291385-3-xiaolinkui@126.com> <179752346228.3147.2240246137327129296@kernel.org> <34e774c2-9807-4922-a569-286858575413@redhat.com>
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
X-CM-TRANSID:_____wD3_wfNPS5raWZ+Fw--.27959S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF4xWr1DXF4kKr4UXryDAwb_yoW5KF13pa
	s8GFy7KF4DJFWfAF1qka1xuFyFqw4DAa1rGr98G395Aay5uFyfurWUKa9xuryUCFs3Xa1j
	qFsrXrWDGa1DCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEEfO3UUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBlQ-ov2suPc+yrQAA3l

On Tue, 22 Dec 2026 15:49:27 +0100, Paolo Abeni wrote:
> I think the above suggestion makes sense, even just to simplify the code.

Agreed, v3 does exactly that: the guard is gone and vlan_dev_work()
always clamps to vlan_max_mtu(real_dev).

> Also I'm wondering if it would be simpler/cleaner just raise macvlan
> min_mtu?!?

I read this as macsec: macvlan already has min_mtu = ETH_MIN_MTU (68),
and it is macsec that has min_mtu = 0. macvlan also does not reduce the
VLAN MTU (netif_reduces_vlan_mtu() is true only for macsec), so it is
not involved here.

Raising macsec's min_mtu would remove the macsec-MTU <= VLAN_HLEN corner
case, but I don't think it can replace this fix:

 - It does not fix the actual bug. Propagation still has to clamp to
   real_dev->mtu - VLAN_HLEN rather than real_dev->mtu. Even with a
   higher macsec min_mtu, shrinking macsec from 1500 to 1400 still
   leaves the VLAN at 1464, because the clamp target 1400 is rejected
   by vlan_dev_change_mtu() with -ERANGE.

 - It is a user-visible change, not a fix. "ip link set macsec0 mtu 0"
   currently succeeds; a higher min_mtu would reject it with -EINVAL.
   MTU 0 is used to tear down the IP configuration on a link, so this
   risks breaking existing setups and is not -net/stable material.

 - It moves the same inconsistency one layer down. macsec_notify()
   propagates a lower-device MTU shrink via dev_set_mtu(macsec,
   real_dev->mtu - overhead), which validates against min_mtu. With a
   raised minimum a large enough shrink would fail that call and leave
   macsec itself with a stale MTU.

Clamping the VLAN to 0 also tears down its IPv4/IPv6 configuration
(mtu < 68 / 1280), so routes no longer point at a link that silently
drops full-size frames. If you would still like a higher macsec min_mtu
as a follow-up cleanup, I can send it separately for net-next.

On the Sashiko review quoted above:

> [Medium] Does this still leave the state the commit message says it
> fixes [...] when the macsec lower device is set to an MTU between 0
> and VLAN_HLEN?

Confirmed. The "no meaningful clamp target" reasoning in the commit
message was wrong: 0 is a valid VLAN MTU. vlan_setup() sets min_mtu to
0, dev_validate_mtu() accepts 0, and vlan_dev_change_mtu() accepts
new_mtu == 0 when vlan_max_mtu() is 0. vlan_newlink() already assigns 0
to a VLAN created over a macsec device at MTU <= VLAN_HLEN.

With the v2 guard, an existing VLAN keeps an MTU that
vlan_dev_change_mtu() would reject with -ERANGE, and the
macsec-at-MTU-0 case regresses from the old clamp-to-0 behavior.

v3 drops the max_mtu/netif_reduces_vlan_mtu() guard and always clamps
to vlan_max_mtu(real_dev):

	if (events & VLAN_WORK_MTU) {
		unsigned int max_mtu = vlan_max_mtu(real_dev);

		if (vlandev->mtu > max_mtu)
			netif_set_mtu(vlandev, max_mtu);
	}

Creation, manual changes and propagation now enforce the same limit,
including 0. Lower devices that do not reduce the VLAN MTU are
unaffected: vlan_max_mtu() returns real_dev->mtu for them, so they keep
clamping their VLANs down to 0 as before, and the mtu_shrink_to_zero
selftest case keeps guarding that.

> [Low] Should the comment mention that exception?

With the guard gone there is no exception left, so the comment "clamp
mtu to vlan_max_mtu(real_dev)" is accurate as is.

The mtu_shrink_below_vlan_hlen selftest case now expects the VLAN MTU
to be clamped to 0 instead of staying unchanged. That also lets the
test busywait for the target value directly and removes the
enqueue-order synchronization through a second dummy+VLAN pair.

pw-bot: cr


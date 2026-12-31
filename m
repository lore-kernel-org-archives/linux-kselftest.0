Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708999;
	b=a72hCcE9xN0Zx+pfg8SmG3yDS57Ryw+jfew2aOTIjD/KH2mWIne4pEEDGMbKFoCpsrmA
	 wd+VpIChMFFCUkV85TiRmq+WfqerIcLaRCVKTeSL+PE+7iUIAcV9bj17IgBq8DD7kBFOI
	 V56Cx+qPHgu6QcPf2l7+bUVlH+vYMezPGzv5eTHDa+zz+Ul7Y5/oJC1f3attNkpvB683e
	 SaTFVuUebrjUl5ZlrlBo/ncZhIs+yOsGhCx9YiInEIjL9XI7CSlj8Eh4txYLwmvhqVM6E
	 kkh6VSgOutckElgglVCXwe/1rIHcOOzZKW6CDOn2lcwTZn0PqmlHcZlEhHu4TX4TSFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708999;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=OgjW6WxpLj1cOfZ+NMORPVryVamYgRmdyA5yOM8nwWM=;
	b=YyVZ8xBcr8vQ9GsjC9oWnV4MxRg356O5rR8rRBTDOfDrSB0pljEGwUEst1E17YONxuBD
	 Uu5SLnzoL2mTUK2Usrrr/FKXzbr0YRlFi/hCnPwU8TW2eLfV2s20aMCeUwQgE8JuEAUQ+
	 bRN2qMKihkOrl18PY03Fcpkb0hVEYoY0sjm5AIgbrgKhJm3tp7voIHS4bUYM6mPOmxmMl
	 i6oVpb9zBsbOCBp4MiZ+XJPs8C7zvfdiv8YxNa9IccoCNm2NMou40lWvy48X02nUWC+zY
	 wWcTtU24pQeAvUdtjQQxqKQxci5ry363sMgRlhKs2uBAiSVXY/DK0aoY3H0dKK0kuTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=DqVPBc8t;
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEDFE606A684;
	Thu, 31 Dec 2026 09:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEDFE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=DqVPBc8t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Og
	jW6WxpLj1cOfZ+NMORPVryVamYgRmdyA5yOM8nwWM=; b=DqVPBc8tRr683QEeeS
	qi9xrbRN9D1cUx9xteG/4sx/rDVmYpg6HZApiuVMhnbiFDkXEd4zfzh/Yb9eGDAB
	4IRtrYV2xRVHxshbE0/FK73KfDU0AKJkwtdtZ9H73sI7g0SHqjQsHbRqa6bx7cgQ
	TR2ftmYxaxeVstPGNyOQNKenc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3_4PaHjZrvZf3Ew--.7197S2;
	Thu, 31 Dec 2026 17:22:34 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: netdev@vger.kernel.org,
	netdev-bot+sashiko@kernel.org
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
	xiaolinkui@kylinos.cn
Subject: Re: [PATCH net v3 2/3] vlan: fix MTU propagation over macsec
Date: Thu, 31 Dec 2026 17:22:33 +0800
Message-Id: <20261231092233.3158040-1-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179854006632.2435140.7600000369400430933@kernel.org>
References: <20261225095644.186852-3-xiaolinkui@126.com> <179854006632.2435140.7600000369400430933@kernel.org>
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
X-CM-TRANSID:_____wD3_4PaHjZrvZf3Ew--.7197S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuryUKr17ZFW3WF17GFW3ZFb_yoW5Xw1Upr
	WYyF4DKaykKF1S93ZF9w4xCr1rtrsxtF48JFnxJ34Y9a45uFySvFW7KFW2kayUGFs5Z3Wj
	yrsFvFyUGa1UCFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEMa0NUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBqRom-Gs2HtqifQAA3v

Thanks for the review. The issues are legitimate; v4 addresses the
ioctl gap and the commit message wording, squashes this patch with 1/3,
and leaves the macsec underflow to a separate series.

> [Medium] Is creation consistent for the legacy ioctl path as well?

It was not. register_vlan_device() copies the lower device MTU
verbatim, so a VLAN created with SIOCSIFVLAN / ADD_VLAN_CMD over macsec
starts above the limit that vlan_newlink() and vlan_dev_change_mtu()
enforce. v4 adds a separate patch ("vlan: use vlan_max_mtu() in the
legacy ioctl creation path") that assigns vlan_max_mtu(real_dev) there
as well.

> [Low] Does this rationale cover the failures that matter in
> vlan_dev_work()?

You are right, the wording was misleading. netif_set_mtu() only logs
errors that carry an extack message, and the -ERANGE from
vlan_dev_change_mtu() carries none. v4 rewords the commit message: with
the propagation paths and vlan_dev_change_mtu() computing the same
limit, that -ERANGE can no longer occur; a clamp can still fail
silently when a notifier vetoes the change (e.g. a team port), and the
VLAN then keeps its old MTU as before. I still prefer not to add a
print in vlan_dev_work(), since an unratelimited one could be triggered
repeatedly from userspace.

> [Pre-existing, Medium] macsec computes its own MTU limit with an
> unchecked unsigned subtraction.

Confirmed: with a lower MTU below the macsec overhead,
macsec_notify() computes a wrapped limit, skips the clamp and raises
no NETDEV_CHANGEMTU event, and macsec_change_mtu() accepts oversized
MTUs. The VLAN clamp cannot help in that state. I will send a separate
macsec series saturating both subtractions at 0, mirroring
macsec_newlink(), with a test for a lower MTU below the overhead,
Cc-ing Sabrina.

> [Medium] The new propagation clamp is 4 bytes too high for a VLAN
> stacked on a VLAN over macsec.

Confirmed. netif_reduces_vlan_mtu() only tests the immediate lower
device, so macsec0 -> vlan10 -> vlan20 leaves vlan20 with a limit 4
bytes too high and full-size double-tagged frames are dropped by
macsec_encrypt(). This one-level check predates the series and affects
creation and manual MTU changes identically; the propagation paths now
just share the same limit. Fixing it needs a recursive check or the
IFF bit mentioned in the TODO in netif_reduces_vlan_mtu(), which is
broader than this net fix should carry. I plan to address it as
net-next material rather than expand this series.

Also note that v4 squashes this patch with 1/3: converting
vlan_dev_change_mtu() before the propagation paths would reject the
clamp for macsec MTUs 1 to 3 and leave a bisection window with an
oversized VLAN MTU, as flagged in the review of 1/3.


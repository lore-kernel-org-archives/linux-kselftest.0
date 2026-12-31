Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708998;
	b=c8vYrhCcK+FTobhCDKHRr1idSq7B1lVB7PMM6yoQECNDv75vb1AAxx0XDfrgEgnaZbUT
	 jcpmOSNm+Pvfq1bcwUarm8vpd8ecP0k9g8QvjkYTcwHQBvOCjExLEZVuEV3UXp/JdS9BY
	 yCBGvyt99ay41NYTdrXIcL6VQ3apAFRrgzg/kMdW0tFyq+kAcT+3VB9Q6hW3Te0Pm56Lc
	 shgkjMxu9eugffmQ/WkwZ17NdTdrlR62dH8/F990SFGt8vsMGK7PkzVM319HlxvDZMTfz
	 C4p2+CdiVrdOr0aCwWGBBi6sg7q/LvoByFbSRUqCtFBB03jhrjVf4ghOxP8dezWU0Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708998;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=f+KiWxvdFToWl9+ePanPAuu/8V8l3ScnFTStQ835LpY=;
	b=ZcFnThc3mqNy+rfKltIvbCZ30krOeHwswmdcfRZIqXEfgaS8KbPVEsXilDt4PrwGC77w
	 d8FMXjYs6LctNIAgspkVF+KxJB+EqSrxd3QDws+0zibJGzaUa5U1LGuM2S22Jm0pqTcPx
	 lHBLXwdNNkRJRmtJqNb7n63PSbhVRhmKWjFhcycOmfBst2GvG9wdWR+I0neRoCfzEe0dq
	 +cX+a7NynANML0YhaCnTajOyJu8vvzj1Vge0k8QazBHF/J6/MgClMlWXhLRPsTO4Oj5Qn
	 R6mmJP11IGJPkDEeCZfj2jk+hfJvhSLxqKUdaBBB5Ba//aABwIxLcolf+zpu9cO5NzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=gORVB+P7;
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C841606A688;
	Thu, 31 Dec 2026 09:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C841606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=gORVB+P7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=f+
	KiWxvdFToWl9+ePanPAuu/8V8l3ScnFTStQ835LpY=; b=gORVB+P7MlQ5LDpCKm
	m7Qaz49Sg5W5J1K/R6WbqDgtiELnKCA8x8lmE9kmz8XW1WUXg8EBsK0Mf7UMHjoz
	kSpzaEWhZr8BS9d9WBARx/qX14mTRr9kHMyVevIoD7coxhxIsVTGntDSnBsh8mqz
	hIvzUoYJ77bIPN+LfDzFVcUto=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PykvCgD3_8XYHjZrr3X6GA--.27152S2;
	Thu, 31 Dec 2026 17:22:32 +0800 (CST)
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
Subject: Re: [PATCH net v3 1/3] vlan: saturate VLAN_HLEN subtraction in the MTU limit
Date: Thu, 31 Dec 2026 17:22:30 +0800
Message-Id: <20261231092230.3157959-1-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179854006497.2435140.10321003091394999850@kernel.org>
References: <20261225095644.186852-2-xiaolinkui@126.com> <179854006497.2435140.10321003091394999850@kernel.org>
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
X-CM-TRANSID:PykvCgD3_8XYHjZrr3X6GA--.27152S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7try5ZrWruw4UuF4DKrWxJFb_yoW8urWfpa
	y5AFWDKa1kGF4fCF4kX3W8CF4rtw4kJF4xJr1UG34Fgay5uFyI9FWSka4UCayDCFs3uFy2
	vrsFqFyUGr4kCFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zij-e7UUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBlBgm-Gs2HtikfwAA3W

Thanks for the review. All four issues are legitimate; three are
addressed in v4 and one is deferred to a separate macsec series.

> [Medium] At this commit, the limit enforced by vlan_dev_change_mtu()
> disagrees with the two MTU propagation paths.

Agreed. Converting only vlan_dev_change_mtu() first makes the
propagation clamp fail with -ERANGE for macsec MTUs 1 to 3, which used
to succeed through the wrapped limit, so the VLAN keeps its old,
oversized MTU. v4 squashes patches 1 and 2 into a single patch ("vlan:
fix MTU limit and propagation over macsec") so the limit and both
propagation paths change together and there is no bisection window.

> [Pre-existing, Medium] the legacy ioctl creation path still ignores
> the macsec VLAN_HLEN reduction.

Fixed in v4 by the new patch 2/3 ("vlan: use vlan_max_mtu() in the
legacy ioctl creation path"), which makes register_vlan_device()
assign vlan_max_mtu(real_dev) instead of copying real_dev->mtu.

> [Pre-existing, Medium] the macsec driver has the same kind of
> non-saturating unsigned subtraction.

Confirmed in macsec_change_mtu() and the NETDEV_CHANGEMTU case of
macsec_notify(): with a lower MTU below the macsec overhead the
subtraction wraps, oversized MTUs are accepted and the macsec device
is not clamped. This is independent of the VLAN limit, so I will send
a separate macsec series that saturates both sites at 0, with a test
for a lower MTU below the overhead, Cc-ing Sabrina.

> [Pre-existing, Medium] vlan_max_mtu() only reduces the limit when the
> immediate lower device is macsec (VLAN over VLAN over macsec).

Confirmed: netif_reduces_vlan_mtu() only tests the immediate lower
device, so the outer VLAN of a stacked setup gets a limit 4 bytes too
high and full-size double-tagged frames are dropped by macsec_encrypt().
This predates the series and affects creation and manual changes as
well. Fixing it properly needs either a recursive check or the IFF bit
mentioned in the TODO, which is a broader change than this net fix
should carry; I plan to address it as net-next material.

pw-bot: cr


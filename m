Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693851;
	b=iK29muTbFp6m/aFkyZ08t3ckPkAUNvL7f14GnI3OJ2qJAkHxxsqmq0rc+YDaIKjfcRBE
	 j+dnT93xo7dB9gbt9SymIXYJAnCTB9lC+Tlf4CzcC9JjRDZIX9ovgBdZzTjnmiyCifZqd
	 SyDQvmbkCUWUYz6RczTh+bPHjghnj9wuA0upslnWelSNVTbqafhad2sqthfItK01baS0s
	 PKZZCeoLK+wGIC21AxOoE3tRiS7HRTCHfK2MiGT2tvPRKeBrlWltI2gXpstY427ffOlif
	 Iw0mkvwJtLqsJeMn6uwRF5aEbDHcYNj3wwD/Aul5YrZjaT7h38GmkAQ38POL71aDWVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693851;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=q0lyNSBZRc3UXkPyBSPnGBk1v6vPuM5DvCthac8O+vo=;
	b=OFfYbw1YVZbm7S7cP3X0iEXcjYerx0fQomip6bDwvScMqSNCZnnvAqTg5t5Bkm0+5SN4
	 Cr7xPtvIvsLIskNhrmcaa8XR6qAPiILWnOC1vX4ZOzVk3QsbvmoVVVcDlia6VndQhZtjF
	 lFUtzSyBWnT1UdpvYbRSm8iEK8Ayu9riAeIZDMBD6cUnKNvfYrIxtl8kDW/dPiXaKAOzD
	 xwAoNRl1wQ7UkW1kxWi2XxW0hpiXfgsp6feYHgef9RJCcTRP4kr7ioI9RWbS1O3Bpqojl
	 pLk6kWOoe21XspPU80Ty6Ezyu2KYay+nibaOO8NdN/cTQNBfYB+L+hwnN5sWeE1t7gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TglyTvft;
	arc=none smtp.remote-ip=95.215.58.76
Received: from mta1.migadu.com (out-76.mta1.migadu.com [95.215.58.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4EF606A32D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 01:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA4EF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TglyTvft
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=x/0XueIbo7YLIWqLz2mgB4dMHgY17VdTT5Oi9yuM/WE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796693848; v=1; x=1797298648;
 b=TglyTvftvdhwBClYry12PturgO9TIEbd5qij1qufcl4sjqNn9ADSsIayaxEQAAIgPw5VyMK/
 yvykDI3RugRvgoGrkuCWuwoEKqU5FCLSJNeDPsCKgjZ7+3GVtlq0fiHNhUQtGQAI7L6Cvas9UZS
 dKvdrE/inHojdKS0vxrFMH+E=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 9412b28a1208dbab;
	Tue, 08 Dec 2026 01:37:28 +0000
X-Mizu-Trace-ID: 9412b28a1208dbab
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 09:37:17 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, jv@jvosburgh.net, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, tonghao@bamaicloud.com, razor@blackwall.org,
	shuah@kernel.org, jiangjiehua1@huawei.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] bonding: update slave array on link change
 for broadcast mode
Message-ID: <axdfTcwMVkUB6kMz@fedora>
References: <20261201-bond_broadcast_updelay-v2-2-969e1844f2c4@kylinos.cn>
 <179627939278.3146.9699110701797983880@kernel.org>
 <axEqwoKBn16RFXBz@fedora>
 <willemb.39b81eba20335@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <willemb.39b81eba20335@google.com>

On Mon, Dec 07, 2026 at 08:00:41PM -0500, Willem de Bruijn wrote:
> Hangbin Liu wrote:
> > On Thu, Dec 03, 2026 at 06:29:52AM +0000, netdev-bot+sashiko@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 2 potential
> > > issue(s) to consider.
> > > 
> > > Critical: 0 · High: 0 · Medium: 2 (2) · Low: 0 (2)
> > > 
> > > If you believe none of the issues are legitimate, please reply to each
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patchwork
> > > know by including "pw-bot: cr" as a separate line at the end of your reply
> > > (one such reply per series is enough).
> > > 
> > > - [Medium] In balance-rr, updelay is ignored for good after the bond has
> > >   been switched from broadcast mode.
> > 
> > This issue has been noted in the commit description.
> > 
> > > - [Medium] bonding: stale usable_slaves in bond_change_active_slave() on
> > >   LINK_BACK promotion
> > 
> > This is a valid concern. I'm think maybe we should remove usable arrays
> > for broadcast other than all these followup patches.
> 
> Is that sufficient. Notably, no need for the contentious revert patch 1?
> 
> Just keeping usable_slaves unused for broadcast and checking
> curr_active_slave in bond_miimon_inspect()

Yes, the new version I plan to post is drop the revert and just checking
curr_active_slave for broadcast and balance-rr in bond_miimon_inspect().
I'm working to update the selftest at present.

For broadcast mode, I'm also thinking remove the all_slaves for broadcast
mode, as the all_slaves is actually used by 802.3ad mode in ce7a381697cb
("net: bonding: add broadcast_neighbor option for 802.3ad"). This update
could be done later.

Thanks
Hangbin
---
pw-bot: cr

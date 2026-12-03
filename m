Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287188;
	b=SeSkcDrlXTlvjfHYYDT/OSbiolYH+o20TtmczJzsJHVArHBHEAr3C3qcTnEZATviqoH6
	 exliTh1t711zXJRSSnSUyGBLF4fMO7YgNdZlBOvRJ/2ifSfTYZt4Q8qIgyZAg1tJ2G6ly
	 VLU3v6G2oMnrAwGrFOJYLfSSpqWC7ax6N1EE5dYbk5H93V2vMnNGKw8H0sZ/VOeNE8u0v
	 9oNHrFpZ9mBiTknZobYJ9ySyIySYhCHqHU01g4ThIjaAtMqPCxnqmwxU3m5DVgyDp8eXV
	 b/1T4ND7Eb45Yn4b3SKlcj+BBE7j+bYrANsgkxdu0TUX4i0FMg02FdIfOALRiCLEIiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287188;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=yOCAr2J64GhKuiMe/l+C6PLBgdjYnwIpdRihuoX0BXA=;
	b=3okbML5koBZfDZKbVrMfexQmnPForURQEogRLT/NoC9iGkvnMEm7bNt2aC9ChEeFS8Uu
	 yVW9fkbzugOMp/WsWbKv84xh67GFJ8vnSlI79VcTvycLbvTjeGh/ZgS2yMe6G4DNbZ8V/
	 UqT/f6UbsrMt9D2zfOtTXvJ9TehpKTksVrEDNMbtyGgOBLm+U14K3EKIr6+eW/D4GOSWN
	 Mn/8ApyXSGeI+AAsueYBWlNKrOx3D1cyM6/wNNlNc5vyCsWTiQD4FbpwS3KqlvUP+A9+v
	 cbb3CWctag5K2KvKcabxFk++tcWBEqH/KHKUJC+/ouI6zzYT4CsNdIKV2QSoMSysX4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SSNsMGQ9;
	arc=none smtp.remote-ip=91.218.175.173
Received: from mta0.migadu.com (out-173.mta0.migadu.com [91.218.175.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BB5606A334
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 08:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82BB5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SSNsMGQ9
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wN0xHqpy8bJPuQp/5RJNflEDED+QJXrsV9adSEeGsxU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796287185; v=1; x=1796891985;
 b=SSNsMGQ9At/c+hqgkidR3gm2mUfuaKEu4J80lQzELuy34A+J7tRYo3A37tFfu2vAj7Qe9Dq/
 DfBdlCRKKMcjnD/Wt4QkFtzQkzJ4Z1f8P1Z1DuQLGgXvgySXEexBd0eELUPjkI5bglsJT+O9d0d
 KWmIN7gWFeY+SuM+hdsD1p/U=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 11a3384faef43118;
	Thu, 03 Dec 2026 08:39:45 +0000
X-Mizu-Trace-ID: 11a3384faef43118
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 16:39:30 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: netdev-bot+sashiko@kernel.org
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	tonghao@bamaicloud.com, razor@blackwall.org, shuah@kernel.org,
	jiangjiehua1@huawei.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] bonding: update slave array on link change
 for broadcast mode
Message-ID: <axEqwoKBn16RFXBz@fedora>
References: <20261201-bond_broadcast_updelay-v2-2-969e1844f2c4@kylinos.cn>
 <179627939278.3146.9699110701797983880@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179627939278.3146.9699110701797983880@kernel.org>

On Thu, Dec 03, 2026 at 06:29:52AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 (2) · Low: 0 (2)
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] In balance-rr, updelay is ignored for good after the bond has
>   been switched from broadcast mode.

This issue has been noted in the commit description.

> - [Medium] bonding: stale usable_slaves in bond_change_active_slave() on
>   LINK_BACK promotion

This is a valid concern. I'm think maybe we should remove usable arrays
for broadcast other than all these followup patches.

> 
> Pre-existing issues:
> - [Medium] This problem wasn't introduced by this patch, but ALB mode and
>   TLB with tlb_dynamic_lb=1 have the same stale usable_slaves problem…
> - [Medium] This problem wasn't introduced by this patch, but balance-rr
>   never implements the rule in bonding.rst section 13.1 ('when a bonding…
> - [Low] This problem wasn't introduced by this patch, but two comments
>   are stale.
> - [Low] This problem wasn't introduced by this patch, but
>   bond_miimon_inspect() reads usable_slaves->count with a plain load…

I will add these on my todo list.

Thanks
Hangbin

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318968;
	b=DN8lLjKMXdRZh8STV9PIa4pDURXqyRsLYG5esuij4buf7UjD0cCqoRFK+4oJDmz5o0Bv
	 OFTpio9IBP188U2D9Vgsd95lRcHobLyRdDsFV3kC9gLc3y0o3WLWjAbPfkrEyWGz+9cAk
	 4oirTWo966SyS6Zw2sCBBW6x/lQhggT8Nmp/qwlpyrWwshDqjPD1tCoCbKSEYtCVo/eRw
	 P1BKQRiMqdbTJYlC/WVpb7KgJFoyqm+ub60NRuKsdtlfFBo2vDuFFFc+/DIYEP3GZWkB5
	 dWRelbKKasQZmRhDGwCqhlufLDTGb94tTPK+6ZYfkmaAaiMngyVYWxMQZUXvS6i8dhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318968;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=hHcl0LXrh9g1VYphEXTVffp0Xn5aIwTvYODc3mu1vM4=;
	b=SbmKfoBGh5tk1JFGWNx7xUBTIoJP0ydSir6/S5t52QSygvXUF7xOaisXfZXqZI9k4FCW
	 UTk4CW5E30rD8yz78+VNUFU1hOQqLWQvupt7zXgeBvu6IayWBiiJl9rvlNifhfW659t3F
	 hOAwWs3Pt8PlkefoX/t1xXGyQaek33P5IzQMppLMagv9tRjzt9DUSfP9B3d0VOi9JX7MG
	 VU4IcIx6uT6Z+CZGWPUT3oLa8F2wEFv1oVuzeI9pHI27AyOQFVg98J1EiKecIO8kqA0Y1
	 IF4gWj1cK+8DmVjyauAImPRNirJ1pLRXoNfadMKisGV0Mpia+nH7HZI4xpbOxVBlAqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=VGc4+yN2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="d1La/KmL";
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ECB4606A332
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 17:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ECB4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=VGc4+yN2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=d1La/KmL
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 92E207A0132
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 12:29:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 12:29:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796318965;
	 x=1796405365; bh=hHcl0LXrh9g1VYphEXTVffp0Xn5aIwTvYODc3mu1vM4=; b=
	VGc4+yN2Zw3FquNyAFHfqeBBEiZ6fE6m1G1FUTSp91XuYRUEp89nLzmpcZDMfOVs
	8eUdMiBYJqDGpHPN/509cDfTQOgkMpKM8wQh3QtrI0kkOV7vJ29b1x/D+gFU5gzy
	A2liSINmSHNw/Hz5MtkWrbe1kU/l1QSQL+0sgRHNrGUc07ff49YLqEQCT3S3Z+Qa
	oROZK4eqy8pn3VxOifmfUlfB2HIA4uiX0hpXcW0cK/VT0GNc0+p3dGPZfOq5Wb77
	hWKsFwxC9A/vGb6Z9GTxeIpk6B+0Lc13GO4Of59Cb7+RSj/AH5/BF13vlpoQNdQi
	q3wrfWP+IzXhTnaZ/TK4xQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796318965; x=
	1796405365; bh=hHcl0LXrh9g1VYphEXTVffp0Xn5aIwTvYODc3mu1vM4=; b=d
	1La/KmLhxNgAux8Myo7X1SQXRjPcgLPVHkx7XMnH9BXwLX7EYwTrNi/RuvVTO13r
	az9qNG1MFmOPJSDU8qIWZQJ7wStU9/iFzBiRSLblEetzq2Mb56S/71td3J5fKZdq
	oMi0rqRRRgDTLWdXk03ymSrnH0G5KYq/eExuOs3IgEYL3JzIwGX7Ozk8p9iAGP7Z
	mM42PL7BVqPiM73NbHg1ATfc2DM9xL4J95pctiQr+UKFmpxwVLAukD9K4fYMcZzf
	ohXwTil9h65ZWgLq7+9eun4/GVm8rYfrjYkYxV0mGvqmk6Ss8ZvgqEUrGzE67Cod
	EEtSlILF6BzJ0EsISE+3w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796318965; d=fastmail.com;
	mf=PGp1YW5sdUBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Zhft8kfIU86lfWOWjcMm9p4xrk3WegQgvNO+Uvy4Pt5QPFH
	385OLPU+d6rMVpqxjKe9l2pBvTi/Kj0t8tUoZUO0SJds6mIBgZSMDVrHk2pr8Pjc
	6LoU3Z0ATuLfZjPfBsWCJs3UviNHTONKm9D9VrH2uR618/gMBK3IxktVQD2eVZus
	gugXdD0d8kUEFAta5UInbwUymZaR+1Fi3evrclPCgr8WsBc/JLA142sjYjViE6mk
	0xXeaIpJv/D78oev4L/1McYeRSxGqsvA/HVompN0qNH98y9IE+XBs7lrmEa0jwFr
	2AW41jxmagSvh5/LgW0bGmNW1/iIjmlz/3Y4/SA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mzpoZGq48JXPGLRAf3VOSrAVUzD2wUDR0Y2CVFHMbtQ=:NvTTgRN9B8L4rlfq1gXId0LrHyodd22ItBjpKQo6uT0=;
X-ME-Sender: <xms:9KYRazUGnibz-xUWqxYgFe3rHdHIzF_seC2qlM8jGHF5ZEmbRlSpwA>
    <xme:9KYRax_BImxiOwX43Wo3_9zqyDE4FrwAE9Teo0hfl8PLmYDDx-AqnGBWZILL2b0p7
    JjSSbD_J75N96QPKBlJ188HD-QK3eceQV0qTS2IvcZytb-P3jzFHHrD>
X-ME-Received: <xmr:9KYRa7o10qv3B8PA4YtiqQ39yTwBFVsLB0ct1cL0iENmpii-VDt08F1y1nlaLnkyz7OZoZtrS-Re4By8Wy0>
X-ME-Proxy-Cause: dmFkZTFkPidiWVZSrLZFycZG9fF5FypzypnlGjHveUc5AX+9219wASrFOa+JouFp/17R9+
    Ft5/ZGWUEwbUuz0B0W1Vgp2kn7YINlsV9bvjyAZUuN70VBCQUpZfrziftKd7HKBLkgks8/
    B1Zr9G1y3Jk141BZg+GsWiUedXmkq1aGR8/mFeJeKwRstJXAqxlXnR3BOdp2bdSKLfLupz
    nuL8eC8Vp67e9PRdoQt/GOjy5XM3CG5YV69H23CalUXc2mSBWPz50ZoUvFPxwpM9JSKCW9
    2s23Fs44JYt+l2oP4SCy9YLK5W9kc/+giAYXgtydc+IVDGVzkH4tPj70pVv2TxuUFN5PhR
    bSR7Jf2X8I3SHmH204B4ebHT9ESVHe2o4DWzLWNFP4gU6o05yKpiOAmIBvxT0xdGy8lSfi
    0S5CdzvhICFb40Oyav4sWFf1fFPqjRb6piyflJwwExn0yyT9OKzITObw6hu2DxBiTr4oJF
    h33qOaxaQnmtsqmWuAiXXkSg3uB+HI0m8kwAzTyqHUhIsBya8unnqfRIlYhLBVMZ5TKcUm
    Qv7Mt9W16cGr0vxU7BEu84D2Zyt4gYF7N4KAqDDBp32p6+T4UwBQ3dvIjJa3mZDz5CPyXz
    a1lOMxFwtn1ISQNifewK4oy1A6TwNXVNKD7R49NvYeP+CbELyPWQd8aWxOZw
X-ME-Proxy: <xmx:9KYRa8Kbqz2feUDN6DNYcHed9QzL38SxrRJ2fSDaxbnxByL0EBycnw>
    <xmx:9KYRa2Oow9t4TUowXtCewci5EACO4c51H5vLHzmNIqWo3-nPSvs6jA>
    <xmx:9KYRaxrwhX7SdlvUgSMM2TnrM7FThbOynY2Q_KWtfV0Fsnp01ch0SQ>
    <xmx:9KYRaxJ6pJKLVQsxilDkyfL6wg6Qv-CKMMzPElrel80d49nW4jolaQ>
    <xmx:9aYRa3_t3M9Nip3hiKbwuiKVMDQhABuNFxeJXAY1q34EeMbu41-peei1>
Feedback-ID: i80b64ba7:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 12:29:24 -0500 (EST)
Date: Thu, 3 Dec 2026 09:29:23 -0800
From: Juanlu Herrero <juanlu@fastmail.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, iommu@lists.linux.dev
Subject: Re: [PATCH 0/3] dma-debug: skip irrelevant buckets for partial syncs
Message-ID: <axGmK54eeH7A436k@devvm8761.dkl0.facebook.com>
References: <CGME20261110213736eucas1p1eab83ca5602049b731a5e4937b7d8c4f@eucas1p1.samsung.com>
 <20261110-zcrx-dma-debug-registration-v1-0-48743ea61631@fastmail.com>
 <778b6afe-b25e-4906-bf4d-c6cead3bddd3@samsung.com>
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
In-Reply-To: <778b6afe-b25e-4906-bf4d-c6cead3bddd3@samsung.com>

On Thu, Dec 03, 2026 at 01:17:34PM +0100, Marek Szyprowski wrote:
> On 10.11.2026 22:36, Juanlu Herrero wrote:
> > Make the ZCRX area size configurable, skip DMA debug buckets that cannot
> > contain a partial sync, and add KUnit coverage for bucket bounds.
> >
> > Earlier Fastio ZCRX registration means with DMA debug enabled:
> >
> >   driver   pages    before     after      time saved
> >   mlx5      65536   4.720 s    0.942 s     3.778 s
> >   bnxt_en  131072  10.658 s    0.556 s    10.102 s
> >
> > These runs used an earlier patch revision and workload. Later
> > SG-controlled CX7 runs showed no overall registration gain.
> >
> > Validation: KUnit with KASAN/lockdep, W=1 build and checkpatch passed.
> >
> > Codex assisted with implementation, review and validation.
> >
> > Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
> 
> 
> It took me a while to understand this optimization and indeed it looks
> correct. I would like to take the whole patchset to dma-mapping-for-next.
> Any objections about taking also the first patch via my tree?
> 
> Best regards
> -- 
> Marek Szyprowski, PhD
> Samsung R&D Institute Poland
> 

No objections from my side, but I can also re-send the dma-debug changes
separate from the zcrx selftest changes to make life easier. Jakub and
Paolo what do you prefer?

-- 
Juanlu Herrero

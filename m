Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400682;
	b=llSgMoVsV9G9s61grM/nZlxL8lvIgOFL9nvIq3Y6TXqPU5ptWb35Om4UbI6VEckNcLUv
	 D2WSIIBAKdrnjxdHMthmRqAHVEg2EswJkvLLT2x6keG/yzH0nnGCWQYob3E2h/zh+S751
	 LeXzOHLrWe6KoLND3zUR7SVO5Yr/lhxuJ0AKeXUhJgkQjoBmnAsW9mjTLhkM61jUXH6yC
	 XVitahA6KsWph7pt+UNN8AX1qfyUIuBiBBOqWipsfo2rfBF7ckViohVIH9+pLYJPht2di
	 75Px3pdOh6j9TNxjquqCTzAG3YTIUjrtUzOKjQlGFbokgZTOb8/s37niG0/NoCT9PyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400682;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lc5FUU7gxC2GjvlQTUeYfL0yTTyqvircAEN9nrEiW0I=;
	b=gw8NxybO2gU6+rs9dKuzlkY8aqqXuso4ap9k4r/qwy02yoD6qd8t1TGNYsGfYeuQ52Ay
	 dyLD175FOP0qpan0OFs/5yLydSlefiTNFSqz97291diXt/1EKfCfA7G4I8+erctHgBQWH
	 sahm2NinX3mPrlBMeaM0BxqHlo4x4Ea+RmV2rgR5EKO5akIocH2tWsprYhkmEDJ4bRYml
	 HOMuqUrzeeHpjNpaTtckOGznWBiraZdMmnZGpuwbRQpQVsXYf6tOVRyBLazHtTsCGii0J
	 8a5LLksPaSnLUtMSytyZTLAr0+2+yaOaq7uanXiB0kMR+Xk7uoL4HQQXzmoEqTC4Z4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b="KD/RZVVG";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l1JkG7JR;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2737C606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 16:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2737C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=KD/RZVVG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l1JkG7JR
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id 862DF1D0017E
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 11:11:21 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Fri, 04 Dec 2026 11:11:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796400680;
	 x=1796487080; bh=Lc5FUU7gxC2GjvlQTUeYfL0yTTyqvircAEN9nrEiW0I=; b=
	KD/RZVVGdx4F/5yh9kgOQ/HFlGiGS4V8BPeSq0S1RvEwf1JNM7c8Mj6KT6rGDQ9D
	rd2F1pmd7fXOeHzHktlDYGS1qlrTYHAyVFXCx3UbC/V1dvAmhcAgdq7CQBTM1QWr
	tJOE1NPyTXNF4BuCcyPfvN91cJEpY1M95vWXIXP55ZKumw0kJuPEau2p1LNq5u/6
	MqjhOiuTsrAfP4Ald2wrxFNbg41/xc+gyA0e8mPG9VWN+8+i+VrsDTnd4vOX8eU8
	8opa8rMRKL8iqd2SwzBM7Dx9O2W92qFt26mUnvL0sxsAxBEwVNqbqgY0tgbCJwEu
	kfvVOCOwsOFaN+qXus+ebA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796400680; x=
	1796487080; bh=Lc5FUU7gxC2GjvlQTUeYfL0yTTyqvircAEN9nrEiW0I=; b=l
	1JkG7JRiiOS24fOKbjxnUpF4ts+znUm8RJPZ9MCFFXu99fLMNU7Euwy6NkDbgG1W
	StWHunYH2mipAnDhP/JalcKmHA7iTR1H3Oi35aRt0xOSLE8M6GNzKCzQ7r+s7FZ5
	PafOfogCnEUCVXSUszuLhh7amVPWRAGZeJyOAlrrvATlbe/KhRdVfnFx/j8Y5Jfd
	yy2rzbe3ZX0s0bC6/Cihf6mzuN1QZtbAUV76muU8ThTesPzCD10KNPxCE4/BW8Gc
	EzrXKho3QEx7bwMxQRD/3tsHT/wiWZwn2Hx6mfzMtrnP5D45qOM/9IYmsjPvwsE0
	DNxwq2ImZBrkKFOWWABwQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796400680; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:HO/3SqJIEAGozgi/I5qcOGQs/aG8n9+945RsBJZiNx5U4bk
	NKJmKkSkRdTocm1zAKzExfMnmL0QzE+sgOOq0P3DtwPlULvldGSz0HKAFugP2TVI
	UK+yGCpJpgzhZM4sQxY0Yb65Mn/YfxLJMAq6FD1APbsA7DrHxnodpGOHbN4jWIHD
	V0D8HGz6bDcgGqQCSBcvCA9u1A6GlZpCgv3Tg167Y7FncVA0GFShu568ZIkM3pxw
	Pit0lYtR7NCcXAEegd8Otu1Kl5fi8JH6/rmW3ZEKlmaS9VfaAnkobPAbxS9B48+b
	DI1qKPDCynujnDWOgA6Hu/HMv02e1wjmoB3S7QA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mIbi+gAKNoohwZmiOayOVGTrNEZ2vMEo/MExzYdg6TY=:lT3bSwT/9bkoQoPiUoI493wiIXXLDRU4HyhrL/OhFdk=;
X-ME-Sender: <xms:J-YSa1e0YmA0FiM2v7ZkmforIqptbVVul8HjUapBbX8lVX88kB0y1g>
    <xme:J-YSa5uSrs-890QPkC1I9wWj7-KhdrOEAz2QpkNNJ8cMxyW5ShFGbTv0pIK9uzavj
    orISm3x_BAlsFAebtvhR4mpgJ2KoTlW1l5-6RFQAUyplWZEiKO8>
X-ME-Received: <xmr:J-YSa8i42W5a4ouHcCVzPwzq_TJ6j_beDdK3iGNVfpMjqZVhk2FblXMwaRRkRg>
X-ME-Proxy-Cause: dmFkZTGZ56Bfp4LJi8+Kl1hBq9ozwrye0bO09P93qGHUiEI8LNQ7a2l/9Nhjdvy2pTekGc
    4VdK4z1390GkqTlyhJ1hbdHSJx4Wlo9YpD+5mQEI9n5JJVcxgmumKe5INzzlyAnMQ6T7Ho
    2rDxBhd+jqwLZX3aO89EHeUWLe4ZIFkrPS0KT8YkjOi15PoH/C1jqY0OwcEjW5LsHRuHfy
    yzlx7WhBp7wZeeEKZpJDl5KXjDnzu923kSnn/cCHn9WVHe2L6hJay0XE0POhEim+mBg8Sm
    ZAIWh3IFVrbnCq/LUvnAPX1xRkOv4NmwhqtLA/jW4PxEdvHa8lpr5Bgq0CSsTXhySciFWS
    cdxXzqtw+GTqpHEqQd1tjLYGDni1K4rUI+YSVGslzYJxsk/CR+tYqCcnpbk6uu5LusH0/j
    10x8LEUq8YhL7pVGyXD7EHTIty7AGdcs092aQdOdzPFObs8qfFzc9arkqv2pJS5eGt8RGu
    oRKNJCjvIn+tuijLY47S2Ek878CjeIRFxjfUNnMb2BK3TEPP09p7CE6au3DwjeAlMZ7YmS
    B3Ejz5UI4mMqB/aQpipKq6Tu4Ym8YCOsh/qHUxu3XsQlEHQBXZ/0lXm4btqfM6doKDC6PS
    A3s3zKPBxjKM1GEoc+ZIr4t/WElr0RVb8+CIxHL1kPXlV04VqwV0O+SPHivQ
X-ME-Proxy: <xmx:J-YSaxupwaR26b7xGisQYGasHG6mU6qspLMGtcpGa35JNGNcDtsXYQ>
    <xmx:J-YSa38lNe2Yh6vD8kwiI_Gsj-AFtF67Bzr9aYFy6PLPYWSypJibow>
    <xmx:J-YSa3YEKxA9N_6XwykEZUn8pVAzZnMBVjKOFfUv62VtryV9cF7LHA>
    <xmx:J-YSa9o3ksBCm2aJG2OEo_ws02016aWdWzggh8YlmuGrYvRl-RBm5Q>
    <xmx:KOYSa9WvVVnINB2o0sJM0JifyXDuZZl1nPU6uYymUc1VgnJyGHdycpIU>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 11:11:17 -0500 (EST)
Date: Fri, 4 Dec 2026 09:11:15 -0700
From: Alex Williamson <alex@shazbot.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Josh Hilke <jrhilke@google.com>, David Matlack <dmatlack@google.com>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Sagi
 Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org,
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, alex@shazbot.org
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
Message-ID: <20261204091115.6a24dd76@shazbot.org>
In-Reply-To: <20261204082456.GA17602@lst.de>
References: <20261204015203.318020-1-jrhilke@google.com>
	<20261204082456.GA17602@lst.de>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 4 Dec 2026 09:24:56 +0100
Christoph Hellwig <hch@lst.de> wrote:

> On Fri, Dec 04, 2026 at 01:52:03AM +0000, Josh Hilke wrote:
> > Add a VFIO selftest driver for NVMe controllers. It binds to any PCI
> > function with the NVMe PCI class code 01:08:02, so vfio_pci_driver_test
> > can run on the NVMe SSDs that are common in servers, and on the nvme
> > device that QEMU emulates.  
> 
> Err, what?  I really don't think the kernel tree is the place for
> userland nvme drivers.  Use one of the existing well-tested ones like
> SPDK to write your tests, please.

This is a device specific selftest driver, not a general purpose
userspace NVMe driver.  We're implementing low-level tests around
DMA memory copies and interrupt generation.  NVMe is an interesting
device for this as it has the potential to support p2p DMA and
migration.  It's also ubiquitous.

Full function drivers like SPDK do not provide this low level
granularity of testing.  We're trying to test the vfio interface, not
validate a full stack userspace driver.  Thanks,

Alex

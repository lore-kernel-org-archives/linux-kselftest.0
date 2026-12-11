Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012797;
	b=YaaKpGkPQY1URrsRNF5DYPcQJh2b1ZMTjdpEXgLuE+gbLwJOJwzLbCzMXCjyn2tH/imn
	 wTs4y5+QZN/wqGrC7v0x0qzBl5a2vjv6g3MIDoRDtNAPqUIGyBg775BG/huE+TV4kIEtR
	 vIryzlZQG9hzWANLHi8n8fRnKIMxjXROkGNXtqqe15hK0xaMyqGxuEKxbSzHet35wQlc8
	 ym2/gCsIAaMwqusheBZ9zm8F4B0mkzv0bmWwiuY37AnZJ6epwKeLlvSkLOS1F8dkmb+rP
	 +G8BnvNYe8S8csNb/0z7b4r/Exilj627WUVG41yWOGACzIUUOrFSErZbTH/BXQX/69w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=;
	b=H8RchRfCLBBsqZi/aHh0MF1cCXZkUugHW7gtVI0snwsY5TJkRAVZxwUAact07QkihmwA
	 Uwqu49fbKeRGNFzpokLTQDXp0KmlxwBRhTAZWTXGsWeOdayJAp9RS7qeMjZnx1V7hb3/6
	 r069xLr9YhUkcoaSyssGOz6v1SIL/Ri7Uyk7DjdOtesBFZuCJWOPf4GtTYyF/s9+mdMOC
	 4fxapbZXvex4JCHqz5nEOhaFM9YJ/9yHWBAiBHiMREY1ti/6UHVuIPLDI6O/pQmjt/BhX
	 YJFLLeLHNFFiY9UrsLWTT3DWFKyLPdCNtoM6a9LsMoEn3vYzU6VCDJW1sQO1hzlZv+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Ex/17GSM";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454CA606A31D
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 18:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ex/17GSM
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f47a869962so5204905ad.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 10:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797012796; x=1797617596; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=;
        b=Ex/17GSM+zZvXqF60vo7R0yzEnOaQOvZ/nSUW53EVoc+wTkDxq1Ett1dWNxNnRD5yQ
         g4B8LuTSJOSKmLIRYrSBFOGLxrIcGFPlbd/quUO+UM8Q+bkm94VyxW6NkjXivBZDt9X8
         lzL0xpxfM59moMTce3ODsesrsVhBeJRn2432VTZ3Kj5zTtECooTLuD4ocTNYf4Oa1WgX
         0OBblhNleDTcugaseYVpHc4qziH0A/x5mD2h9TFWymo2T1/bP8ZGhQc2fZ1bbHUE6BWi
         V6X2gzpvkbHO/oC7bQS6LpO/hdzv6c0PmPU/JrBwYbT/eXZPmTdfzOzfL/+WkoMmPxzF
         /REQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012796; x=1797617596;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCOfG9ki+cMhpXmsZGj6AfW844sxz31EKmg/Taza5E0=;
        b=YacQO03u8U+MoKv0XLWkYXA1r8ntTWaICjlf4uEAM42A0BN0g/HgAN7OsdXTgrPDCp
         ytppBJQ+m0FLxuzPwQ5UBknygFRGKJfpTfFbiYpFgkXwH0hjo3cbqSml1jbvPs0DDXWA
         hDrV8LYBqTTFh+UzGA/vvk8YXml0kbWAvpRJYZW4+Eym5qOE83gedyTRzPvqXfk3eSps
         nVDFpLfa0mCCJtuVQoYTBst4V2JpxAsZtUQGtQg+7p+YlxNUqqbgMAOX6rQHJwb3iqil
         nnXukj3CcS4xirkHN3uwyvJjzoI1nlj4h6CT738v4+0UA5o173eq0LMvFSztQuXUmDzx
         T4WA==
X-Forwarded-Encrypted: i=1; AL+hErGVrk/1syXz4atRqXc+6gV2e4MuZTUKT5kP9vs/AJotWhDZojFfxhXuUoc5q0Uue/5CUp2PPK97bEV59aJZ5vE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGjF7zkHPvGFPx3V4lQSNEFhR1TvkwDDUe8rDoafB8Ylafz+3/
	uY6l6DBJMfTYEhbBue/WL3E9/KCDS84YIQiUzUaFF9BB8xDt0PKfTG+WUoRnYRegBA==
X-Gm-Gg: AZFdTZd7LrSjA8tAhZEx4DxQAe+fNasCCleMUliyil7AlnwY0krpy5V0CkdvBuipYKw
	zW3VSBqSsmkqJbH9pLlV8sYyZh9OyBAx7E+m2ndCMcFIL/hImd+DXmEP97vWmYoQqJCOM70NRPz
	8dZ0RumtpS3oLLVW8J7FvFG8P/UJYfkwhINS85x71aELRxb/PUvRsYC7is3e920Nwi3PHdttgr4
	9zvK7UoEC51ifRu6RE1VL9ba0zOjY2kmoahoJGKyimGoACOC8/P1oUUqKNFXqP6IDgXnp0oYoBx
	VIXdqMOaLLrjGThVtwB5qAuf7KcKG/t/kfWADxAt5LJjJTEpp/j4V3rdV2tZkZlfRSoKPo89o+f
	wI3f7klhKLlFClzaIEn5olOW6tptqmo8BNFXy2P1p5KMUY2JrXdDLJG2/70kPbx/VKdS1fzIGAR
	h/2Yw8/cvf5g5oP2lwpH13QT0hHltwexomnAXrnrAdQd9iW38BrBLERRp9ji30gE4Hy9kC0K1Bl
	dAjnSMUpRlht1LQfZQdgAlhP9/sHNR8y5HGU7+6xjtR+SxevJfPO5XF18m4tILw6RMd7HeJG8B3
	KsICxBBrvRyHwMbxZsDS5y4+q1luF5lbBsTT+VzMNMKeSAD3/MOKSqCee4YeN5s9pcOxwcRNCab
	xdI9lSnfLnw==
X-Received: by 2002:a17:903:2b0c:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f47bc42876mr39937765ad.45.1797012796141;
        Fri, 11 Dec 2026 10:13:16 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d0511sm23776465ad.5.2026.12.11.10.13.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:13:15 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:13:14 -0800
Message-Id: <DNI3VD8KKTYH.OUB0S41QAKTU@google.com>
Cc: "David Matlack" <dmatlack@google.com>, <kexec@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <linux-riscv@lists.infradead.org>, "Albert Ou"
 <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 "Jacob Pan" <jacob.pan@linux.microsoft.com>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Josh Hilke" <jrhilke@google.com>, "Lukas Wunner"
 <lukas@wunner.de>, "Mike Rapoport" <rppt@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Parav Pandit" <parav@nvidia.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Paul Walmsley" <pjw@kernel.org>, "Pranjal
 Shrivastava" <praan@google.com>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Vipin Sharma" <vipinsh@google.com>,
 "kexec" <kexec-bounces@lists.infradead.org>
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: "David Matlack" <dmatlack@google.com>
To: "Christoph Hellwig" <hch@infradead.org>, "Pratyush Yadav"
 <pratyush@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
 <aw_GRSQ9qoLhShG4@infradead.org> <DNAF5ARP5PDX.U9IPGTUI5XB0@google.com>
 <axEgAvVcYmO606II@infradead.org> <2vxzzeumtyul.fsf@kernel.org>
 <axwgO_o0CmKt5Tiu@infradead.org>
In-Reply-To: <axwgO_o0CmKt5Tiu@infradead.org>

On Fri Dec 11, 2026 at 8:09 AM PST, Christoph Hellwig wrote:
> On Thu, Dec 03, 2026 at 10:58:26AM +0000, Pratyush Yadav wrote:
>> >> it, since that's how drivers like vfio-pci are expected to preserve
>> >
>> > The main concert is adding it without a real user, which is a complete
>> > no-go.  But even with a user like vfio-pci (which should have been par=
t
>> > of the series) this looks dangerous enough to not be exported globally=
.
>>=20
>> Why do you say it is dangerous? What's so bad with modules being able to
>> register with live update?
>
> That you can now persist arbitrary state for every piece of loadable
> code.  This includes every bit of malware.

For this series, I'll drop this patch in v2 and make the test driver
built-in instead, as drivers/pci/liveupdate_test.c behind a new
CONFIG_PCI_LIVEUPDATE_TEST option, so the selftests won't need any new
exports.

This patch is also part of the VFIO [1] and IOMMU [2] Live Update
series, where vfio-pci and iommufd need these exports. Is your
preference to use EXPORT_SYMBOL_FOR_MODULES() there?

On the concern itself, couldn't a malicious module that is already
loaded corrupt the next kernel with or without Live Update, e.g. by
modifying the kexec image in memory? And that is a broader attack
surface since it affects normal kexec (withou Live Update) as well.

[1] https://lore.kernel.org/kvm/20261102153656.1431701-1-vipinsh@google.com=
/
[2] https://lore.kernel.org/linux-iommu/20261123044949.3610702-1-skhawaja@g=
oogle.com/

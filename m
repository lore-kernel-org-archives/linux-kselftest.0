Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797272308;
	b=yXDtZeqhE2D2/kMih3wl5jTF9JT9UcHPTTikdGRrevj+WBpPw2ltubJTsV0+is/oXPm0
	 n62aRkpdU927I5zTkod5pxFDRcKcnhu5uTGdiNTlzhL9/yf6Us3oUF8G7qbCgMJ/guljO
	 LaoD03MizvZ2aHhlZGV+ckNE0G6ND7uORkooJqmkL9fSVuKeF1bb8tKv+6l1uqHw3jhxN
	 J7rl7CBezTQjAU2iqzduc8MucrZsYakoQJVq3XNMU8ZQ6ziRja2zdI4s81oRJ652C12Ly
	 BcHEyPFz5W1FIlMn+1IE0JOBl61SR3yLeKV9vyroHhr/Xu13SJlNGeCaiW57g5YElsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
	b=Qcoke0sFyUAFmcARlYFBWFjfi50p8eAVht/aiEOkcscWtsptbd+xyutl1dzEcykz+R5r
	 GME2aaxKLbnZfesWxVHn44UMrbd8tIaoQ4cEkuQgHdzz4DYgpht5BvGPst8fQ+vYloXDE
	 FhiR2lVPaAOsDqYzvPupRJbCIuIBsgu+CoMUP7fX2GZDLULQ59Ihge6epQOV+BxtNcEcz
	 +mBoskZSv8PZE6Ek4123RYnPEMIT5Im1SSoNApab66gQB01snZivYUYajHjBhOEPz4JuY
	 DPCw4hriIN5yEoVKl7ZLt8TJMYkgYCLNTFjVUuO0JEdSz1Nxc61OiBIuhjntkSAN3Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I8YZabhi;
	arc=fail smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E051F606A324
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E051F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I8YZabhi
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55c7445cf85so10461cf.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272307; cv=none;
        d=google.com; s=arc-20260327;
        b=Fo3ip4DuYvWoOxj5zcb5SY69+zqbfoBHw1aW3w6ol+56de52VDGs2wWlL4EAao6Ue+
         7C7QdImVVv6OFNBpAs1MUFEbPo5lsdusXW5uGimWEsrvMK93gZ5WyUmwFrXK56T14TFE
         7VCPIw1RbskxWk5q5lWgF5nBffOq2vs6/wF6oEagVAFMrIe6qvRMsNgsR+S47GoEtw9U
         sMNKE5NfTbGPRjS8aJlXoMlwVh+3ld5RZ9IVCMCB2S5qIWfPEUjMiEo60lv19P9zst19
         3FfAaSk9PB/oNdnofMswnVJalA+MReaw443/lNtNYmIM7ADtIEpjfDErlSlNfUzgEOkn
         lzjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        fh=BXao691gZu4srziE2TamBALG6xW1srs9zohEjGB7J2c=;
        b=ipT7wFQd04lM5/uOyepNcqOZVlBVlfl5VQKY/UEZot5AQIAbHlj3AU5i7JjRLfs8KX
         mwaa2GDV6xBshqWaQZvrPYqVwekD1c14aqfQcQHe0imNu48vJEmrG3ZC4bw1kbHLZ7PB
         LcP7JnUqMbsmURGNvzA30IdcyzB1ydbc6r4Lv3tU3pipPmGHMslTAAib6Vz0xffJgqD8
         cJRUQZaIUcEag8Nxa/BtykKNAPq4gJMu2PxXI7G7oHGP3yMgKXyfeGgSo3xvacpnHcgR
         plajV/S6JpHJ1Nm9ZNIr40Y88/uBI0ohc1JeP/dM68nmmLXthPlgPPpci2lIS5BbfCYj
         ap5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272307; x=1797877107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=I8YZabhiTAu4ZL93CTpox+/p7SoWhjbi7WXVSHYOCS1dqldlrDcp9ucDae3uXk+vP6
         7oiPRJIGHmCiG+8NBaX9OkPjf9bMdh3RL3lq/JeDV1X4IYv3tUnbSpSt4uuaVwSI9XIX
         z0kbgkP9gcf3TjJpGFWXPoWlF4yPy4/gS6SzwZmOBX1vVZv7wiVokIaGKEAxQ6q184A0
         6tFXS1dlIXTz7MBt/ZOBMsp0Z46wREqrPhwu+HfdxeeC4Wks1gGPo7rCevdwVMMEWt5A
         XO1HYyF+4xG/2+U2kdEhAGhC4W/E72sND03RKRgztvE1P8L/mbkO7deAS+OvHkHdvocH
         ct6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272307; x=1797877107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=KUjEn8voGZULQlFhwwMtKvxRbcrquAf/M7Ym3RiLVG5ESjX1zpKtcaO2SeSlOXBobD
         uEBjwvPw3y5H2moJmqRkF0MeDsGFPMJq9ZYMbHMOxs5L5ARzD6DJ/ttgDnd1baB7zR0F
         3Bp9WtKtP/c7xbL1JQnk8sEXTPrJv2CGql7Ow7Ml3Y/L+2UKAwytL/tTKpFA8u4s8fCK
         IVHjkk5/6YrPivPszzVdLZaqsqVrfHGquk7WKfPvEHOdq/EsIHjRmpdbwnkuO42zrvP5
         pxpcLdtrtCjBInWQvS7Dp+XhIgAhhl6cPRXy1iT7GcayV0S4vp3YxfnPzL3BtbHPiR8h
         lpmw==
X-Forwarded-Encrypted: i=1; AL+hErGSCtAYbYsOg10LS5dPI2qGZdxFjKGdlQ+MfxxPia2DggNZZGYUh7sgAt2eovqumsLF2WMkYyX8OLhtYCtsAxc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0I2vvRyK/2Wfl8TT5tU8vNgPgYjYtg/YJGyEsxcB5F8+b/kkn
	3+/HxGTsmJ8lMwvbnZANTouqnUcmVZj1TV5M9YbthVBBmCe7F8Id414k4t/8vEvpLm8mwtGmPfS
	1s/PPxKc00EIKIbn4WMiIeIO744ZAOckfM0kAxGQu
X-Gm-Gg: AZFdTZfsAX0p4nk8pwsQCm1drpqt3MPpNgYL4ZDjXei14gA1kLjstEpyIZ5ApVuE5pN
	b6Q0meIgdu2plGOIzRk7SD+6U9cuX/hov6m/w7/jfx7Oe3sapf90j74VMXBe70cMkU0WPWgApkm
	YpZ4FctD88CNEhqNFC8KolsGry/TzDkO0dgcI4+t/oNcSHVubpCQe2Ob0fpHJimvwMBdKe0jfJi
	lQmcGXiqbyfpZGzuk6f8oSdoRDBeHLekzzDclUmMVn5jh+Pdq7cRWcFADSWiirFRDXAbVd9eUT9
	3GTVNpALPaADTIJjeKZhHewx9G6+UX1/YzJDR7+fTWlR0YZ2yTtTJjZCAotLeljQUO4CCTKBr/j
	DBTgK1xVsmhgb9XRSyuiQSF5BV3Ie61GvDGU3iamW+6zjDBJycysrDFmfwcMWQB5SPjLnOLIql9
	4Uq/hNAFp2LgLmEr/T9p0DVXw6SDfO2cQim91u6ey8lmLx1y8=
X-Received: by 2002:a05:622a:2516:b0:534:313:9b4e with SMTP id
 d75a77b69052e-5602f37f410mr121191cf.5.1797272306312; Mon, 14 Dec 2026
 10:18:26 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com> <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
 <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com> <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
In-Reply-To: <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:18:15 -0800
X-Gm-Features: Aa3M54qU0SJax-iiARVMTNrJ95TjJzyWW9RUB9VjDdMaG4o3iqsgPsjUC90ay74
Message-ID: <CANruzcRKnGVyHQ+A_hKrvOSstpTALKveT0Z+-_R7=pLREQAyTA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, djbw@kernel.org, vishal.l.verma@intel.com, 
	dave.jiang@intel.com, alison.schofield@intel.com, 
	pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, iweiny@kernel.org, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:38=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Mon, Nov 30, 2026 at 10:08:28AM -0800, Sourav Panda wrote:
> > I was trying to keep the errno unchanged for existing character
> > devices, but being consistent with block devices makes more sense.
>
> I'd keep what you had. I'd rather not change the error for all other
> character devices. EOPNOTSUPP might cause userspace to "emulate it" and
> that makes no sense for e.g., a tty.

Gotcha! I just posted v1 yesterday; it diverges from your comment
here, so I will fix that in v2.

https://lore.kernel.org/linux-mm/20261214030448.2826328-6-souravpanda@googl=
e.com/

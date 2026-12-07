Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681147;
	b=P8CXG9W6wN1c5sXQVfdcDIkfmlyeDAxfKBNIaISvoeatrneF/qmQO92SC/gPogbsjZHJ
	 vk8EWyDSRJ54lQt0i4LcObkX83mibmjhlh/mvcuB/zQqsx31rFmxS21nsLGQSpIqRO2o8
	 zpSRfuUsJeiRmLhGrr7+opLj0kGLXG+n4ZrGWFdxOKE/PL18JMzWtIJIOCNcDArdSU8BW
	 wBqUaMQv6ukjIaMoJkcjN5pOZTzsnyGlyCuaXIGNZuIM+8QBT2dCdB1FCK2EjdQFCaQRq
	 xvT4khd9Y+6ZpYyqCYpkbdcG2KZLZxwEd8tlYcPlHAqelYPqzDBlLHUh+D3ipcNY44g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
	b=5bcFWxPKftA3zQE+exDzth9jHPM29G82/KNCw9kN++xl5LIT+tFFs9P7Bj+fBlTeSjns
	 8PRNhcphEUfvYPvDDHP5mHp+iJApXWTXQLVEM0OuyL6BgFq9evkrDY+IZFoROJvdS0ILv
	 UxRkeKaA1q22ur5sw6e+mE5wO4jdOYJXlxrBuJM24YjM2DGY0SjR82Q5bYwLtyGFJi5fm
	 efm+3Jm/BD32VfKYHG8PZluFHg9PvbWx4hwnwQCNcG84o/a4TpCoQNgY55h3hh3e4QEee
	 z7ug8WKuDi6sm9w+M+NP2WIt389MUPqfc15Pr4x1KA8WagZrCxS6d12+I0NQSfd2vzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ebCOLfhH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98B2606A686
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 22:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B98B2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ebCOLfhH
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVux34179732
	for <linux-kselftest@vger.kernel.org>; Mon, 7 Dec 2026 14:05:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=5L9CVMNWhkc
	W6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=; b=ebCOLfhHCm87IV1THy3eXIlTzzB
	kYFcgafNhp0QI3kLt7fbQt59vHf5X37e8K73b8i6DMgey31KGedO/KsqP9LAqxh1
	FMBNfxEg+1/rLHA+iA7xxu+/pOtYAay6koVwccIK5GYPqzrRKiO/iBHa3qputY10
	eVA+XO/GX7Nfcc4WfHAhuppcO3TVne1RI1K8amHCbNlc3dfdl+6yci5yYFpV3s+J
	m3sMApFf9cSDIg62JB3K2tGKtjvvN9WcLgwP9j1xBqecFMSoFCt+RR/BfqUGSBWf
	kHqiD81bDW5ZP4ux5X6y7kxxIYR7GUabIppT6/1CagTEBlplYXAB+ZU1R6A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd52nsk1m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 14:05:45 -0800 (PST)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so403978b3a.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 14:05:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796681145; cv=none;
        d=google.com; s=arc-20260327;
        b=ZdckVh9w9tgpQgoUudoI6pnXH/PkMMDfMTrbtF0pf8gbk0LY4fBZ9hfcJBR044EGtN
         uDV4+6vLwWaPWPLEZdO2ZvtstH6Pjql/CZAfDCxyKkMiMrmnyfh1Lg5LymlIfB8muWUB
         EoQ3GhopJOB97NgUwhwFxqe62Humo6It/gekSAg/S0lA2pJfat8lqZzKjhWfMT/RoJcD
         R+o8Rj+dO4wpPJ41hiz+sM3eD+OOtW57qEcw21XRteuo2azyFQVWH2rpmB0PTjfM0NKG
         /mdtEjyft+MagbS+6KKBV4HdWRTn0TkwR6300J/tvqgorjkSrUUL3GvKbalt+Jaq9cMf
         NB5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
        fh=ncsoBW/En32Z+StKRkuYP3ZZLOwSQA6Kfsprr1zL1+w=;
        b=Wrk6BQ5M0gEAlGSIShjCfhU3oFEgqI2GDP7ZAJonTcgq0SYfaqCEhX0p8BQEnEY3Tv
         34t+QW7DpYBsOUnJqp2Ukr8MJ50dewrCSSivXnWcMwFXzMqenKoiEwau42bt7KAwlvkk
         68v5FfQXLGhxmcniprmt4EJllGATg937SzMPjLjJwP0N8oxCJqNUGyfeSutvyeR9y6ib
         KKrhGA+dsp+rrEJIzQfPYAxdjs5vANWrtQNkwrb8bSIOk3rGWUjiAWdwpOFtF/Y0BvG4
         zLYB33uXS4nECrpqpmqNjfTFaUL99XgG7VALvI0JQmeCMetBkioe9c27WQpHoNjfVwJ6
         Sd7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681145; x=1797285945;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5L9CVMNWhkcW6cyiA05vGa0OZEP6AxKmgKyflZ9Rd/o=;
        b=v9615O/22NYmu78VYDgEfqouJJaqjtGvrhQqmuutXw08pthu88Y/TgKV8SCW2gtzfZ
         TFSbuoiVvZfcrq7qUIShAv6Dt70qTHOBj5fWHAND0kZg/+04D1ILGA20tUhuOCRsLz5t
         k8NGRi9wQSVcnuCRAFgBUaIac1OolXTch+LrMs6a9YDCkdUNUE8DcKrBU1JHQLTI2FWs
         htfPZojcUGVSixxNG5B0jt7etBZ1BS3eTIgqg1AQWzhz2dx3wI156JfetOP4WQDvFouW
         n4Q/DkfOL7rBruVLNOSmhpsyspF4Xgn4yY8a2FwHA31dby6+ONlQMhJ8vMKSNHbDZn6u
         1emg==
X-Forwarded-Encrypted: i=1; AL+hErECKhr3U5Cs6JPhZTAF0pIe9do0H7unIhbeepAeZ/9knNcCHN3YgV4c9ZuAPEx2TAHngE7TFbnPunnj0atsT8c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1SDDK2FGBPRX8Scxn5rHZIzQP7IouxLP4dOppUOGiIOonpDSD
	2IHMo8/Xdi/TjXNwPKg4fg+4xQzHDl/6zh83pF2nRnCb+27lAMlOD0/iiLpF1XTXF/Gs/RQmiOu
	Y/Eu/cbuzxyXO/EBLIK9+Uwwjf+wDrpnSpnCsIAbhb/FthJu70eiS2KpZ8aeGoGfinomd3vUfQH
	/UgjV4vHuoRS9jvtpYvtkVi74nr0RxQp2RS2vSe3wLzak=
X-Gm-Gg: AZFdTZe1MFmRZQINCprNo3+k9gUAYO5Ld7hGClAfihsbHp9s8ACc+ImQAZ7ZgB6zDu1
	wGNU9NCd/vmyG8tCDKguQg3THwUU7BnFO0Yb/pe8txrk7nHMhIYNM2B0lshlcHCvwj9yDS7nHJX
	i9nK5oPKTAojd5J7lbCU9Mf8aHNdYWYFXUy+klE3+oc44CqpwALDNIVBfgoF3lkc18xxcmJVX7H
	LAx3c3OFjGAieYtVUavgddD+wNhr0JzatN7/KtRopnF/Ctxibo=
X-Received: by 2002:a05:6a00:4008:b0:8e3:d69:e297 with SMTP id d2e1a72fcca58-8e39c2839a8mr458872b3a.21.1796681144597;
        Mon, 07 Dec 2026 14:05:44 -0800 (PST)
X-Received: by 2002:a05:6a00:4008:b0:8e3:d69:e297 with SMTP id
 d2e1a72fcca58-8e39c2839a8mr458858b3a.21.1796681144172; Mon, 07 Dec 2026
 14:05:44 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-6-toddfreed@meta.com>
 <875wxjipfb.fsf@all.your.base.are.belong.to.us> <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
In-Reply-To: <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:05:32 -0800
X-Gm-Features: Aa3M54qjNSBjwYrDrToexW7uTg1Ql2cdfpmk-p3gxFdK-tkj5iECmeOMTxb7P78
Message-ID: <CADh2yMw6tQq2F8etkCkA=N7zk-mq3tNf3=U1=unpKMtrC9WmXw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 05/12] net: add METADATA_PSP dst to carry a
 psp association on an skb
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: MIpG9hfebFHoYMSeMhWu3VQ7QlFGFrlx
X-Proofpoint-ORIG-GUID: MIpG9hfebFHoYMSeMhWu3VQ7QlFGFrlx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX133VVZPQIwlP
 hg0l+kWkd0Phaz+EOzBYWv5a6hbLjBwzlmEtS3X5CEPm8aqFA8OKqLcBiLrouOd1ZEmBjzZk8MX
 9Sfe7SGlgae0WEzapvnx32aUDdnM4EA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX916JRwaonyBo
 YEMUHCynf55bUjUokokWUSVZtAlbCet952xM68GvMsLbtbIk7nAAqyxRxi0MfpjNg379//eP6P8
 JpjIuWqAcd2o8cVE07+uTKVYbe4Uc6d7jEOsZ6hQOWcg7/CGzJn2sWIWY95H8w4F2fNJze7LVWt
 k0UrgnvDE2BFmJGEzFsk9t/x5iKXYw43U2ssHSk4bMXJSiNvzj419c2WMQNRRz5jvr3Pz49qciE
 CEN1KlHeODSzoZ9NuHRfSv+IWfvLJhH1JajUQ5Fc4gSLpvqdPX62NUWGpXyp6GIf6Vkt5BFeFd2
 hnbsGOylZ5IOlnPPgM6Mou5ijOCCzKeVXGrTBrBYFGjuxBJLE61NWYXsVPr2ffmQP2wGB18sqjK
 r1rhhjTvXLSvTSrf6ZHSo9kIkXCunjxYNi3+GH/SiNx6dASj3sGtILiJ7FWl76eeL9JGkSkUD1D
 d9zbSSMyzx/Nke0QROg==
X-Authority-Analysis: v=2.4 cv=S7hMU4sP c=1 sm=1 tr=0 ts=6b172db9 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22
 a=Yz_4nxPbKrU9WxbhdRwA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> I suppose we could add another bit, psp_decrypted, so that kTLS
> does not need to look at the dst on these paths. What do you
> think?

I decided to go ahead with this. In addition to keeping the psp metadata-dst
check out of the ktls path, it also simplifies the "once marked decrypted, make
sure the packet goes via tx on the psp device's netdev" checks.

The bit is skb->psp_md

-Todd

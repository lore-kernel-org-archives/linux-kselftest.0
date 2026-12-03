Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796334275;
	b=U8Yg7Epc2/AyxibvjbhhhxGc5poe/3JhLFEhdkhHeHPcf5ohjEm5/bixiMeYNT/wb2/j
	 EIl+UZJ1Rhb93uJ/NQStFnGCsDC30EYnzq/KN5Sz0TgTPiKgT328hFJjOBLnF2uwnpVX7
	 igQe+r+PWq0AkOvGGXQ9X4+EK8f9W5BKbSmgpQHbFzRXZQkQBj1xR8T9zUC39a0MSMvR3
	 ux93RuPhv2LA5yLWrCbO9YyvGFs/r6CfP6PLXbld0+WaSaTQi3KbBg7iyMmeSGi0r75kg
	 1Y0eD2sdaDD4snyg1CzWANIJzw/sEUNsIBo9JZoFnkn4BQDfEfNlYoeuVSR2l7v1AKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
	b=uiNZQ4rJ+XIBgSiK6yrW6ooEkFutzyPRfyBM+sgdOZIj8OGt8i6CCs6lQMw2CqCO+vGC
	 pd5d8q9WJ7+kOpQotDG+BxUuxajiyMY1ySKdyROhahbQcv5I4LIHxztT+7LetN/HgjKuJ
	 1LGi9IGSPht0aowaIfxrdoNKod4sjwqSLiVD3gIpmIJvjYCJ9imDq9/F5fVI7+g/d5tZj
	 HgsAdDXLZkZgTeDL6Po1UbW7/fyYezkQQhXtZXKHJxEZd1PdshSFfnp1XgYbmcw5TyYBL
	 i18ZMxkNwqA7X6Q8s0PTjEpEEMvkUnRezISFQiwvqX4D3c7rcFxQK8qXI5PBQd4Lcew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i9lB9qIq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94FAD606A32D
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 21:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94FAD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i9lB9qIq
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B3LBF55084606
	for <linux-kselftest@vger.kernel.org>; Thu, 3 Dec 2026 13:44:33 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=ziWskGks2Ty
	HbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=; b=i9lB9qIqNS0DE3MQwT4P8FjhnMf
	ampBynH9tM/lbvt8Z5pvCmihCAHZZGvW8BiYROHd5MjyUFJxUpM8mkSTRVUt+3T1
	KTe7eaz4e73pMS4fJiKf6rwy2e6KcXk7MfRyqcAVQug0GvEfRv2QXhZdy4mV9Hzn
	ALQWJGOYCmBcGEZpyMOs0VvUGgT7y2w9UbwtgK8+63fkeu5x3En/uLmdQoSOHlb+
	e1qI0hLmW9vFLXy3AGh8IDQynhyBgwlKZVMMR5l8OcPNHmu94GFa6wkqi8+BLs7G
	0Ct/3pL6AxzLK6/zHM2cF7mFZEJpWLHy5E8ENudJjbHOrv2ZX+XUQN9NPfQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jbg4a09q1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 13:44:33 -0800 (PST)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso232868a91.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 13:44:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796334273; cv=none;
        d=google.com; s=arc-20260327;
        b=qowbXOj/pqJw9aEgYrJPTddFM9xG3hY0Em6zsw+ErcqAvRhOeyPNMNypLVYnveDr1V
         9SjEQecUbj2ntIWKjPmBErbRPvYuOj7YV7x3c4UokEDMW+sE5M84lUw3PxhOQ4+iOyjt
         nBkI04++Vs2V5TDJOGPi4XxVhCQ7bCROc0kZvmq5XBfdCU5ZPK1h94MNB2yNr0xzIt/H
         I13Kw/f6AS2eZT0/Tbwoe6QWkCauhfzFQf0Z2Igz3RFTb+N7JDmcCTdVECRMtQumptXk
         WNSKLDsY3DnPlR72wyQReg+zykvUw/DBIVxyIB8n6BYCOU2Dyfj0Dxb6kZG7xfkJm2gq
         TlcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
        fh=JT/Qj4iOwNlasuvLxL/7B6xRmSx2t845Dd6o8S2Ymd0=;
        b=FiqcsEjewnXh1MNS43MyDndXXBSXdr6bBUSzS01VBe0RpAl20BdYKkVvpLhUH6x1C1
         Oaa+IP4rYoFEnjzs1oMrLktTgdFDMxYHmTo289PiFUtdyCD3o7QSftLAUIrkKOc1aM/p
         Jdt+CipyW5EhoyR7+Cz8R0bAaplKrjIdoLQbKWqfg6bxDQZQjiLjXppRqkEQHb0rH4rX
         2b+DTPRyrnaS/hdARH8Z2xmlxwN7pBMxVBSONiUjv9yjzKW2wnhU1hT7mdelD7kGV7n5
         1I6anVBxg4Iy0ODs4te+QS/x/iFPc9sJTbwG4HDYfb+SmVt0Zt+F54kxe8agf0fZbI+J
         +VVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334273; x=1796939073;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
        b=1riJ4tV9LuJNhcaET4+581N6lsSKPNJFyAg+/uIU/z5/W/XGlSRKssUukdOBz2HgAa
         G/GGpjvwGYCRCnRMNske0kG84kO97/XRnwN2zsAcXlQRzv/aQ4DUGEfLMfA9uDM+cQVQ
         xNV75qwIo1G4zBLivndC1NogrCEEaL0IxtkYatAtrhLOeg6ESXeGgfFeQltCmIVlG9Z3
         o5Uz7GaONY9Gx0o2hdc90kny5obJairVH3dFeF0PYwDvkd7aQjxjQ0nvAjcrphgznCAo
         jY/IDT/enNUN8xqmgvKEZKlmR+wfibPmsetSfOyBVLbdcdynhUf+KO5bQtv5tcsx7pGq
         65WQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ+wLUzgROYkDJsa27Ig26coCjLpAkhkWDsqxrKhjdhDkmNmAvFxboVd+He5n7fUko2lPEwiFTF7YHH0D90ng=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OukQK3BJH1UGF2o7QLtRMu9NsGM69DarQVEnqrIasZLqv50ns
	PzqrUKPZKsxKMg3IBDj9NMLa217f7BvZuwAwEGFW0IEVj/QoTFs0hyJAIKx/c6IxdwmVi2BL38U
	Dg0Q//UpmfkRLKG+iynkrC7ohZPYHleJJF89kvMNvtkr30iSAitYR6UUUiLfcLGVxtesArvAqVd
	3u+Wo2azsRBTX35F+bBCIl/nnb42usVU1DyOztNT/Um0w=
X-Gm-Gg: AZFdTZfH2j7Lu8VsIbpoPmEjVwB0jueWREPE0O26yrLYi4uKLzdspVPOQ1QCFHPlhlZ
	FR0p3K2Ajg4Gore2FBgxcIG+YDaNW0mp3izSs7zLab/3M3faiYVLRtBTeQcPXypzCXZ0pGtiH67
	RqJ2iVsoQPAMXTxAh48+5dhfOyU38EUbXxs2UnFY2Hucxzo4n9SIZKovT2rfjr2H9gPybWov0Er
	h9iLfxujr4U0yp44INEwDuiIVxDtqSO
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b41c938935mr42426160a91.37.1796334272448;
        Thu, 03 Dec 2026 13:44:32 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id
 98e67ed59e1d1-3b41c938935mr42426127a91.37.1796334271948; Thu, 03 Dec 2026
 13:44:31 -0800 (PST)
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
 <875wxjipfb.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <875wxjipfb.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Thu, 3 Dec 2026 13:44:21 -0800
X-Gm-Features: Aa3M54q_7NYNZjhoK3Q3i5z86TUPqpjUSp6HJZPLIxvRxfXl-GrrdddLQt_JfUU
Message-ID: <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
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
X-Proofpoint-ORIG-GUID: ltKvLulDUeY3kCL2bOGpgsCeRabz4li5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfXx9/Hl4p3x5VY
 MgVnuJHK4kCVJn18WAqx3DJi1apgVMGk7SbJBevCv5Z4pV2W1K5OQxIUmuBJo8T2ER5QyRsNNqG
 A/utBxxbs1j0RfsDLZehBm8/ltYVcNU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfXxvr+qwMf4U3S
 6IyHD3DkTDxATBZlwJGIiAijqk7odVufeKxF18bvmVUxvLEw0tKAyYWTJE8ettbtI3Ypc8tLKcq
 s1qWOxhg2GtXg5OHIs2427GcQFMMRFNLRPyw/aF/zowI3jLefruggT56c7+Trzd/0yrYox7lmQj
 fqmUqR2A1DFB3X1ic+VUJviXDIgFfY+2m112cvJHwkM3/44VSFlXDnf80VDjsPBx+do7nY5y7Nd
 eRjtVbix24yx6OiZeu/vOJYPGIqdQiIxeASTqkL+ClRN+eWdCbNy5UUOlP//6y+G0c7rD28XB7M
 oaXGGOOQtKK8ghnXTak85mWArUTnt+zOvEuYZE1TDY4ssPBqtBav7b/S3Nm6cY2jDsZQar/0ZYk
 87gJNh1rbyKcoafozktuaN6UCH2yJuIQv/y8/c7CCO+mmYiPJnXnFe4oTUjMyf9BaIayVz2foaE
 9/FOsFqDchSjQh6fo4A==
X-Authority-Analysis: v=2.4 cv=Q+hHcI2a c=1 sm=1 tr=0 ts=6b11e2c1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=90P11HVAEgPWT-inH5gA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: ltKvLulDUeY3kCL2bOGpgsCeRabz4li5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01

> Performance thoughts. These two functions (__dev_queue_xmit and
> sk_validate_xmit_skb) are in the hotpath. The static key is globally for
> all netdevs. My worry is that packets that doesn't care about PSP has to
> touch more cachelines during ptr chasing. Cheaper, less instrusive
> (flag?) per-skb check possible? (Or proof that it doesn't matter! ;-))

Good idea. There is already a per-skb flag for this. Whenever a
METADATA_PSP dst is attached, skb->decrypted is also set. In v4
I will have the lookup test skb->decrypted before looking at the dst.
And skb->decrypted is in the same cacheline as mac_header, which
__dev_queue_xmit() always writes, so that check is cheap.

In sk_validate_xmit_skb(), only packets of a socket with its own device
offload (kTLS, PSP), or packets marked decrypted, look at their dst.

I measured this on x86_64 (AMD EPYC 9D64) with CX7. One thread
sending 64 byte non-PSP UDP packets, using perf stat on the
sending CPU. To turn the static key on, I created a psp encap action
which no filter uses, so it never runs. For the key off, I created a gact
action instead. Alternating between the two, avg instructions per
packet,

  without the series                  6768
  with v4  series, static key off     6765
  with v4  series, static key on      6771

I suppose we could add another bit, psp_decrypted, so that kTLS
does not need to look at the dst on these paths. What do you
think?

-Todd

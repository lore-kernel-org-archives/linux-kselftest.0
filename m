Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238987;
	b=CPvoK2pw/TLevwV8Gz9I3zVnII2wx8XKcrXpbGpDD0wfMOO9MEIhcrYB50wd5/u+FOwC
	 6Kc1t0BHXaG7TJs8V2pGzFWR7QYm75C2PZH9KyYjpIiGjGFPkugX/wRO3QIImVbncoCay
	 HlR740y2ZiLuxbcIoTTQCLN0RPOOReVblvin5oKrlUBaG2HIfetSQH3vvnpfHQ7jh0yX6
	 AMynCsIeQ8cLG9hSVan56ujH7AnKukC9o/ToAUSDD3SjJaWs1nkGMOKSj+ubVxhCOsNh3
	 EU7cce270tni5ncME3tAIrMD0I+F9MfjlM2sz9NSYzwhxRRqgv/lyn45XWIe8VrFS8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
	b=tdUQFT+HHm0QCh2ALD4sV9zCsjcIyq4Uul7YdnpZQdXllLNoinuvSDnwq+JaaSUKkJpx
	 Czg8KzarHSe5ii8L9MDEwQANRMkXOHnmsXrGaEe0AlCMZqoSUDXSE/kgvMChPUf3DxZh8
	 LhFCBMD4xLBiX9HV7oX052HKISfF360bQmXvT7YlF+6CnJUw1MJeDMqtnXHUGx4G1xczm
	 hLWLzFthqWSECQcFdfKhwm4XDYZOPfhi2rYRVmpyiVe5rjrtygfmzD5eLMXui/YIk8cHA
	 gG6m/6uFubP2w3+7WfqhpA9oJrCWvnxZqNL9Ow/Nre2peHGp1T7jQqGRgO7G8kEB0PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FvtYGbaX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85ED1606A322
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 19:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85ED1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FvtYGbaX
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Ithn23978073
	for <linux-kselftest@vger.kernel.org>; Wed, 2 Dec 2026 11:16:25 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=iFM3oeIY4P1
	tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=; b=FvtYGbaXM7JPfTMCPI988OmpPh/
	6U5BbR01w52gNwzrR4jtpfJchvpLxt2ILasOOp6D4inBl6HD71RQf+sgMVDr/Xtr
	PXwCTG0IwfyokPO77HkD1POQNJ49kruRQm+496/sB6RJNf3tYbINwL1vNKNR4I50
	oMkxPGA33lgnwYHBRByBPT8zZ+AutSkOpmBSncfUY7pbZnwNN53de4omjdaxd7xO
	SLnmEl+YWc7kTzETtSbwazNjgIVGTBF14ASITSlsPrGdBdTlQYGqTTf1DfO3mCNA
	M5xZBZgHdc2cpVlaCK1g1FZpn+/4yeFsj8clTFijO1/2stU5hRKRT5lNHlQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j9vvmkpne-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 11:16:25 -0800 (PST)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a06750c74fso10126046b3a.0
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 11:16:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238985; cv=none;
        d=google.com; s=arc-20260327;
        b=Zryt3KUsp71b4XeximkCieVlMeIdIYJFnIOfFMEgL927dOmp7VCLNHl6pQjP8JFtu2
         +oraSVVZZNjq0ldoDSIWMVqDxULy3CTFxeUSB/bemsd4wkP+uw5FsAO0NtSX+AGwP/FL
         kiPoQ8J78mwCkB3c/pPLq8WjnEdqbRzrlTtYtsG/Hpiz8QZBDuSMacmzX/6YLbz0prwR
         /OcxULtdbmLrfC+gF1SOJibg5PYIkqCu6uQ8ckx8g9oWREdcRctF/JCxwLc3xaHnYQ4N
         vYzrAAHDiagFcmQB5+n3HGfEGNxeOfzWBtbNy6SrSyHIAskWUoQrni8AYsyrCJwVKEps
         lafA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
        fh=79zWOrYIbyrfocspkXN9/jROB1hpb2ODuJM4OPQwkVQ=;
        b=AqlPQY4TwD4Sg0HdaZADWpm5zjXL24kcVRRIDsFBBM0z/QRm8sEjR2IyKBYHOxvsBd
         VrJtlFBb5PRCOERhLMo0FaH9Kv0cerAVfeaTZlH3mSd4D78BrFp2m7h3reeavg1tCn+Y
         el+1jYVMARJGvGnHfwKNyiv6bWFqG8+QNG0ocoIn17o7GbBe0EQYionqRJ3uXHu+hqJk
         SPJf4aYv5xpetto221Tt+bg5+BpFmySvkjJVswC4/SvbWorFl/3iVhn/6DFNLfAiCTJX
         zxYuvBN6G65xHQUSUk8ZRzFS2Dw+OP2nDTyJ0wa+K0FHOsxLSeIe2NPxIRJ2xTNMtr5u
         B3mQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238985; x=1796843785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
        b=heHt2/gfbuZm5+ppvQp+82E5rrHuVBnvWUDFurl7zF14AzB6LvbNcb0hBSxZz8p9v2
         r/Y1vPuuH/v7ZeyfUsJDyfnoGHjvA7jQ0Lcpu9JNypUAluRHtd7Pg5ped7L0lu8IFvCU
         46DFzmL9yMpDqyE1TfdLBnD61haCyiwbyA/qYFVBnaSrEKHVzImOTAsq0hXagb9pn0SM
         IlQMRZvvUPDaI0F06gIx9/IYdb8gwOZCYH2uax7NXLDNpXiQU/ToG3J15QHPVx8U6cyP
         1PTYYXP2TnBnawNGWDIkWGMoy9toxiKGvloYZUa7VUpTjxwaNnCTF2nknmPtcA2K4uNN
         8ONw==
X-Forwarded-Encrypted: i=1; AL+hErE6D3foFP/dfy94F0ie8trNAoWURXsYKZusxCdBvPW5IkltkCjyCFqmQ6yApUAEoIhF8KH/wEYmeB5abihhiSQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KQfoBSbFtXT3DyaS0mk77wU+YjNRq0NEgK6/f13lyVtaPutr3
	WP2fXtNxKbq+1QTrIAAA3AimdtPdcxEWhs6Wp68nI6R7laeINQhip6QYWonlEV9x+WmR7Wa6fG8
	o80qZ0p5qx+B8Qi2aPEpz3MWqRy6b1HwIZZliihlPSQdfRrvCmbobfJAHH43jLB/SGf9xhWdoB1
	d2JklOrlEaq0oIQntAB/ZoEWXCRaO402qRGrOvUNMz/iE=
X-Gm-Gg: AZFdTZfxC7hiHShPXRYjFVAFwY1zKI3ITlgF3UrwECXaI6QcMqk4Jq96qzjGzV8uR0o
	/xx87iMFyg97Fr6/Yuyy+seNO5BhjGVfBzFItEMLsDjr4XGa9f+/T/8t7Of0HaM9FLO5IEFbV/G
	/9yXOmHON/QEG2idhmHxjELtV/ikaMM0hKIVIPDfKoMi8vX+GPNcQZzt07ObHUai3nGwxCdA/BR
	mexiEvRNeJAjvdc6g6+4dWugN1zaMeD
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id adf61e73a8af0-4014d964b2amr39415940637.60.1796238985101;
        Wed, 02 Dec 2026 11:16:25 -0800 (PST)
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id
 adf61e73a8af0-4014d964b2amr39415881637.60.1796238984466; Wed, 02 Dec 2026
 11:16:24 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-5-toddfreed@meta.com>
 <87cxrriqcl.fsf@all.your.base.are.belong.to.us> <CADh2yMw_kqHtu_WFWFjT8LZr8_cNa2vC_qHGtbNMyYQfnAfS9A@mail.gmail.com>
 <87qzg0olzj.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87qzg0olzj.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 11:16:12 -0800
X-Gm-Features: Aa3M54r5u5UHk9a2X0-zwb039Bq18dboqISzthpaiIHkijEuM1DiLMAUoNkLwIg
Message-ID: <CADh2yMzHgbR5SoOKs+xJ2kgw_9MB5aFhJnhWrF+idaEK+LY0Wg@mail.gmail.com>
Subject: Re: [PATCH net-next v3 04/12] psp: add support for socket-less psp associations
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
X-Proofpoint-GUID: hAWbNwfkBhpGVuyjdif6alX6c5T1Dtao
X-Authority-Analysis: v=2.4 cv=B7csQ+tM c=1 sm=1 tr=0 ts=6b106e89 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=k5Gl4aezDf-GuBWZa-sA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX4zwjxzjxw5Ch
 segjnVqVYbRypVmwOp3mfH2WzraWMoxdBVPGlDPksV22BhED3fW4/FrkUiDHKccoGcKtCCBVwSN
 hspACJwX+ULeJ5y9TJH+QfH2tSAyyXI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX03tIo8mjfk7r
 igiYUBnmlMh8dXSg2VbkbHx0LhczvMwBkCIyLigq6EWP0Id/Ynn8t/90VYgfx99XFBmbzOROgfh
 yN9kCk/jhDohgoNVb/TUwBMGLo7aDmG2HZR9z2fZBVnI4Y34rLys6ss7GrLgp91W21j4dOvguHc
 lQrH1PeRnaRSKlZJ0PiiKBdaZ07oFup7jziGZq/AQIvvlYCwMH0mt4KvGyvb34x3CFB7CJiAh0v
 z+UVfewswLBV9fgYHE4584jr6D+BCln/5ZXyIJerSxRWJnWbONMdNnQYTO5JLz35/3WgtnRZdpE
 j0iIM9XvwUEBPNhvJ6VsDio+Hn0jT4go3BXL0AgbHcFAoEFlbpIeVJKabMKnepr7gXNfle2bWzc
 9GdTwsgmcYjBbjmtqPmjgcTm7YX/m80sWYCazbRMJv2N2zbu2lMqduONeVb8INbRJm0ZFvF2fYb
 8smyMJ44EaZPcreLc5w==
X-Proofpoint-ORIG-GUID: hAWbNwfkBhpGVuyjdif6alX6c5T1Dtao
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01

> I was thinking of the generation as part of the rule's lifetime. Could
> flower remember the generation returned by rx-spi-alloc and still
> program just the SPI match on the PSP device?
>
> The rule would stay valid through the first rotation. On the second
> rotation, could the PSP core and the driver make sure the old rule is
> inactive in hardware before the device can hand out that SPI again? That
> would keep the generation check out of the packet path and avoid the
> window where userspace is reacting to a rotation but the stale rule can
> already match a new owner's packets.
>
> Is there a hardware or ordering constraint that makes that difficult?

We had some previous discussion on this topic in v1,

https://lore.kernel.org/netdev/CADh2yMx8MPjcH7Bpj72rNNd_tT=6uSC5Ow9JyGjTMjFgs499Pw@mail.gmail.com

Originally I had rx-spi-alloc allocate an rx assoc object, similar to
tx assoc. In that model, the rx assoc would contain psp spi, version,
device, and generation. A psp decap rule would make reference to
an rx assoc object, from which it would source those fields, instead
of flower matches. And that would allow the kernel to take action
on key rotation events and deactivate or delete rules which had
become stale.

I do think that's doable. Daniel suggested to keep that complexity
out of the kernel and make it the job of userspace to delete rules
before two rotations take place. That has some merit, too. At the
end of the day userspace is controlling the key rotation cadence.

Either approach is going to work for me.

-Todd

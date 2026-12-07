Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680938;
	b=gp+wWMBwgR4alkq/mYCKPOUJcZDOynaOqMzqhzKVTjaKXCni/+/s/nhlGB06H7SUw0j+
	 8YzN+YAsPQh5Jzoku5jQ4ElVvr1VWwfk9cr/KU17Vh5FxYQSMyAbOyCRPE2A3Ux/q5SYG
	 avoR1RJkXW+I7B/d7IPo7Q2943sEJI7j9cQ3n0XpEM5htzwv8t5Jw4VwLpeGWDa/+QV1n
	 IUpVpj7xzJYjZtZWM4wKPLpV0V4bHyNr2PSC+5ERNC4K14WHpEeW/0PtG8DvxqrZ4NlWM
	 CB4f0/8H+AclZg+1uUzwDbHkU5SQ3Yg6V4H6Bj3DqalqoQfNERjsUkBZjExstarlu/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
	b=LhcTCV1erV648NCvd+PbgkDPT98F/1Rp5yTKUUHR2ObH0+CXuq2zc5/yqQ4qi6bCls/9
	 bkX60LfqEjta2VIXWHDy0ZBfAjEF8QtXS6KdKfnb4ymHwUe28eaGYYRbvSAuaDpoY0+WX
	 ue8+/H7JEaDxZmyZGHs3y32ms9OUz5Cfz11kzKr1U8sMYW3ckzAtdNSBWHS5I9LEGD7D+
	 dX8tPIUX3u1FLr62wgwvLG6erufXEoy9GiZ8Kunup7AnNSzkx/E86VEK7wbwG4WzXqPgj
	 vE1No0U97ikeUSI10YU2jBJt/30M3rk2rPBp6NTa7L+he5pFpJ9lyh8Y/E/+ng4syyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EMd+lKvR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39744606A335
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 22:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39744606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EMd+lKvR
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVnf2892642
	for <linux-kselftest@vger.kernel.org>; Mon, 7 Dec 2026 14:02:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=ZT4EQiIdGiM
	Wn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=; b=EMd+lKvRZVm17UFfQvxRg1/W9kn
	/joItHbLq7r1YN9SoIRN0GMjs5arbetIHPf1TC1TYkG/IcjY/VJJp5ggLzArSLpq
	sYOIXQ1wlipB9zU3udd6sOieFVQDl1nMcNOaleaLM9/4ylmd6SBg2ogum85M2maC
	Wz/CmhuTkyvuQwWE/527UyJCWlPmlUMfEzsghOt87eAnMj+2BWjoe3FcayAKxyzn
	ilVkW6yQi+aHhMlzBrQfiAwF/1Q3eynt49VxzcWKNY+SkW47tbfkOWiqxLDE+Z5d
	UNfDmiAVrW7hR7lYDdZmmZCw9jFCWf7ij/As00oUUgLU3GsHEK3ByDD3+uA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd54hhg54-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 14:02:17 -0800 (PST)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so3260503a91.3
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 14:02:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796680936; cv=none;
        d=google.com; s=arc-20260327;
        b=pCVZWxAAln115nsz2xah1LhOOalodq8NxPx62V5RneR2cjFjUqS5PgdmdJa7pa+Mt6
         CWgzKy3P7rbARLqQ1j9c+xnQiVBub5Qb+3pMBSg1/GhyGrad3wUg/+Nftrt/wyRXKFOn
         4j6RbIK2vpUKqn6jAZGUXSkgMJ3f/6XIIxdS1r2yWIRwEXwAIkq/DTJxj0xRiQsfn6Ym
         lMJebRGr8iUvouMY0o5H7x7mTofLx5hUf8D8CoVxOsH9OeplJJUs08QuMceF3VCnMMnq
         Nc84oyMnR6zP4YW5MclSxrzkU5oBkYmpCclRbWpEggOfOlsckMfzRjKwGB1hHfKDm8bm
         1OJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
        fh=nd/5OZuZRS/AgrTyFQjBkWNHyk9FcFlUBG+EWp4KLT8=;
        b=rf3Rwv5YvdjH1iJO+Uz3YfDU3855kxxDabhZwwOUEH7CTFgx6VehwJom8UoUE0Aq7A
         bIATPFxbshlckDJ2FPpq1S8R4ZqbNue4c5VZDhi2nFSK+bUWM49A7D0qrraHxHGUIB9t
         jDxVajQgm9PDP5NOdSzDQ6jhuJGs0izMjJjwDgDXPjxCiVk5NtatSLv1h4ZYTICIPFMU
         s2X/ppavsp8lWqrwXGR481IH5Rsf8D0vU5JlfhUBPnyfof9D6WHc/D3xQUOR4oXvTcnn
         RyZmkufSKp9mhGCbDFeR8yVuJrSeAv7C9v5PbZ1gWD/wO1EHoJ2qIubVdiQCS+84cHKU
         2Lgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680936; x=1797285736;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
        b=R9b4XOEPhUOj+MexPdoS0uhTqCDMziV5b+d96x0WZ1pTBiUMb6PgBBtT12a62U7BpZ
         7t4kEUm9//Jol0EwxuhnFH87fKUSD4hKGUSY3ssrtdhdaL5YTtbkcfWjaMbB6uiKg7Qr
         0xoPiLFLGzIiyVd7xEOIS8LxgBNQqIIO9AuMZ+MnAoG+Hyd3lzGlxwPKZaJc7C9BQHkq
         /RzHiUb3ZhnGSbIJVecYepsVTEAjseC0cB52v2dz43EbsvFdSEQiVRK8xw07rxrrN7kf
         BHMmrwODSbgPTgZg3azNPfrll8k+LTWy9qPkLh5mKPYly2fT/wpwOPmrl4qGSBF5JVrL
         V4oA==
X-Forwarded-Encrypted: i=1; AL+hErHjVGWVsDaHvrMuFKQX8MgNFmWBLIx3/pnSIGOkmHhbrzawkcn3aOQap8LHlYwt5qchptIJstg+p3MZx+F/yDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4HN6GLehHqyuxEhRZ//C2yUtkg9f/WmF/ZhQka2P06YxybNZi
	Th+BzQJDqc0ToQH8TRTgjARsAvu67Ajl2QMNugkcRmdN5aDwJ1TT07H1RNL2r/kG+XSgelpAOoT
	iGHds8bHb6oUjdFb/H/l+G47Rt2VzshK2yfBGN3cPbrv3Y/3yClLcU/aXP+WkYUBqKQTWxnG8BY
	ZXJn1URMDgzEv5qAq2170k6IigMIwtr8SLj7ahFVeV468=
X-Gm-Gg: AZFdTZeQIQ9BqXvcYMiRgUz+/RWWtnKYNpVdZWX7nBKvnTjOYL8C93b3gcmha08R7N8
	3Qp5o/pNi7QGjQnQqW/2KPmCMCEjIRBdSSIfq6Kg8YtTUYv8OMeJ8T0ze6if+32TixMSX+tQl1+
	tpOzosYzzZMg47ktqO6JoZjMiq8u8saj3eThcMqW87oDoJ5X6f3l0MeAMc6rk5sGEC13xdJ4/vD
	jXvSMPuQEyx1UgYWTiQhg8ZzagNHw0AQHYwxV6fUFdDecgUdsg=
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b5e064b515mr9733541a91.59.1796680935944;
        Mon, 07 Dec 2026 14:02:15 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id
 98e67ed59e1d1-3b5e064b515mr9733503a91.59.1796680935375; Mon, 07 Dec 2026
 14:02:15 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-13-toddfreed@meta.com> <179591023298.3135.1979599296882627953@kernel.org>
In-Reply-To: <179591023298.3135.1979599296882627953@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:02:04 -0800
X-Gm-Features: Aa3M54pL0_x4mokwdpjgRX-mpXKU9sNEVf5PEFml3x6kkPaoBFRQN4zp9z2x6xs
Message-ID: <CADh2yMzPvRT6BTAs1PbRwMExXujPZU1jLVf=C9UGeuL55JEBkA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 12/12] Documentation: networking: psp:
 document socket-less associations
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
        bjorn@kernel.org, borisp@nvidia.com, cratiu@nvidia.com,
        daniel.zahka@gmail.com, donald.hunter@gmail.com, dtatulea@nvidia.com,
        edumazet@kernel.org, kuba@kernel.org, jhs@mojatatu.com,
        jiri@resnulli.us, leon@kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        pctammela@mojatatu.com, saeedm@nvidia.com, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com,
        kuniyu@google.com, bpf@vger.kernel.org, ast@fiberby.net,
        qingfang.deng@linux.dev, toke@redhat.com, shuah@kernel.org,
        corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
        matttbe@kernel.org, dsahern@kernel.org, j.koeppeler@tu-berlin.de,
        hangbin.liu@linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX78pGdDvQFSZy
 xUztHJiV0FIJxOJ/NkTz2kBgmlis+gqXUoJHY+QB3RuObEJh+YFm2+0PS/1RYER6jVJXKj+e0n6
 ncTckIkG2HmhBaDjX2tcU40yOPdevxw=
X-Authority-Analysis: v=2.4 cv=b/YncdGx c=1 sm=1 tr=0 ts=6b172ce9 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=cNNLaiVbheLQIbeXvW4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX8vpIDdS37rAQ
 MTeJ3YrswDwk6wcV1J1oimais5pYCmMBfIWsFFL9W6xyjrqrYnvexHRNTPSA8JdSs6FIVSCt93p
 za8RFFTEKCcyyZiVjwm66oukiYDtuN5g7yuoAyu9nkJ8HWNaGWX0ITnhYK2T3CZuGOXxbSOeOt3
 TWVhMnimtc/NVE/sUx5HaBr3xEZsn4lDhKCQzUyWPugFyZ5tAqD5PUKOCsq+5j6wHvvdGzcwGsC
 nsxAlNKkPMUdbx5WwIRNU5A9Daic5jB8e43EKZCy3IvIsbvKfHDI9Qaswh+TDsmvSRtSApuO0aI
 tUyB/VZc6L9k3OxRkvhGtv0fITFiBEotb7fNNTCAR3assTqdLLL8znGwxF0DpDZJ5Qb0qQ0R0Um
 hcs7gGU87BNbCiKMxnUDpb3om4igTdKWeic2XhQons2hpwjl5UD0Mhx7x2McepdlizOpfPqn/v6
 uqWuSPesQWn8A4Xk7nQ==
X-Proofpoint-ORIG-GUID: ks1zAyrsCl0XlpHLp90I-kOzjziPF5sm
X-Proofpoint-GUID: ks1zAyrsCl0XlpHLp90I-kOzjziPF5sm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> [Severity: Medium]
>
> This text says a stale decap rule can match another owner's traffic, and it
> leaves the cleanup to userspace. Is that isolation model safe when the SPI
> space is shared with rx-assoc, which does not need privilege?
> ...
> So the following can happen before the rule owner has handled
> key-rotate-ntf:
>
>   admin:            rx-spi-alloc -> SPI X, installs psp decap rule for X
>   any CAP_NET_ADMIN holder over the device:
>                     key-rotate, key-rotate
>   other process (possibly other netns, no privilege):
>                     rx-assoc -> SPI X
>   its peer:         sends PSP traffic to SPI X
>   stale rule:       strips SKB_EXT_PSP and skb->decrypted
>
> Once the victim socket has a Tx key, would __psp_sk_rx_policy_check() drop
> those stripped packets with SKB_DROP_REASON_PSP_INPUT and blackhole the
> connection?
>
> If the stale rule also redirects or forwards, could the victim's decrypted
> plaintext end up somewhere else?

Yes, if userspace leaves the decap rule in place across two rotations.
Note that key-rotate is an admin command, so this scenario is triggered
by actions of the privileged user, not the unprivileged rx-assoc that follows.

> Could the kernel tie a decap match to a key generation, or keep
> socket-less SPIs from colliding with rx-assoc SPIs? Either would avoid
> depending on userspace reacting to key-rotate-ntf in time.

v1 had rx-spi-alloc create Rx association objects, so that the kernel
could act on key rotations. Previous discussions of this approach,

With Daniel,
https://lore.kernel.org/netdev/CADh2yMx8MPjcH7Bpj72rNNd_tT=6uSC5Ow9JyGjTMjFgs499Pw@mail.gmail.com

With Bjorn,
https://lore.kernel.org/netdev/87qzg0olzj.fsf@all.your.base.are.belong.to.us

v4's psp.rst spells out the key rotation and SPI allocation more clearly,
including the expectations of userspace for timely removal of decap rules.

-Todd

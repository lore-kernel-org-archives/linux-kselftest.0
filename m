Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796256207;
	b=XB1pI8jSUYG2r7FCoUTlQBsCQq27s/Qcp9VHoBqm2ZRNZNOX+7hkJQ65j9Gk+SpkU+RR
	 V6e3dncWWwFPsrWUU5hY0cnLmNAMiza2R5tZVo7pUdkaeOiUOtmN3dsoOTVUTkPw9k/RF
	 KxiXe61FimlYT7CegDI6+cSXahmQTgR2gKHoW+iJulHfIr0pqtlzEau8vMvm5mgamUZMq
	 kDpL8kqhvqp/eezO/mFMeHYrTzcS23/XuLL0/XP+mWD9j58jL/5nbGq5kaAtfP9+TVT44
	 DQcx+tKbqD/aK+rvGRTarjZbscO2PDYOpIqsSv2n8JFtPpf4Em+ihXQXvXRlboaksTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
	b=TRoF7/hnt+5SQ8gTxwhuTZGUOaw3F27RKKiyA6vyvXUp7qjc7hbMbWhBdTxxQ03Pt3tR
	 Tl0yVyWcjt3GI8+TH2TdVqsl6WOWwXg+vEdtOCAuA/UyRHeogmL9STS+fC8+szfHsm1hk
	 vD0YAf8qsv8BC9FbWgLqcNFVdwNVjlar3ODxxk5qasnLHy3S46E/I2ZgZS+Fo7wuQHZh6
	 zItAR4hGrL53VHuseR0QTj7Td2OVDIRXp9aNC6IfXCD6Vbw2YGF3OlnUBJ6pgwJSw20f1
	 TYiA/C+TB1U/VFjyKnfwaWwOIKbNnjQL7FPjoYb8nwWYh5BRFTHohRLKWdD+bP0YUug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="Z2/tyy4X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E828606A690
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 00:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E828606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Z2/tyy4X
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2NpicW427450
	for <linux-kselftest@vger.kernel.org>; Wed, 2 Dec 2026 16:03:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=68+SmsYhUJR
	SSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=; b=Z2/tyy4Xx7AN+LMdKtL7YJ1bI2v
	iv0yj1RmsJqSb8Q9+tkk5iiPFWa34KimU3R50Ik5lvi7hE7qQZbSzKVLPt+5Vtgv
	JH2QA0o1fFV44x8NANI9LEb0y/AhIe4J82bB0sAdTA4nUX9UofTUDBrJ/32XkoUW
	y4A6KJay3le6bwoF/DXP1rKqjNj+E/LrzWY6oqTRpZwBCR7U873d9wBkYMNUjUHM
	ImcnLgjJkn0g0PvV61Bh/svz9Rr6fy8L5tJOGu9Rb0sniRNhtX3zc709sQ1wbBAE
	qU0vapSp65TJlHo1RcEvszTC/CoVv1zNh/Axx4WLKfSm7tmnu2OqQy2Ztdg==
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jawbv82j2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 16:03:26 -0800 (PST)
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48e011829easo8145457f8f.3
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 16:03:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796256203; cv=none;
        d=google.com; s=arc-20260327;
        b=BtLcnTzXcFbEkqKVimvU+/YU34cMydlwrq1v+r8J6iKvTpWeMKn1RWeWWqnVxaUkkv
         LRn1qV0MKZK2mfRHl8vn5QRAdjQEO5zCPAg71aQYkkCKatOFlMkGTYFSdA+Y30tNF47/
         aiewoMphCZe92Lr3EYwykPJFoCQsYD5lhEmyPKiQFGCx0/HWRYye4sMOuT1w6LyDhBXg
         p7lFkLw2jCMGNFHAp9MErOqgBLfTAn0nVXy4lRo8J3iLf6z1kaVoOwp/n26eKp9a4vv8
         Rggt6mZ+DlYS5xxQfRkem1zKcaVDoJ9eKe0DX2nSubuh56CChtwdxZ3xyz28BEY2gUpB
         PGjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
        fh=ulvPBUMJynMaXmTAerqaKC4Aah3pHkMhCXxB566d+Jw=;
        b=CPZIexZfV54t6IsqNw/CzSahXuPi+IE6OID0EOMgDDZTADSw7pAHpVjY423QPYEep5
         1qRV/hoP8PeDsCpmdhnA2Z6+hzQzuKOzyiV39XtL1vxSAYxAS7AfWiPgfyfR/nRPLadx
         AM+ZlBm0pXuVAkaDNWJ9PjQcUa65VGJQlg26E/+pv4Z0XiAZUMQI+D9V+o0h4H+SrCwz
         a0a3j9CSy29/qtGGMrvfNvm4t2qnVYMLmwnCJRd/0C5d+thuGYYTecWdti6X62vobWHx
         x71aiLur75BqjjeKeKzUoT9MRs69hVAg2CuTOW6Dl13cDlOL++VfIfc4bte49VDmt1dN
         VyAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256203; x=1796861003;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=68+SmsYhUJRSSKK5JOGSWyWjxpP+w8M8bQDu3l5yieA=;
        b=wX2CvYKVZS2wnH9O4LGP9hDwPwEQqCZLUdl/7L6VuIJ/6gsIcOhMGL9Pez/lc5qzFA
         MuseFYx1NYhVwaHd4ach6r31dekb4O9zlBsNYCMAMNVVBPCGWJSiNt9C7G/OQjReHicy
         3SzrvEXV64rBowF/+RUrkVlnJFyhYYkQgTV3oJucKsISFU6lfp1iCUrvsbkR9kvjDqkv
         r1urtsLsoFIaZEn/nu/Fp6D0mcT13xjNvWfxvif5fbXfPWZkfeW9WqbjlvLOzY44yg9/
         bXVz5S1nyJ3B9bU3w767GGBzSlkC98XPJPLk9TRQgUne6qzgwu7o9rLIMm7mnlitgc2N
         PFIA==
X-Forwarded-Encrypted: i=1; AL+hErG7TCpkeEdR7gP87ZgN37+Tq0PRyBxPtqZogyXLUAn7MDlnXYVUpM6YcMY65yWy1wAzPMjlv33ECyf4akM36DY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DbVqJny9xGxvmeWNA3Sjm6N6Ipnoe9NaZkydnjEHu6g9/abTo
	srm0F/Hj3+zxB/g64Hq9s24qw5Gt6UsuUK30I50j1zckrCmxYTYWnBvnSizrIWdxss0Ly7wDsqt
	aIWXOpLSnam5A6Y1t5Zm6WgjLUz1wTmqd+rLEMFRhoI09fJQiXgevj2IA4nVH9kwkAFQSE7qpR0
	VSfw5t8N2v2xlMYpY9iVPIEmDN3TIYGhYm4F77CLWNOzU=
X-Gm-Gg: AZFdTZfIQedkuQS+xfKqYon6anU0w04AfL5xUzRDigMiB/pkO3/R0I9CAqMjdgNaQ7D
	UVljP7GrlxHnmLeRH0z3/CMgIF6PJ8iPVCL6JPM1mauUMzEOXx5I3b7+uv/ZI5dYAkUVrHWmLpD
	ffVZXeA7fNVhf8EIapillahhd7NYbofL5kHir97UDICzKF8c11qxu8dzn7xqs0t97wuLqcPkIg8
	8A+Qwe6fZYZmR/leWnZrsMvLsdLoa0Q
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id 5b1f17b1804b1-4bb889323a1mr809743565e9.25.1796256203627;
        Wed, 02 Dec 2026 16:03:23 -0800 (PST)
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id
 5b1f17b1804b1-4bb889323a1mr809743375e9.25.1796256203305; Wed, 02 Dec 2026
 16:03:23 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-3-toddfreed@meta.com>
 <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 16:03:10 -0800
X-Gm-Features: Aa3M54oYj7iVFfiuuHNSBlwNLmHRh-NNBUhtXWiafhykcccHIn_N_5X8s-wl1m4
Message-ID: <CADh2yMw2CgaPzcFcM4in5HHD0FPKWBP=gjPjGg4bu5AKrTUZow@mail.gmail.com>
Subject: Re: [PATCH net-next v3 02/12] psp: take the psp nexthdr from the
 packet on encap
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
X-Proofpoint-GUID: qMNXuoZGEtRKl784Zonz9Gln_iag_tNU
X-Proofpoint-ORIG-GUID: qMNXuoZGEtRKl784Zonz9Gln_iag_tNU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA5NCBTYWx0ZWRfX/brRA7FDq01y
 u+AQJ8uHt/gh2t0Orx0OUXjGH3JJiwSlgRpk0L9ySi5w9RxcQYTpR0EgHotuqFRefOAcP2ksMVi
 3DuqfHAmiP1uZY3aXKxzvZX4jcA9OVc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA5NCBTYWx0ZWRfX3wOPjx0VfVC6
 VbQt0mdfKdG+Ne6QzR7ZZkU4B5nohMIJeh5VuaGlYMOZx/Y8RTKQxtjaNUSQ/jvjNf+MRm92o1g
 C+AX2HDsVU+3RxT9g6JUS1Tv05SnH9sdAPRE43MT3vyrQxXrHv+OwirUG/n3Iz1pRDDI9qz8n5a
 U5AwtmlVbd9zbkAZC1hBDBd1p3a2PWS3GLbSKsv/d8GJ2YtBgiv+d1ShpeRBVCcfYjzlLWrFLNl
 ipBYzZfYLe0VTo6evlt/ReP+3kQ0DjJ84SYvniFXt+pkb0Lk9doY7o5tfytBi7zLjJMGl4o4Fcg
 RishShA2puPanqAy2fr6wjP28MPuy0+llz0z+d84bhsdGMshhXQzwJnqG7rTcMRIJIWZBEW9C2t
 q4vW6/FhS4zYZZ3nxHbTBOKDmxG0maheWefZ3DuchGvXlr1XKoTXWhFrA3/t/cjwIwrMRktpQbu
 5BTUe8lkQJTBTPvraIw==
X-Authority-Analysis: v=2.4 cv=Ao97T+9P c=1 sm=1 tr=0 ts=6b10b1ce cx=c_pps
 a=C8Sa+zVB7PeSwznsLr31Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=XEh3hdKRZFx7iLl6bzsA:9 a=QEXdDO2ut3YA:10 a=eYhU8IiCvE_ms1W8Tcak:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01

> Wdyt about adding a helper that does source port selection here?
> Then pass that sport to the psp_write_headers (unused argument btw). The
> block in the header writer is then just uh->source = sport.

Yeah, this is a good call. I will also clean up the unused sport argument to
psp_dev_encapsulate(). Coming in v4.

(still looking into the perf questions)

-Todd

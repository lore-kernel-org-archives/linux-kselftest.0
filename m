Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751159;
	b=atMd5bIU3UwTsJJjBdMP8aJ2inL9hamXoHOTD+4+AUdHm/W0DEClhSzgVpW6gGXqQ1ru
	 iLmFtqZ9zajxjql7OC0MmBeWedkdMyry6VG+qHBpcK/3VHgNt7lPJWS2lz8n3zv9aUPk+
	 KrHBHeTejEsTCN/Kqw4VY65V+e65U8HsOXCC+U6oHlPAzjka6xQ/dTrlqFo5hbwak0zEd
	 sgOR7WBk9+0r5QvxnfSUj/x4ucOxaOE+nwtDjHQOZElZjsjilUC+vvlHZ2Smk1libGHQp
	 PpubLN14kALFtEjC5/WvdcHZwqA/Oxz0PtFlGJCW/Qmt/lfRikXiILXJB4735mjGDUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=oZNXMGptXFVJmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=;
	b=gCSTAUWyrvaabkVy+X4g5NAe2fEyx+SPgtuzXtNzLkMe3mcrHTaXxj/T3pm5seVrdK/8
	 ZuNjxPk+2ZtQC0w8fwXOUCIMbcv7SFGR4bC9Z01kDCth4Um1hKaab9YBv6x2KyLX8AMWU
	 ifGqAEdQEQDP69uXYVdET93Z2u4Z/0o6VdKMPWy/kNHr80E6uaj4jKvIP/wkm6GmQrYx4
	 VC3ajQWDs/bdAPT6Kh3BvB8BPf5LmFLnlIiaHKMz7n4iPYRM5AskrslGgmL7M0pCBh6HX
	 zazbmIaS4gIGnFbisM2L5ZArmVGgTfWpksQEFh3gMkCdK44IfSNNcXpR8K3VqJipZBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CzEu6t6k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1FE606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 17:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B1FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CzEu6t6k
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HKhux3982919
	for <linux-kselftest@vger.kernel.org>; Tue, 8 Dec 2026 09:32:33 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=oZNXMGptXFV
	Jmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=; b=CzEu6t6kaXQacQz6hRE1kqT0mtG
	e+r588ph92eX23FS3DGwwDOtPzZgYMy9Br2dEHQ4Ss32U5Ra8OfwsfcN7JMNfR5W
	LLJ/685VJv0Lfj2i1tba78mfWMMtaFYmvt1Cfs03lasWsKYPFbnGFUC51wBdDIJi
	ZaBHFdIXaxyFPOX6dI9W5hpdnLipI6SANqFnJBdPSEiCocoRbCo505aSW59KCGU1
	GRXtZ/1ybpLveDt+f4Q590rAsuPMGUwKxMaKsM6+Aq8OunH1dKUl4RXO8E1/vHvZ
	ooSKfUor04idnHFqCfxnQV3cH+OkVM7rNJLsIJQlyr3rwTkLu3lFiQZ9pwA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jdt2v350v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 09:32:33 -0800 (PST)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20dc236b7so814125ad.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 09:32:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751153; cv=none;
        d=google.com; s=arc-20260327;
        b=WKCLSNUM4fqAjzTXgdjN0shfETfXR3zxJNi6qDyRXBIp6VmCmRE3ejQl4kxc/HhVgr
         nVX06zt9AppSDZuoFeVlo5M4q3lkjKeJ9SW2d41CmPxSOonnxStZvNw4JjtNIZKfwsEW
         Z6LGYd2N35iJcvG6E3Wne2hWGEQBXCswkanPpYngtxt3qNHc7o6AduKR9CIxPHT8mHKv
         bBmUd8jR4dvJGvJY1+aT5mFEJ5Oaw2oRYaln0hMm204ZAyzdOsMfiXfm0QMoNybctO3G
         htAf4GKEOB1AewXM0ewUlKYjdsY9mxfLhDW05jXO6YQH51cfB5ZspD4279HnbdedHW6B
         T84g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=oZNXMGptXFVJmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=;
        fh=jYknW0NOqP9rsF+hRhSo06qKW9ijZVOpIlaE70cvVWw=;
        b=HrLx4U65CULp0jiSZHZgXDES8RzFJMpP0YzetSdPTVCFoZ148mLvrroo5VvgmOu0o/
         BeNdjB9bgNTcjcGINNqyEKODsBODUwy6B4x47B/PYxYmfR2csKyUYppcgi4+8eqrbiwC
         d6+78QhQH+nBPYkoz/ILkoOmd5eQntbS2HJWBip39zPsFxKWmr11GUEoMZdEqNZfdlwr
         MpKChVedLsrFwyXTRHMZwoTEDAkq0SRBCt5Bh4eOc2opIR7xKugookbito+ReQKwiMXS
         CfZIXBTIpJEMnpgp/ddm/fufaPuKqF92QYKsE0Y14h/hJ8vu3SWfA2orjib2NnYxuVLd
         YYOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751153; x=1797355953;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oZNXMGptXFVJmthdk2EUD5AzRwRM0DPfh18pUdfv3+A=;
        b=YzDnnqh/GfekmEBfCIDomaUehl8ScQCnmtCUyGRXJkpWIMgKAfVMelIGlxl5PC1tIx
         23KVmCmse5wrKA8qdnQFcqKWXnRtXMX0oqSuDFG8p10LLWf03n+iUdhKXWGLLzHEj49k
         d9ufbyFiBfCo8/gkdjXfmZO8M7Kace4+w4Hf4/aKsN/ejQ+xyc6ULSsKx6PNREhkecrq
         2yaMjoEFmhuMF/OROH6uccsQfl0uQdXc1bMf3wRRPFZKOV/7tDPQvBnxmGCWn/nvGhl2
         7roOIUhrm8u73KECCA0IjfWs6FfZ80NWba2OQLRGu+E7svXHEwkfg9hrtWeWWIFIYXMH
         NIEw==
X-Forwarded-Encrypted: i=1; AL+hErGmrZmnUW6HonlXvCxnhvZ/ilntsNd3f1h5rLx/UZnxsJuSiGR0QNTMV+5LdzP+huh89AMg2TOkl1V3WucyNNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyDzBWDLw7WYI1ApgDqKr/XM2w5BLWlczl08jsyW62hD1QCJDD
	+mA+PkVgeqIg2AvL5sBy9TI7hTfIX6aySYn2qmWxri+JTzY2hWnWyDPi+uswHPakLAVqbTu0MN2
	y+8Sl90o0wwqP5EWWduYG2F6STINo60HWscv4Z7HOk4L/DB09orvn+51GTdVz/ecUrq4y+SLJ2E
	9zqZFROUJHK4qNLL+axd2EIaI5SmnzGVwugugGyMhrL/A=
X-Gm-Gg: AZFdTZffjZAFd0Q1CV5nPoV+fzwzswv2qWFQsnqk04OupUOhqkjf59zxHqewwrxVGlZ
	09gt2gQUWyxrHE0pg1ZqeoKVap8FJnEkK56ykEQjiC1dmzdNdUXytdVVq/OvViSTGwAXBty8ZsH
	+LBzL9D1Ne0NBJWlXQlJJ+E35ZBIBT6m+8dUwwX7J5XsGfYPXjWd/eCWkP9739uy30XepTJPWFG
	AbBewqHbh+7ceLVC1VJ8s6fCBx/uFPO
X-Received: by 2002:a17:903:244d:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f3f6d30b4emr48648315ad.45.1796751152794;
        Tue, 08 Dec 2026 09:32:32 -0800 (PST)
X-Received: by 2002:a17:903:244d:b0:2f0:4ebf:84e5 with SMTP id
 d9443c01a7336-2f3f6d30b4emr48647935ad.45.1796751152352; Tue, 08 Dec 2026
 09:32:32 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124010601.3995693-1-toddfreed@meta.com> <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
 <DNFEMH96QA20.K1JGIG413420@gmail.com>
In-Reply-To: <DNFEMH96QA20.K1JGIG413420@gmail.com>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Tue, 8 Dec 2026 09:32:21 -0800
X-Gm-Features: Aa3M54qF7lnbr_Zev0k97ghrkT_cIIB6YMI-3UXDG5nT2ymwW5ricejMsLUJYQM
Message-ID: <CADh2yMwgZwed8FCHKJJyf-w=zpu-JYbXkvUtD+gu=Damh1t0kQ@mail.gmail.com>
Subject: Re: [PATCH net v7 0/9] psp, tls: don't send offloaded contents in cleartext
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: patchwork-bot+netdevbpf@kernel.org, netdev@vger.kernel.org,
        davem@davemloft.net, andrew+netdev@lunn.ch, bjorn@kernel.org,
        borisp@nvidia.com, cratiu@nvidia.com, dsahern@kernel.org,
        dtatulea@nvidia.com, edumazet@kernel.org, idosch@nvidia.com,
        kuba@kernel.org, john.fastabend@gmail.com, leon@kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        raeds@nvidia.com, rrameshbabu@nvidia.com, sd@queasysnail.net,
        saeedm@nvidia.com, shuah@kernel.org, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-Authority-Analysis: v=2.4 cv=LoUHWXdc c=1 sm=1 tr=0 ts=6b183f31 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=4wVEM_QDFT9MArZr36UA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfXwSWwblsMLWNt
 zaAf90rzeQtxnlSxIqOBcBUKNSaL5bj7Sa6U4aW5kiz4RAoz4NnzHt57LepNeycGwza/XaKe071
 RsjtJvGtW9fNRAE51yKuyD0gYIB0cY2VlzxKdelIV3KeoVr0SBS4AvaxOUjqI6Wc4elKo8DWKXp
 GFK++Ao8v6q47cqCS/XsSd+uxswUmWkKtvoLfUH8zfujxfX7TnYLSdjnSRrGgSutqBOwCbBHyQb
 +DNdWDlAXoJfG1EE5bPBAeUhECKtofME1msnDEq1R+c35Zs6Xxfy4meMNrfuVLnaS30L4Q6o9qH
 5J2uJoeeIgeXx2+eZyWk8nhE1DVDefK9zye6jcsXxMdlofYrQpXdwuPZ21vgwpifW8oGASVv0Ja
 1RALLmNZokm9jXSycj/b/g2t8C8gMlnGklNEvQ1A42slmNL6YNYrMAHjKqX+gzgbkq8S2aM9Hkp
 w+QG6gfT5/DUk9d/Wjw==
X-Proofpoint-ORIG-GUID: kidhypKalFNHtGKTaxqzB68O9umA_KwM
X-Proofpoint-GUID: kidhypKalFNHtGKTaxqzB68O9umA_KwM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MSBTYWx0ZWRfX0ye6nW7P0yNx
 K2Gh26VhfZG9GhdQgE/MivHvQ+6CrXJim56axLlrIe7qiktLSM5pYNA0SHGb53PQoi+vWiqFq+A
 o8ofzw6loVjHvRVpyJIX2COxAb547Wg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01

> I fell behind on keeping up with later revisions of this series. How did
> we end up with ip6 extension headers should be dropped at the sender for
> all transport mode traffic?
>
> The commit message says that psp_dev_encapsulate() doesn't correctly
> walk the header chain, but says nothing about whether or not these
> headers would make sense on the wire or with the rest of the protocol
> implementation.

ip6 packets with extension headers don't work with transport mode psp
sockets was already the behavior. In other words, nothing that was
working before stops working. It's just that such packets are dropped at
the sender instead of being transmitted malformed / unencrypted.

Initially, I thought to fix the cleartext leak by making extension headers
actually work. v2 and v3 went that route. But it quickly became clear that
this would require a bunch more work, probably not suited for a net Fix.

We had some discussion about it on v3,
https://lore.kernel.org/netdev/CADh2yMyGdz8XR263w9PbMf+pM1MvNh015CUX69NdYCMfjFnv1Q@mail.gmail.com

The drop isn't intended as uAPI. ip6 extension headers support can
still be added in net-next. The selftest(s) would be changed to check
sent-encrypted instead of not-sent.

-Todd

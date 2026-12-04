Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796427960;
	b=BNq6hDGVju91b/HFRzKdq7juz55q2F6dhHf4dkJ8pwglip5BU9w7jhZO7hkiqVd2M1dZ
	 sgkISMez1rLr+74h6ZWjLLHo2hdJLxE3y0uYl8gJW40HfOZf1dcoHy1DPn1F2EpuWij5Z
	 t1AXFtFsXWxJdHKTcoa0RN9qRZsxRxrfXnfFpxCvFYMhZR1jLoz1dX9wspeW5Bfi3Eshf
	 TVw7P7N6mUsCG+hnOm0FJr5TV9h6ojFRoBYg6W5gO4CdmgChUdOf17MpeRUaA78d19enz
	 ytDPheUFI9c32HjX0pPWahDJF5zfMbNXhTcmPNqM/YEG/RuOFB6HEg3XpgiWGGAf2MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
	b=lzpYgBy/GYMsU+m0nGNrZirdBgxYCGn5s4gu5rT+VYcN0tTBrMNMdVlrCYSA15npGDpr
	 Q1pFeFNsJTFNWuRLBiKFQeYz6exT0AEBc8SZCbjqg8249VCf59GziS8G7bIhgaKfSo82h
	 O1sEbhRVNAt4Z/d59zPxa1aCUqFZW+ejymt9DhqePv+zv4PQfk7iD2d24Ym+RjdOE70Dv
	 YWi4FeaiuYEEugR4nYrWP8nV/xVViYHOmlhJOC5XgTNc4cLZgewDcy5zQvhQ2vVFvy60w
	 8GCvlFlLCkJz9d0TNCDm7PaMTMpBuJGsKzkELJmnZqgYyfgwO9b1tzF88qVyD4nB1Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HAKYsxLm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D421F606A330
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 23:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D421F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HAKYsxLm
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B4NAqjP3344369
	for <linux-kselftest@vger.kernel.org>; Fri, 4 Dec 2026 15:45:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=AUXe1Kkief6
	3E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=; b=HAKYsxLmOJM79jNzRy4Wwb1Wwyf
	XVCVFh+ntKq9dqbNKtrZEEZqv3YWo2uA1dhPt5UchFWXxYnmmxnAvRHnlE8ugitC
	9FQY1llVjSLqN1n9Yd7ezWQhkTc+f+z8bgVfeSKxa68NlaTHBqQ/qi5eF/6d9zvw
	Swd+IkuktCSQBoNlKA5rDYDChFvj/PYjTW4g4G0JSGviDrBYd4FeG4bXtjmScAjQ
	NDC9mRb99DmAuzJoAe88whiCNHTUfFUEVlNJTFur2nPAwaeKWQyIglXafRWC9UQd
	Z7lVo59Drl/8S8F2uYz5jYUkg9m6EmUzScICCMb0PI2VQJuHgvvnRpkNTaw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jc3tq1rq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 15:45:58 -0800 (PST)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b7cc3f8a4aso982007b3a.3
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 15:45:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796427958; cv=none;
        d=google.com; s=arc-20260327;
        b=o3VWOH3LFSnEg0YNCoT+8M64WeJgdCzbGRYCazUqjpeQXITPne2nUKd6HYaViq69rW
         PEXUTlLNzNy6b9ozqu4QfkAySoeRqy/TTcbqxGmXr5ivZlPeUPDk675nqJ/Hd2Duk16Z
         EoTN0vJejHCm0KJUeK9hzCD5G5QrwCT+xcp8WJUnUe0ESebbLwzgcorFwfMCbkUqs9K1
         FtFH0/jPbQNahwEmZ2UrYSbvl4vND0bGwbfR3dZ45EPFIi/KXVxO7/HPNXGOEsZZlSDA
         p4x9pLsO7IvTGc4oTST0LE+QEUvPl2ViSzm8hJTcpx2jLfmA154hsKahu/10Y/99vhPi
         2usQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
        fh=80rF1oQRHNzYt+s+c/tTh7MnOkXreu2fhtSwnBqeS7Q=;
        b=NcRhkhFRuWDbIW4FlS4eEj2y6pEApGgVaie4QB0uMznLZqXWdhyqTx46pwDnjPUDQE
         p3zj0/X766WSuDc2QjGgwzGkXh528AlLcN9ohXkb//othMXCD+vzk7W08v8xq/rk3wqy
         WmXfhSuBsfjOBYVn2bwIS4rldMgNdZUCMue9b1qh7QvLiCsyFeMCDWIB2O0NLnPkBIM7
         0A4vEk+fCe0K+Mb19uq8IoAG2sJ7mUfWlgkHmtrz/FK5KI+BFHysBEt7hApfje+GQ5KF
         hj5wgzqs7UC9pQs5iJDUuyk1cGr3STkHMxN2TO0dy83RWO2pvArkPV5Dn9/W3m5jT/59
         7nzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427958; x=1797032758;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
        b=B10couYm3EosJOZTR5UpavjKpI0hqjHAFlCWxz+MJEOFPNOH6icKkxgCPCajYq42kg
         L8DRYpZZWUi29VdplvWvJnnvWzN4BaCXzKaHxK3dyQWFuMSdZH+3aDbqH3hLi5Tcp/ES
         zGsbx7z8K+BFiwewxo6ZYyXilMSHOkMDS/iPcDErYBWEmHNpmszverjUXS+X3NedX7vf
         XQaK6uQz9h0BjXGCVMMw8FMryG9lVVqEjIxQtbfxNdTwNUGtoHu3GnBaM5TvdQUoniXK
         20+NYjFdH/DGKS8uTCMLEtlO+1Surbf75qXarAiGreInBjfeQHMybH9gSgKaMETQseyd
         SOBA==
X-Forwarded-Encrypted: i=1; AL+hErEfjWkiNGu7Uqnyl5ye9hgiXYueHp7Z/yxtpGUfhz6jP5jxN4YbvQhsmrYg12jpG5L9C6dBu30M6voEMPsStiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdjo26O6wiAVflN7jftn7Y2pRY8J+Z19VLN0gOReA2ZC+il79Q
	iRk8FCy01JWBLY7LIMsu78EDunXi1t09cLkuMNY7JWaF0fvfRapRVxcxIxPTRH6S/yqwovRgK7T
	J353HlRL7qoC22EXkRwvhd6+yYsy5q4kSIw3C4E3Upj65HPY9DOzDppb2MYype0jWY+cKYB/EB2
	4XU5Fi3KlC1MQBtJ6zJIQqnjtYEE2o21uO3OGL8G2n6Wg=
X-Gm-Gg: AZFdTZeDwqGFxIP8TdI1ZF1Kv1m8pkeylxwnH3uXrpCFzcoDr8RS+VOGOaFuDMv7/Bo
	pBE5MqAPTqNuq1rZoMRc7LIG21bO+PEyr03nUUCiUeHB6FLb9Zp7INAhFl61zzugp/eRwcY14sZ
	aEJCND1szWffLj3GrlDc6Cw6gHRvITujAquL89XQ553+9MCAWNmCa5izIpgFPul9OgHGmXUGyur
	pGIBfGJS/gCyaiV13dgEbiBkKvk4JiEhzpdOx+ZNwc1mcaobzw=
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b5e061c180mr2692703a91.14.1796427957654;
        Fri, 04 Dec 2026 15:45:57 -0800 (PST)
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id
 98e67ed59e1d1-3b5e061c180mr2692689a91.14.1796427957224; Fri, 04 Dec 2026
 15:45:57 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-7-toddfreed@meta.com>
 <871p87iojw.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <871p87iojw.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Fri, 4 Dec 2026 15:45:46 -0800
X-Gm-Features: Aa3M54oRyg23rPAwpKjCMwP9dE8sc_ZTdz2-0zZzfTWYJ05s5tkdWn6pqkqc9zE
Message-ID: <CADh2yMzq1KdtsTUx5HczsnigZnu2ag9mLPRFp2fW80EaH5wKyw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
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
X-Proofpoint-ORIG-GUID: 6sPjfnzk8Vh_sQR3S25ahtt57fQOhdRv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5NCBTYWx0ZWRfX1ZFJDOnYfvQu
 ywWyEhQUoVczUnhUfitcdqypNqQsyF1JQHiEpMtrzSU7kpAX97OYri4ubIm6tkKyNZCJs4Z7lOy
 8Srx3EJiPdy9bZV3/Aq6t7p8kOKKSfk=
X-Proofpoint-GUID: 6sPjfnzk8Vh_sQR3S25ahtt57fQOhdRv
X-Authority-Analysis: v=2.4 cv=MIb1C8Zl c=1 sm=1 tr=0 ts=6b1350b6 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=o9-aMwXUQpbz1PAJKCMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5NCBTYWx0ZWRfXzhe2Kfp5+2Yd
 /WfEH6NtRip3c9Pcgtenh5mXSfuVqN6Mve2shkEA70xvAdGkhMyWy46NK9umDhbyeRKRe1GqOyU
 YrEUuRB6sIaUbPY0VxebOAj2Pj7DPSBoowEZ7//inqgQFeH1mW5rUijVjMyEefHQIFRdjYpeA81
 nb3YjGLPu9V27b6DNanBHarN4cLhcHCK9bTZHRmO/S+bGud9tsRiGhaWxcH63ZWUTkIk1rBv5kB
 IHvpzdfYi+uULo2XmG7CkpSz3/nCWTr91ZyLUIrtyaQl4yV6Yw7P6Lz8/eFOmcV3H+ALi/0idd5
 NTS+N0gg+frEpiUJv7nuUr7qCs04aD5TF3QxSMjo3BCaCbjJhzAZPg3FJXD4lPwC25IUU2LEoLw
 Gao9YL09bmXRJM0NDY9Ji8sBpP4VuliIHIwGGMV9l7TIA/wrTtUmZJ0Ka9B7tibhcILHGi6Xi2W
 NAnRUUWVOfII1untWrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

> > +             if (unlikely(skb_is_decrypted(skb) || tcf_psp_sk_offload(skb)))
> > +                     return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> > +             if (unlikely(!tcf_psp_set_transport_header(skb)))
> > +                     return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> > +             skb_dst_drop(skb);
> > +             skb_dst_set(skb, dst_clone(&params->md->dst));
>
> I'll continue my perf questions! dst_clone() -- potential contention
> point/cacheline ping-pong for multiple cores sharing the assoc?

Yeah, definitely.

I implemented a percpu METADATA_PSP dst, and it shows a substantial perf boost.
Measured this on x86_64 with CX7, with 32 threads sending 64 byte UDP, each
thread matched by its own flower filter:

                                       v3 (shared dst)   percpu dst
  all filters use one encap action        10.6 Mpps       14.0 Mpps
  each filter has its own encap action    14.0 Mpps

perf shows the time in the dst refcount: dst_release() at Tx completion,
and around the action call in tcf_classify().

In v4 I'll have the action keep one METADATA_PSP dst per possible CPU.

Each dst is 256 bytes, and with a lot of cores and a lot of rules, that
can eat up quite a bit of memory.

I'll note that, as is noted in the docs, PSP is primarily intended for
use with hardware offload. With hardware offload (coming in the next
series), and skip_sw, these dsts won't be allocated at all.

But for the sw use case the percpu dst's are the right trade-off.

-Todd

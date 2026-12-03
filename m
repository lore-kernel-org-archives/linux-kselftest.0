Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796319751;
	b=OUXB4+6SS7XOl5EdNKtqiTTr0SFdjWCeCUqnDr6M6i0DFGbDPgOv/nVHbS2P5nGsZlL7
	 afUjmPwlvsyqg7YHXph0844bYdINHW5rqu5UhHNyjEtS0nd52zehLEEPVc7Var85dFGiK
	 FburOTnSq7QC6UsfY0CnQvAKFkbkndTYXKHuxEWMunRhcuB0HHXxGgVicKMkla7DnJUvP
	 LbUp8U7ywpC4Sb4hWubferIPLII6NVy0jWE4kYNUj1t24akAw82yTXShpzfs/H/8uHyh1
	 sbGDJlLDiMeFnrNRpL+au74EtXmuROp8gC3PFUj7lhbJBbZ3muEjjopOJRPKoliMmmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
	b=IrFQLyR61EPnY3ifAthmaztUD1Zqp+Vh+BbtWclI3HUREPxRUEeLaDyeP0Potn+a0IFC
	 Gl7ELbIxPKFqvBFlptEd09yABRFj+IHeOiocK1vonTdCP5jU7Ph3TUJL5KSa1SpsHbnoR
	 uRGBJ7pYwDGeLNEfyF2XtsM9pCaP27Q9z6cZgSvp9UfNDCkmrNlBvw7ywEasO0HKwQev9
	 49FhuMOYNvWTsEuDAvgw0qEaB8UryYhznmb1Z8ZcsX186gD/S3PR4TJE79x7f4ufatNee
	 y8XueyI9vzPdbHDry1mEEsdkTAtfyAWmsC/NLYpNLlb0jrMFFyQUB4FVMMyxJroAwZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OSYttEht;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B34A3606A337
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 17:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B34A3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OSYttEht
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Foagc1504020
	for <linux-kselftest@vger.kernel.org>; Thu, 3 Dec 2026 09:42:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=/JYjsgtB8L8
	sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=; b=OSYttEhtPBu+0mORXboLe/VwYbN
	DXE6yw7xO8D9/ddb70i1grk7tH6mzYfiQ3jWN/kehVOJgY4QsXwsrwi+KFLmZAoJ
	TPINRS/uwO6ilgmp8AzTkMXCZv2rGzWzhTtvbVhoDCOJB7HWEY74ZcmVZXYNYZak
	FW30EKI8fEEWtqu85JCF2TJNv/7r1/ynC3+KFD6fc8DkFjBxEQ9eh/xBzQrbvpZN
	Og/Qph0xSmXkK48lkI+9U4cIQimyijOz681rDG5FzRUpKF+eGeFYfg8lpg30aT19
	aRunnNga3Lb75+4EmYVziv0vxsIhIchAzOsf2l5EHqZfoh1zxvCiQomN65g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbae4sc3t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 09:42:29 -0800 (PST)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0f5721453so1164395ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 09:42:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796319749; cv=none;
        d=google.com; s=arc-20260327;
        b=PufrEHZsJ7oSoBRMXrK5udkXLjOOjNt+ZiNcZKZM765Sa/ipnRyHhuddPkj7Ro9j+w
         9KBbMPtbjidPGPht5G34aJKCMdWdFXLkm9pDQzDJx+Z3P9xxv/CcvdYkoAsrWDOxQxgI
         c+iGf6VT9kQCZxBV+MMHqZGpmsFYN+VKC79iHdgRd6eYug9fHVCoaAfy3c3f1nkz28SS
         g7tcxrgFdda8T+6YvR4krGkI8wzLrOn3iZx7UMPp6v89hUy2vhQkwRPr8QReiPiQ0wwE
         +OGUXQiNA669sjmli3xxap7jCzxS5RcwWlmgD/a1qtQgEdn2GKN9Lm0PMpmPgU9X5auX
         zo/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
        fh=3Ufzfb/0Tntdh/0T86V7Fn+b6rwqD1Jog4Ry8IGUaow=;
        b=eT1uh1p4qR/h7UGIwp6sHC8WYGvHkfdRndN7hoFTcQx1SQbVdX1+hkRM+rpoopugV7
         pnzs6JEUtHuArlbCUpJLRoUEbDHRfH+26Ts4KWSbPymf+8BTl+GWYYcEisXay7chtXHX
         V7Spo4jA9Dqy524mY1nZn0eK+DGP/OA0G9k/7/ekWbVvTsPanmbnSD3n4Lcfapl+iQw8
         CdwHHDhAIsxfOIH4908Oj/aRu+dN9upjW89K6s23t+VOl/u9EcK/0BwT/m3KCRDY4enH
         wS/PCO6S/2optt6C10sXndd8MT/Nsppghfuc3DLZZbtr0IpV9ipiJt2OjwMO3T7c5Ta2
         Bs0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319749; x=1796924549;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
        b=pPxl5KJ7Lcncx4QMLrEUEtC8pgvwrg1+PLgvk9ckFtBmYIAOP+Iczhakh7On/cXbqK
         ZziyvjNQjSrNxX+PgBFFMztT26n6T9nJbYj7OQlsFnV4K61lBGKFynDX47KS4aIglD/A
         4f+/Vrj1ePN1mbaWsk/5AoALx9ybZYTe24gVxdaqGYhWKYaxx6Vd7P3Ko2tJtbdTnxrn
         vpuobuqgDt4gjfRYZJBof6VwUCWiOQ98HCokoKVzRVKCZizX0X/ORN8khYd2yM/wRq6o
         Ll+LHo2kFA+PDE5T77V7so/459Vq4wuJbPIipWhD8b4Qo8TN67OUxwmtma0JhQdsf8bP
         BxeA==
X-Forwarded-Encrypted: i=1; AL+hErEI5Ybf7/D9mQX/xqg8nfhDkJSXHim4WlJxPTvldDu2w5ag0D+EywSpjd/Vc3HygHkxfQxoIkJxTqkEcQQUjo0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gaYsLoCw2U0SIXlWCU/bPWjplAtwWNWeQBf54LkC6zIMhi5fR
	ckpDbmHh8zckdm34owW1yYjodwF58RIw4TvN01dgp5s/hG1kbICaUxIOat7ebOT6IfmUTvBBS3l
	NwZKFbayE0Q4TGfTJtOKS1zLKaLCJ6UYc5olc86B/f2o6ST26MQBh4wryd71DraJPMusejiUgTw
	oOadAObCWIwrNGcoqeRuJ0NtQFFrKpMW/S8FzoCHHSs3E=
X-Gm-Gg: AZFdTZd2pxKUdXTF2ST4XcO2hujMuWKyoffWoUC8pp1zApcO9C7+StF/6Y/9G0Mb/9E
	QJE4WvoW5eHjJ43QnzHdjO6e+HdGhJs65lkHJoS1+v8YLCJ5iMXjzIFxqIvf6zPIpx5S/oWu9wm
	xYdy2Ihqu92usdhFe1kvzaxNH13TGYj5pmuTJcuNPbBUZ25Iv4rQmtpy7jim1+OnY6kxarBnRyj
	ng0Ih4XjuDxONmKQxYuabHAZx60HbSh
X-Received: by 2002:a17:902:dacb:b0:2f0:25ea:8fca with SMTP id d9443c01a7336-2f03f11e6f1mr512741815ad.26.1796319749227;
        Thu, 03 Dec 2026 09:42:29 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2f0:25ea:8fca with SMTP id
 d9443c01a7336-2f03f11e6f1mr512741315ad.26.1796319748735; Thu, 03 Dec 2026
 09:42:28 -0800 (PST)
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
Date: Thu, 3 Dec 2026 09:42:17 -0800
X-Gm-Features: Aa3M54q_g--J6H480WA3seYmeKulgHGLCW-V3VFuVVljCdWpjJ3roA5df2MOPsk
Message-ID: <CADh2yMxyiawg8M_2UhB7fgvEvtDZVkeRth8BfvTVO3EybyKbZQ@mail.gmail.com>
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
X-Authority-Analysis: v=2.4 cv=EoJHPicA c=1 sm=1 tr=0 ts=6b11aa05 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=auHeJtuZcnMSZ5U2OT8A:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: szbcW5LYD_5wtBBUGmrO2aJBaEpHnFmo
X-Proofpoint-GUID: szbcW5LYD_5wtBBUGmrO2aJBaEpHnFmo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX8gaNMsEZruyf
 Yk0H5zlM26gxZOv0FWexCyWTXAeNUDb8vXT761B457aUFGPadIVVeacTpom7NKNds5fuKXk9/QG
 0WNciKZM4pZ2eLubObbjWc6QxBEhfIx8dvw51IKWmzVn0WMF3CmG0nI5RdvysmdyEpM/5dg0tBP
 fmpp1pzINbnoZqlx01ey20QbBBRQX+upZhsuYnVMD9NZIioQUu3wSSekV5EululVeo+Wddweodw
 ZbLT0dCwXWmLyh4XjH3tbrczx4bq6X35EByEqbqe8tsGWph0T0EDs8lX5kFe79pz5b3+trg0C6h
 aYy56QP0XjnzKviV50Wsn0dzAh3LOy8DFWcGgLeWMdpwNo7Ih2oxRT4ilIi6Q47ALl8lx6qcUqH
 HY8f+W+dt9TDqwGr4lOUyBGIdvKF0bxYx9RZwu5y/1FN7PFQ+7fygkAXK9YYdj4BGkZ9+iif59d
 B8qLafWn4uja6T4imwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX3pVXYppV2lQ3
 GV3Tkv3LRaFvRQEM3k5U0G+/YzNYOljHlbeT+sWYQB3Z0q1CTQm86BIvEUkTpYUdwJLnWNIjx60
 Rcr4o//lvlA0+BHSNbLmGaKQ7Qtl3tw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01

> > +     if ((skb_is_gso(skb) || skb->ip_summed == CHECKSUM_PARTIAL) &&
> > +         mlx5e_psp_is_offload(skb, netdev)) {
> > +             if (skb_is_gso(skb) &&
> > +                 !(skb_shinfo(skb)->gso_type &
> > +                   (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
> > +                     features &= ~NETIF_F_GSO_MASK;
> > +             if (skb->ip_summed == CHECKSUM_PARTIAL &&
> > +                 !mlx5e_psp_l4_csum_ok(skb))
> > +                     features &= ~NETIF_F_CSUM_MASK;
> > +     }
>
> Hmm, that's a large check in the hotpath -- maybe it's cheap? So the
> cost for small UDP packets with Tx checksumming enabled and no PSP don't
> blow up.

It's cheap. For a packet without PSP, the block reads skb->ip_summed and
skb->decrypted without looking at the dst or the socket. Both are in
the same cacheline as skb->mac_header, and __dev_queue_xmit() calls
skb_reset_mac_header() at its start, which writes mac_header.

skb_is_gso() reads gso_size which was just used in
__netif_skb_features().

I measured this on CX7 with 64-byte UDP with Tx checksumming
(CHECKSUM_PARTIAL) and no PSP, with and without this series. No
measurable difference in PPS.

-Todd

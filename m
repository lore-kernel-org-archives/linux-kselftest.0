Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796428643;
	b=K8D3xK7eizghiCDo3Ouq45trlni0+pLiGnlvMlGQ0Zyp1zGzBiKzz7Wn0OF7GGZsr7Wp
	 oCsPi7/NwYuTAo++L0+0KUO62ABh5Tv1yIqVjbwcI666L3iwcg9ntBkrrKnFD0Y62irNY
	 r2QbxU7DuPTMqrqbJB5NEeYomgdLiWJmzYwNk7PtZHuboAQFVeeerni7SnoOosO6YBnDK
	 3Jeni3XnO2lYiTMgvgDN/dw2YtY9Fi8IDKnkC+dS3Cq9Aoa0VBhZi+H7OPYjIQKQxfl79
	 DlGKR88+bYeSmzbWwN53LL4E3EC5kz94kCRNLsGD64F5Mf6G/27Uu4JBJnWNWs7SCWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
	b=5cC02pevLH9HVQlckFIgaQuGo9zlXqREvQTo4lTMSkcbOWlc5QKxitFY/D6waaalB6pV
	 rn3cQ2U2c6/vHOWROEwFkKu8ilXRg9vokzQX81Ux7vkytICQrOUoJeyXWyYOJIYuf2EmV
	 Gjfriz6EZZm+1NI35tAfaHz26VRwotT9wWy0r71QGMyspurE15IMnvdSGA9z3LZeCdVUD
	 yi1gFzDxmuLijfyUiGg3Q03XUxs3zIU18auvc/Mpl5QWj9hpoDUT+k/iuv1YRpSBgN82D
	 GTT4wRPTPTojzaLhD0qJ2+YAcvjw21CdVa/Pfk0N59ZMTwqt8+SomS/qr5atrum6ogw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="O9P6Us/A";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E771606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 23:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E771606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=O9P6Us/A
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4NAfSh2053144
	for <linux-kselftest@vger.kernel.org>; Fri, 4 Dec 2026 15:57:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=gALkrtJFxzG
	Qb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=; b=O9P6Us/ANz997HIi7KY4fGT9sAK
	sZnwYBU7bA/+84fnQ1UkHgg96Nc24p+ojFhnQi+7WGYS1fqhXefDDvy6jOmQ35QO
	UkuciEaiQRvbm8B4QoNMDyMEUun7DsqfQJox+DxWpwzmuCs8H2A+Xzecp6y2vLKZ
	oNIXsrg/MbgcDgrA+tA0iiXru+5Of/mHX6fn9Z9tAaFloXTN5l8eNTJ0/ZIIEJjz
	qbCJY+ouRRezJyUU6ttdIR+35TFH1r7f3z5ZSp0SH0JXwc6fCxwuWkkovqFBiMvk
	45bxEXEexrGNA8maoYRLmFKqUDDPucfWWF1vArOnMLXeYf+2CEIupXY8/fg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tmspxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 15:57:21 -0800 (PST)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso13913565ad.2
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 15:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796428641; cv=none;
        d=google.com; s=arc-20260327;
        b=fObunyPkotttO8cWYMwCF+uHLFMbT6JGgC0+UU6dz+pdeGbsk0f5LMGovjGkNh735S
         743fF+wnRQcfB57lOeeXUEhB29aRqgeeCGzyRqy25CYyDSePJBAXGSwOCPUY6nmo+2nK
         OZp3XtIQ1gn5yQjSR38qCsV+Da5uJqGHjgYPnBhAegaJg39ZLI0Qi5QvXTcf8Z04Mlh5
         k2iHessBldfgKQB17h8G3aZKHt/4QRZBq0DHkkr3Wbyxv22nLq8hmYZ2xWZRmVUEsOk2
         zA/XdULImzXLdkcyLyYDRxfUD/YO+H9fbDRfGqJeEYlyNCj7/hghwoXBR8OTL6qryV8v
         ssqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
        fh=wcm+CVbAKkhVVu7TrwZTBypheTWvj4gWjgvyn1ZTFiM=;
        b=GUww40O+741ErJ2k/8svAKbuOyc0o+j/cVdUXYfgPtCCY+g1p9yoCVP1QJRAWmY+hA
         qFw7TbUqnK8mqvl1LP25sqHKjnHNTxUxHpZKwDfYj8n1hOhK3W/jpXC6322pToUtMqdr
         tb8B6m3WKzXoJzhAoQ6nyWZbERMCbusttNb6VVLYL/jGgUCe/zgs0335wEpU8A3LG1yL
         Q/utINbdBWLJKcqolsd+ZvRhZmEqtm/wN5/dVWM9olSaixSH1l0lcvsSs+bKisCfKy+D
         9xPJdh3A+EQu3jAGpUFh01YpJq02xxMXhhiwWsLUbg+jyDTOa3IhsdIJbUR0ilyHmZfP
         KKQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428641; x=1797033441;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gALkrtJFxzGQb3jvUK3UsoQPEOUBpstnys9Z7w+roSo=;
        b=fDemYud/2gwB5Ax9UFZUEKYvBVnd4+khJXN78J8QxUBbWOIRCo50+53l2yZxgKkgeL
         rJQsVhMbTUdcYmMBKdvG+6lFcGGFvb7HhBoqUMYxBdUckopHYPk+tfzntxVCYZtSZX0m
         ke1DW5KBGYnoFU4LhEu1Vyoi2wSx6YgpGhltwHma7RX/vyCKkL155kfaqnSUBPejlNOf
         l8zrkbMJb6082exDsmumlzMl6EDeJtnl+xZFWUkE4pFQfHhyPolj6phIyO13CZrfBcDc
         uGyOiiuVSo+0PWQxwpwnXim4fkoKUJZFdJKOKNPcZl+I/n8IICqHywTtjTrqt36b9y8t
         +yPw==
X-Forwarded-Encrypted: i=1; AL+hErFAG14qBRTcsPb4d7R/akFCbQK74mMhCbJ3Xqq484jSJAHZyeIKTaADUPwBanSpayzSRWPRGaJg9gNeOLTdEWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAbYunKDLNAGh7pNvh5QaNbUqJg7uYjCJLdxIXFwTJxcmq62HH
	XiAuEMmu8+i6O//G9YokO2iNoAHPFYDC8i4pmonCzQsYtiKyolca6GWWbcxUPciLt0WDWk2+Thl
	WqxIWLTxDDkXFrIInX2cRdQw4OIbmpg/fX588mGa+fIbVSoBnds8mJxf2jSrNjoOMxVIx/EVKlh
	L7DNVO0GJ46fJ9O+WwsVAwvMl4wIW0FYmuuxZK7OfyBiY=
X-Gm-Gg: AZFdTZfWtzmgXFDIwdeesn8RnrRjKWZYSMzYYhlWcTl46wGY7oB9jETwv+7/Uf1xV2H
	wYMBz0cdpl9Oc2DDl18ZqQm1qzAy0OfWvGUC6Lki7SZrfJCfKlqK0KE13LZlLTRjaIqniFgIDi4
	n1VrT2pnOG4ziOfkdgyt6TprFz/LcYjU8Wtept2VCQzK1xV/Q7xM30F46IWzxR+rRSUz7gsmA1T
	YUfSBDOkRo7+cuuHilaJhh1i87pidVASQx3ErTpWqw5RsqjJ94=
X-Received: by 2002:a17:902:d4c4:b0:2f1:3886:3926 with SMTP id d9443c01a7336-2f1ba15d5f2mr32966485ad.29.1796428641187;
        Fri, 04 Dec 2026 15:57:21 -0800 (PST)
X-Received: by 2002:a17:902:d4c4:b0:2f1:3886:3926 with SMTP id
 d9443c01a7336-2f1ba15d5f2mr32966205ad.29.1796428640708; Fri, 04 Dec 2026
 15:57:20 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-7-toddfreed@meta.com> <179591022206.3135.561641643662591036@kernel.org>
In-Reply-To: <179591022206.3135.561641643662591036@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Fri, 4 Dec 2026 15:57:09 -0800
X-Gm-Features: Aa3M54qiVYTZikpMJoJKvkNPBb3H0gcT6x2kmBeK4tmqizstnLtmIQTABq1gxtU
Message-ID: <CADh2yMwV1JVRH9iHsVf5_QZeU48BP9D5H4PbHfArm9vwDHcOWw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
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
X-Proofpoint-GUID: xq9rCJ4rTwXNxsJDWrg1o9TbfQBrpY9O
X-Proofpoint-ORIG-GUID: xq9rCJ4rTwXNxsJDWrg1o9TbfQBrpY9O
X-Authority-Analysis: v=2.4 cv=SN/Xx+vH c=1 sm=1 tr=0 ts=6b135361 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=ikUNC29xATLVvbRHIlsA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5NSBTYWx0ZWRfX9NmRp1tPWZIA
 OOZQomittfBOOKDmyp3GKjOA/ilO/ye1oeXnoFrTcTkJpKNuHyzpje42txXP5N6RAMVY8MZYMV0
 7qyUz5kdn6xCg7IEXyrYI1+aGdOr0F96ylqeX+4W3HZzdeAo3L/2eIaw/7USqtCWIBI/OrkL3JU
 polGVWgzWnz2Io7sgtFsG7DYP+9+qR5RRDRmS9yMg+PK6KpEDty/+2tFHPTNeUCUSg5PBCzaPpx
 ZN9mEyHc+TtjsW12xrlZOWsGmkKc5zqaoK/E89v8WSmgvkZqH4kTVVqy1zhSDIOrInKNR2sf9y1
 oEqBYhSTNo0JV7DmAS9earC2fqmjX6LaOCx/S2CBEuXSOR5ivEmrwVkVxs5EfsbiqFwue9icz14
 1woylAIS1EkK7Ni62ojzd77G4VEmqAvb8GBYQP4ozOQLbRHVLikIGBm9N6NpJbJclCNpafQ9M2z
 RUPRINBwBV86QG2ckCw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5NSBTYWx0ZWRfX7o4hWupYnfCg
 gOt5Bj10fLTV3/TgN+8LoKfvsqm/MQvzI303az1vW3tllAK2Zmti+P1X6GodR/nMNT9FwC7n2AZ
 37LxZAErh8jrYkD83a3cXKMTPrAOi8k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

> [Severity: Medium]
> Can the METADATA_PSP dst and skb->decrypted come apart after
> tcf_psp_act() has paired them here?
>
> The backstop in this comment only works if both stay together, but the
> fragmentation paths copy only one of them.
>
> Suppose act_ct defragmented the packet earlier, so
> tc_skb_cb(skb)->mru is set. A later mirred redirect then goes through
> tcf_dev_queue_xmit() -> sch_frag_xmit_hook() -> sch_fragment().
> ip_do_fragment() and ip6_fragment() build the fragments with
> ip_copy_metadata() / ip6_copy_metadata(). Those copy the dst and the
> skb extensions, but not skb->decrypted.
>
> This action can also reach the same state a second way.
> ip_copy_metadata() copies SKB_EXT_PSP without decrypted too, so a
> fragmented Rx PSP packet can arrive with SKB_EXT_PSP and
> decrypted == 0:

Neither path can be reached once the PSP fixes in net are applied.
"net: don't fragment decrypted skbs" makes ip_do_fragment() and
ip6_fragment() fail with -EMSGSIZE for an skb with skb->decrypted set,
before any fragment is built:

See

https://lore.kernel.org/netdev/20261124010601.3995693-4-toddfreed@meta.com

-Todd

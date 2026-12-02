Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236210;
	b=jR5JnRmYkWcHYMS7R+kB/iw66DxYW/yZNZOC1uJ0npjqoaInkwLHj2YX9LLy3q2mJLH0
	 hLQEGNCu1DMI+Q7ye0BF3Mc1vDWjXsUTTB/p6T7rsjo0ufTbf4SukuxxxLlg8k2n1cuCV
	 IqCP4xGqJps/Xt3M5WEjvk2NX8tqPaaZDbp/Kf8iaZsNF9b4SFyc/HA+Tcj7F+DSi3OWx
	 xkmFCVKB6zW/gTG9F+NkR5OzLlktaideXN2HWeHsT9ywoz3QlR1NcIthzanM5XfgIcBB2
	 VZDtmvqszVq5bIvzW2xZ4VklfWqPPvk76eKFVsi5S3MbuTffBz5TZN9EHSjJaAuUfTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
	b=PItk+khadSnKAnpDUIpwsezztjqr4JmDgYCe/eV11aqPRi0ixg+d6jr7hQMQR70tiyHl
	 QrNOYKkPd93pfhgL+mOU6OJN05JZYZs99ZJMZodzOenbLiweYyN3CieTol5/Hln9rX9bI
	 xBj4ExYqgN82ObGRuZf8KIe5cOONnzBG0n18weSxPjsu3YTRQHNJGf+N52lQp2BmTUK6E
	 D/HW6flgINoXpy2N21HwGnOo8Os0dpknSwGmvQwHJTQ0k/NotRPzExC4E4kn9bapaD6PV
	 JhPTXubOTX1rJu67tKlMlbd+HYE5eyG0ogRM3Ihubp95B8Qe1NU9DylzB574YwBaOIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FmziJgxN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C75606A68A
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 18:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C75606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FmziJgxN
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I5kW13825493
	for <linux-kselftest@vger.kernel.org>; Wed, 2 Dec 2026 10:30:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=GMQzdwE1v37
	3nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=; b=FmziJgxNLdiqtTWRfr8wQxHhHUL
	gMX1N/AYm+J9DEUXVZo584pj4bQ69g8dAhs3yYIDXEzey5DgrzwWiLRk8LAIojOK
	Shp8DOhvMccvOW7g50PolwhcSDdNYI2awG0RIVNeC27fvI+8+RpwUAUBRGghYV3H
	2iSuIRYRjC5YyQf0+Y6gGhrU12wQO9Ih9RDWw2QygtHXOQiMc3s56VWi8eXjwCpS
	VfGTnuCiFFnSSiIvqiJbtvkHbt5yahfTEXNK7psY3tJdTAPJIo7gvNSYKyyNgq1E
	75nOjexaNeJRqpxffdD4SZiT5kT762/azMILArhoxsYlS+7aIIvRCxDiuNA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja2qw8sw8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 10:30:08 -0800 (PST)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so10707775a91.1
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 10:30:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796236208; cv=none;
        d=google.com; s=arc-20260327;
        b=cOlMhPy+3iYZ3twbgQ51HYnAj6qns9Z8HjPvfI4Rukhl2ARCEKbLnq+YnvRq14eaPA
         0V9lPbLdEqxTzUHJ5vvBzx6ia5ktFt6/0LdgTmmGE853XAZKwRtAqIh9KUuNh7iwU+tJ
         eIQT6Z2cfZmVC4VQDiqhshajUUO2bliTOQ+Y12D5XhMF1m4L4+UBarPqx0sE3YYRyGFM
         bB2I6efP7VcTueHziZCmRAljWiFYlAaD+oHQdXOdXG9YFV7hhFdqKKXIksXb/SM4SLcc
         V2Xih3ydNTy3+JJxmsW96JWYV+BM5x1z8k14yA8pWemFlzYox/K51NEHeEho9hyoQ8Q9
         5dDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
        fh=2LHnioYLLeDtFbsnvUj1XZxlvcOzarTS4kh8AifQI3c=;
        b=E9p548flTtgK9ILWjwCyl9/hFnitHLcHhwUe3YvgmFmAudOGZUwIDhKF9pljy1vJ4I
         uXBg/bCR+X+d6jdAd0OAyu876kagMplJLD2Mn7YbSU41bd/+eJhFm+ptoQX90H/nXiWw
         xTNGS0Z7jKtv4zXZ79Aya6Emhtn8tcYhYif6CIxbFp3VdFWGCwB3al6iI8d02U8PHn47
         t/8XGPEvHEIMCOEJt72HO/9rL6zZQ2CbYigZy/nag3mAiRugqS87RblfS/o43P27W6nX
         Y4v7shKZOn7mPHIOVpMvd4/YDZ20jInuTUovANayJ0Ho1pC+pfs2mV23pTHuoKRXpCqn
         sQHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236208; x=1796841008;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
        b=eIV8txEv51rha+ULvxaT8nw4UoCDV87nF/HC1WupjYNWK2dS3BnSs075d9Ltzrht0Q
         rsOZvYXoQRQS+WWbaIwtlbGdhJH3577vDN+KdfykyHDFBY7GMVTN2juz2e01GFiXYVJA
         MkdEqFbTZkrGmcvqc1RzAlfeL1PwsTdOcD378VU0hjFLmQHD8BGpQ5gDXHoDkKpQKFex
         ALdbk8qPDkPFzM/zGtllRf234e8G0NzsDHryCm6CHXUGEy+MufJfTANKPVRI/nCYQwkJ
         CvcZ2cYst4t7tNyEQ6I7b12UtVZy72652PTVYfvrenCLmvoKuuvnfwwqo+qBipgNNQSy
         h24w==
X-Forwarded-Encrypted: i=1; AL+hErGqjmLm5AOQCc4BJ5vnL5/5p4XJPBFBoIVYf1l4GLKxoexkLgVOW2pH4lVFHiSSPCVXehREOzVAGzfKh7BZ6s0=@vger.kernel.org
X-Gm-Message-State: APuU4Z92i1q3JQxRxZ4lo8gNMUtwpWu9HFA6jhchhN73tdaTfFL+N01/
	Ml4/Jx0W3WIsBXNaeeigFoNAbn00015uU6bU//DMBR7bt9YMwX4t8oGNgeO95yjZPEyVy5ihykB
	coNmCFNbmftLITy1kXrC/h3xoggf3mn+DdddxYKAOGd+ddUdr/quwKylRAHmRS+Q1pknZBgRpWf
	h5YuP4rQUSBhE5OjpdtQvkb4yBgwL44tuA5kKfA3eeIu4=
X-Gm-Gg: AZFdTZf+6/KKg7DkXkkAa3Ho82W03hoTDqG5Kzpe6HDQfxQzPkpVFZp7vG2oJvITKAn
	e/KMHRYndinamjH9olpgwfADeNEjkf422mmvLr9Q7sw0h7PEVLCVVrlLsqWE6lznTVihlB+gI3l
	w+flHJn5MAuOyjwmb9+sJl43WD9/cOO5IIN8W59MwA6LX5urnE9vp2c/Ia+Y6CQZ8ug68aZh/Zi
	6WZDQKoU45SOt8pbcqc0H/q4Gk5yAdo
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b41cb235d6mr39866692a91.56.1796236207202;
        Wed, 02 Dec 2026 10:30:07 -0800 (PST)
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id
 98e67ed59e1d1-3b41cb235d6mr39866637a91.56.1796236206648; Wed, 02 Dec 2026
 10:30:06 -0800 (PST)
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
Date: Wed, 2 Dec 2026 10:29:54 -0800
X-Gm-Features: Aa3M54oQw4HAXTIy3XzUz6kf4Q3Nx2R7H2uEDtdK8BAaFUz-Jf9zQxH8aY2jX_o
Message-ID: <CADh2yMyEQuGuWDm4rdgciu5jmdhg7YC59Q-yrQqEyuJKVwAd8A@mail.gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfXzN8T02wclSLy
 +t0e4hGlut2osyx5kAB3vebNUwK0ISuw9SS/P60u8T8nDJacvHBfSHMB5anx3q5D/sxu/lLzXbV
 ihe+U8dmrdNboE/hmJzkyZpFBpJ36DfiUoC+ZCi0yb1Q9yrf8owDvaHMDEzD7VirHF75gLzLeAd
 dGe8EYWMKu7F+eTKyU+7WGMwJazUuXV6y3fTijt+FjKKbh2uprXVFXFtCycbuC9ndngNgF6W3yo
 cj5sSEwiYoJIJwuyG+u4Ozd7jEA4S5j2KCOwDIeJHs1ku8f9bccRJaK4zJkbEcIecB6aH4Oar85
 7FEOyqFp/edDgVtNu9Z6KBdyOqSc9DxSQFN57jYedArtnzvEbcBDuok5pRxrVHrvYRm5B6DElvp
 S4haSWBtJSwcqtkkRnZHfL+uC/N0vdRraRye0rLEgNdhT5hDKYD6Zyx8gvlVyqSi0iyG99/UQ4Z
 jaZCxxrKu+GGuS+WMjw==
X-Proofpoint-ORIG-GUID: cLT2gAornwGT1dt4bNrBMBtwG7QB7AHS
X-Authority-Analysis: v=2.4 cv=dK8zC+Zb c=1 sm=1 tr=0 ts=6b1063b0 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=RUGQRKH_EixZywuEZssA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: cLT2gAornwGT1dt4bNrBMBtwG7QB7AHS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX67m34afr2/dP
 FF4diEbiyMrP7tgUCNuAed2eh5S3WCgUbP7/58iWg4QlyJBBcxAMevotTPBNM7bCKCK7Wlz50nO
 MHGVCKZsIVFCzI9afGkI+GLJbidSetM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01

> [Severity: Medium]
> Can a later action in the same rule move this skb to ingress with
> skb->decrypted still set?
>
> The skb then reaches TCP with decrypted set. On a kTLS socket using
> TLS_HW RX offload:
> ...
> Would the record then count as already decrypted and authenticated by
> the NIC, so software decryption and tag verification are skipped? If so,
> plaintext chosen by whoever controls the tc rule would be accepted as
> genuine TLS record data. That plaintext could be a frame built with
> AF_PACKET or rewritten with pedit.
> ...
> A later patch in the series, Documentation/networking/psp.rst, says such
> a packet is "delivered locally with skb->decrypted still set" and calls
> this unsupported. The kernel still doesn't prevent it, and the document
> doesn't cover the kTLS impact. The code is still the same at the end of
> the series.
>
> Reaching this needs all of the following:
>
>   - CAP_NET_ADMIN in the netns.
>   - A PSP association that the netns can access.
>   - PSP hardware.
>   - A kTLS HW RX socket in the same netns.

tl;dr - before this series, if an skb that originated from the network
had skb->decrypted set, then it definitely had been decrypted by the
device.

The new psp encap action sets skb->decrypted on egress, but the skb could
later be redirected to ingress.

Thus, you could now have an skb from the network which traverses
ingress -> egress -> ingress, and is delivered locally with
skb->decrypted set, but which had not, in fact, been decrypted by the
device. I reproduced this with CX7.

Note the previous discussion about egress-to-ingress redirect, here

 * https://lore.kernel.org/netdev/20261118182729.21bcf5f5@kernel.org

In this case, the concern is not about preventing cleartext leaks onto
the network (it can't cause that), but about preventing local delivery
of unauthenticated data.

I am going to address this by adding a new patch which drops packets
redirected from egress to ingress, by mirred or bpf, when a METADATA_PSP
dst is present.

-Todd

pw-bot: cr

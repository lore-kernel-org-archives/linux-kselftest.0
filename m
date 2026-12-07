Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634513;
	b=NTl8T8M5q794K8irfENxLeA8Q7ukiXGpZeiHohwlp/Av5dPAaV0JzXee2U/o+PpRmFT+
	 enBvy4elMqUM6+yzEuxfZ6C3/ASpNvLFtn7KjG/Ls+qcMxVyXvmAMJ3Riz4LabR6q8hYU
	 gaX1yajzPNJ/mZuVV4suz0yGBufoYOjasHGw1fLrUeo9ieM7fn7V+qdKcBPSFnUr7S9cA
	 k+VtY3K1v1bHUQKiwTzW5nUugV+Ez1NOCwle4pQLutFAajGn7nakWa2ZJyyJvv9cg0FT1
	 oyVEZJXwdQxOU6o0DPLwvErZ3235/gGKGIKVupNqulwgrazI2pNrfUANaCZdieQT5qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=21hBeZLr+un7Jpkas2hMYrld2ucoNme7TYeTeR68yv4=;
	b=NDrcdHYPrXM4pcusFzz8pcYILNFMaC/jyXVzefetrBCIn6EwDVIc/Qy08VQzHy/Gm6td
	 sNcxYCY9L+qhNFuWC3WBrIb66ToZOSUJYe+Kaxn4Y3pqYOC2LloWiJFkDzhAeMTHII38R
	 XlZUWdh3Cx1hWraBqNH1a0DL5FRhn3Omn9PKgDJqXHysugb++uPymk8NNwRS1gwli0mnR
	 PG0zPTOBrFHQrDrAb1TwgzTdjTCb9KEeq57wHIOHJHDDweAYzEw8XAMjGOFxoQTmsYsAE
	 cZUENdVbhyjUtBvlJy5ADOTB8nZjbUe6Vqmuntp1Gu3Cr9IlM0GAOJGBW9NXcm32hsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ioA2EyYJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JtqsLcvG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8158606A68B
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 09:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8158606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ioA2EyYJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JtqsLcvG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k07l904289
	for <linux-kselftest@vger.kernel.org>; Mon, 7 Dec 2026 09:08:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	21hBeZLr+un7Jpkas2hMYrld2ucoNme7TYeTeR68yv4=; b=ioA2EyYJDG+nk4hB
	W/80S17W8NhNdS6vRKzvcGXtC4ceRPo6sL7CR5yD0ODgfu2hEXuMCI3wUOL9wqG0
	GPRCdBjJdEJF9yvysqwOzkdq47tNBvPcaDRjZSC+2qcSb/f3IWNKC5a+erPwyvbo
	5PWpx7C1a/umhPp1ypXO5iCeGBqzAq4jySxlio4mGJmHZgH3Dh/kUXGsLGYy62kx
	OYK8Dihfg/5OdoZR2byqND5vkQsob9AKWp2M43YDSfSDZpE6OePdZf28csmp3TXl
	4EqCWXqOiYsxxX5LdL0TX1Eu3oTyCTF7RxylW/F0IVXptvco/lReOX1zt7ni86hj
	zAz0/g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvxqns-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 09:08:31 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dbf67a45dso35072771cf.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 01:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634511; x=1797239311; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21hBeZLr+un7Jpkas2hMYrld2ucoNme7TYeTeR68yv4=;
        b=JtqsLcvGxvZUOek5HbBKwnUXXaIS7pzEZo1k8cyzS+cbzXi1VIMmF0NopbTUcHw8gr
         HYznGpGj3T0KsGKjobN1NPHFvTEDjOHYrGnyPEATHpQkUAfKnQA4EmwMLw+3QM1q/N1l
         6q6YoC2XOAfcQWFcd0Vk0wycmsRj12J1T1TWEsRZEIQC5gSV2QxeYwYGC3HnPkXOizSY
         /VTLI+b5iBEYroMefwL2wCMNJdqQHqEEMxN26KM1FNuiBrJx2WRm/a9mRcl92tNrO3Kx
         LGv3/F9/j2YPZeLHxR4b6Or60CoPtQ9hrGOveshRkuHAphMSbFvU8FG3oMhlkMeFTqM+
         VswA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634511; x=1797239311;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21hBeZLr+un7Jpkas2hMYrld2ucoNme7TYeTeR68yv4=;
        b=zjZstSX3uLSHR8bFrX8Tx1IsG2FaanavrJZVC4YIekVdXPMTcCZUPqyf97QOIA+/Df
         8ODBhIBPCz/9fzLgpI88r5QEAKXSS/rj3iwYjXi8YmSc0gcTDl5n6rxRGpaqXK27ACgm
         +xFM3LdqAsDIcBGP9H14mkhUvQKud25LLbCj22gXTriCzTet2n/qOjlK5UwXgkq3zRHH
         pHwOTAMk8KNPvy7Mosddz2VZ8E7/VNSuJ7httOKCg6ejRf1WK/Iiwt1/RtmGDN54A0DG
         88VuDSNxKjT20hoOtI5X9R4p5s/iaqhZg9VjcPt60x9yxpo9FrkKIxmP0B3TIr+crbYK
         xFUQ==
X-Forwarded-Encrypted: i=1; AL+hErEgoKn0/UpSyS70OfCCOeLT3HA+HTR143YpkNebldGp7RsMli0kL9u1NX8vqSczr6TgSCLJ7tP9eEuu6zdZqq8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DzPWEkNyZDCyWzXul4Hj6zSTHo4aj8YzJltcqJsCcmxRXjjc0
	t4BJ01ZIhZE2rnvV7yayHldGvpEeOSbViopCoWBApBq4ovvhsy2Nt9WJVLrCWhFHbIdbJf9bwCN
	KmM1royRi1Lloryh96U0mk7U58nU1bEXNPAabcYZ2xFzFR/NQKqsaOs17kc0lxnJsDp8hmvw=
X-Gm-Gg: AZFdTZc2UDUvn2OGBqhLbvrpWfL5f64Y1yMyDBn1rg8tmWttCn4LbSbH5FANpSDh2/6
	OlUwFIaG1ST8NPZp4BTHNJQ8sy7QLSWfHqBzMvj/jyEWvTwE+p56FxSrNeG/546vFSrY+nMA2/s
	0RuTD4e1xSfcxOvVrlv33uRpTynWKAKoXxoubuWYOz6Q8S3zu0cVDa5wlh9X2IV97JS5gRKfbzn
	W6SL1L3jBGZhTE2tgTUPbhmRFSwLF6t3w/KjqUytSgea35t7P933vRKeqmczow5/EAlRifqBjfB
	wh1IoFBmpL5rdLyiwVbX1LGnKftxQXmJDkqbue19NPsOTJ0DR8PXW1A23VNyvRGNdsjSWV2fsnO
	W4mfGJ9IO6dXIEMnKGxxbG17cDk/PekAM2Lxldp77SXcj4uEI88nXKcJgVZb/yGs=
X-Received: by 2002:a05:620a:488f:b0:949:74d8:470e with SMTP id af79cd13be357-94a8268864emr1396078585a.5.1796634511067;
        Mon, 07 Dec 2026 01:08:31 -0800 (PST)
X-Received: by 2002:a05:620a:488f:b0:949:74d8:470e with SMTP id af79cd13be357-94a8268864emr1396075085a.5.1796634510391;
        Mon, 07 Dec 2026 01:08:30 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm258561105e9.0.2026.12.07.01.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:29 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:12 +0100
Subject: [PATCH nf-next v4 3/8] net: ip6_tunnel: add IPv4 over IPv6
 flowtable tunnel offload
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-3-7c5cfc0eb94d@oss.qualcomm.com>
References: <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
In-Reply-To: <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
        Phil Sutter <phil@nwl.cc>, "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
        Shuah Khan <shuah@kernel.org>
Cc: netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
        netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: 2Nwo1vmGMomTxau0coS3P4nKbItpKdmx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX6i3WFo9UEwAV
 yaF+YQfJg0PjO3i56VG6KPfxvr7GRt0Wcpu7T/NfYzyo1ZS1xjhKBj1u3nB7mx3M2CG387/VAKa
 aY9HlNw/VYoA7YjWi8zI+/N2a7YPpjvwqVjISpRkdcUSWIlp/GvwWGpwAHR5ZJYmoePA5jdeOsZ
 NYj+mkHpVPEq2LxD2/ku2SDEmeVToQrSf3rQRkTJpNOcI9N2r59BJZfTZBYM08h6SjZAXy5pEIJ
 +nWTlHrcs0yOA9YOstcjNTI5gCMJviI+vUnHYlgNSoXyp9Sw4FBUKnH4XZpKr56oYl+UyX56mpd
 w2KEYw9QuOkuXMQ8D97bqdaIn3SDD/iKo0TOoN35kLPWdjdgclDU1XPdbqur1Ee5yJhCyPmOpHi
 VWMBSv5gvadkglBGvCKh0ydu3wthSW5BjK+sfJxMqRAz2kLQTnX1lPPjVV45VvuXylbw2+dxTGr
 rfQm3I/mnY9urOiEuJA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16778f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=j_WIp6COnZI3mYKyEBAA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 2Nwo1vmGMomTxau0coS3P4nKbItpKdmx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXx6CYj1dDkIfd
 78riu5DzYwVpUekCX7ny2XDdWHPNZScWHqu0GzZWt7UVlTlo15l0d0AkG9klcPWb7uCO9Gy0G8y
 TU8YhdsC+o/wLlNbT4StI7GRKuA/+xQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070026

Allow ip6_tnl_fill_forward_path() to set the inner protocol for IPv4
packets (IPPROTO_IPIP) in addition to IPv6 (IPPROTO_IPV6), so that the
flowtable can offload IPv4-in-IPv6 tunnels.

Return -EOPNOTSUPP for any other ethertype, and when the tunnel is
configured for a specific inner protocol (t->parms.proto) that does not
match the inner packet protocol, so the fast path does not bypass the
check enforced by ipxip6_tnl_xmit() and ipxip6_rcv().

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/ipv6/ip6_tunnel.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index 64a184bca467..920eb231945a 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -1840,13 +1840,11 @@ static int ip6_tnl_fill_forward_path(struct net_device_path_ctx *ctx,
 				     struct net_device_path *path)
 {
 	struct ip6_tnl *t = netdev_priv(ctx->dev);
+	u8 tproto = READ_ONCE(t->parms.proto);
 	struct dst_entry *dst;
 	struct flowi6 fl6;
 	int err;
 
-	if (ctx->ether_type != cpu_to_be16(ETH_P_IPV6))
-		return -EOPNOTSUPP;
-
 	if (t->parms.flags & (IP6_TNL_F_USE_ORIG_TCLASS |
 			      IP6_TNL_F_USE_ORIG_FLOWLABEL |
 			      IP6_TNL_F_USE_ORIG_FWMARK))
@@ -1858,6 +1856,20 @@ static int ip6_tnl_fill_forward_path(struct net_device_path_ctx *ctx,
 	if (!(t->parms.flags & IP6_TNL_F_IGN_ENCAP_LIMIT))
 		return -EOPNOTSUPP;
 
+	switch (ctx->ether_type) {
+	case cpu_to_be16(ETH_P_IP):
+		path->tun.inner_proto = IPPROTO_IPIP;
+		break;
+	case cpu_to_be16(ETH_P_IPV6):
+		path->tun.inner_proto = IPPROTO_IPV6;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	if (tproto && tproto != path->tun.inner_proto)
+		return -EOPNOTSUPP;
+
 	memcpy(&fl6, &t->fl.u.ip6, sizeof(fl6));
 	fl6.flowi6_mark = t->parms.fwmark;
 	fl6.flowi6_proto = 0;
@@ -1867,7 +1879,6 @@ static int ip6_tnl_fill_forward_path(struct net_device_path_ctx *ctx,
 		path->type = DEV_PATH_TUN;
 		path->tun.src_v6 = fl6.saddr;
 		path->tun.dst_v6 = fl6.daddr;
-		path->tun.inner_proto = IPPROTO_IPV6;
 		path->tun.encap_proto = AF_INET6;
 		path->tun.dst = dst;
 		path->dev = ctx->dev;

-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634511;
	b=cVnCILYsJpBSXgpn5Q4NFIXiDLp5IsZkBgraOPl6UqvjZEMrksCAg7qOEK58yuoOnVke
	 w1ETlOxmVsxP1HfL47uX1sTCvqz5ajCdcFQonxp1h0HRhksQNT2klEhOvbGqe5abmVBS3
	 7PSSi/EXlrEtyBVYJNqAUal77eXfpL4B/zfkbk0xT6FZhnXlHb/zz7IlzQ/5myj2l7a8H
	 OvQwa2Aqr+n5O92Cf6xbBcvoiHgjFBTMK3jS4XlmlFyoN98mmJknTuZXWtW6D42OdXdwX
	 GAnsM8/w1sxQ8mhRXhVQPDapLgwOKBEmz6jeBsBuHJ0gyb7H2evosD/XEMgycwetL2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FtXBw7AKdyvusxzb5iazJOU9fj568ZzQ1I8/MvtfYK0=;
	b=YQbn+lUMvM3GwqideWDMppKZdAlzXqadlUn5+mvCM/zNJyVlTcTQaCp5S2eW6f2m1UKh
	 /wSVEb1cif+z/UWEU8i8OWAYZ0y40wB8HoAb9dmmNpkLTri7VXRo1rOvYLli+5wLJbnx6
	 cpVO2bYR90kJC+aQ3EVuPpzeScSlmUm2sBNRyNk9IP8Oi6r3M0neSRdyNqSn8FnnF1Zfk
	 aSYPVuXouAFB5R1lOT3Bu/dijJu4CzeSh0YkTaag2Su2DUUQExj8tYKEUbHw0Y1ZEAlIR
	 tDioibepKoy3o/BdSoWVEkGWOtfTX0zIYtNR7AfQpDEvy0h12sI1HhZJRBeJOXn3f3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCqpgXh5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="FdPV/3km";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4239E606A688
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 09:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4239E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCqpgXh5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FdPV/3km
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k5mZ3655907
	for <linux-kselftest@vger.kernel.org>; Mon, 7 Dec 2026 09:08:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FtXBw7AKdyvusxzb5iazJOU9fj568ZzQ1I8/MvtfYK0=; b=bCqpgXh5S8XeI2vi
	+nMxUCUgTEaOD1C3kE/wsQBvoqZd9RgSOkjaT97v8sqxOWm0ClIQkStxc0fir3bC
	1Kx7SBvnvq2QT0ha840FaOCtY5dO0yZoycbgDxO6wX7QTWtx57VzRUa67xVlZMlU
	3h5UQEyDmecmdFR/Nf+cIHA37AVaN8sOb7iNyGQooFDaLGOb+VC8jXGCrbQmrcOV
	85M1J75z3MwOld0YkkZP/XdDkd6bAEA9kLgq4bzB0dHIQkTVJqyJXopDogTEaoPX
	B8lYclrVnQh6rHuvkqUK4mqUMtBuRwFgbH8X4QF7xZLQKQdHRGD5zl6jrYyJu06l
	2FHllw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwxtbw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 09:08:30 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639e1so501559485a.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 01:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634509; x=1797239309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FtXBw7AKdyvusxzb5iazJOU9fj568ZzQ1I8/MvtfYK0=;
        b=FdPV/3km//xoazc81D6b+2J0XMHZVVJ5J2BO49rX4c8QbwlABw3aIgXE9dL0IWUJLm
         +9C8R7MwxWRYX3FG8PMbwf0Z3aqrI7IHf6l62Dd6vIxGvY+S5Bnvi74rqVVwtJ66bSWt
         L86RM9vxWVTMTnAHAO0TNmJzs6cp1kLcK1+LEu6is5W/FjIR2RycRIL/Gp0PejaEtaFl
         LewihvCXZUlhNzULcqqP6fuw8qKjKEr+PAlWSRPU31qDx3aKX8IlwSL3I7LegkifCk1c
         xgnBT+Fz98xV8XVHrjjkEQ1cMun+0FLvspS2ZivdbdpEp1kKZY91r7e+5unwv/IzX9Xt
         YVjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634509; x=1797239309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtXBw7AKdyvusxzb5iazJOU9fj568ZzQ1I8/MvtfYK0=;
        b=nGxJ9mELiRNsK7UdIIRJJr4vaC1EFbzr+eDxuD4361N0k3IU1fdHWWM5fKZaTkgTY/
         TrtgRio44ZPyxBkCytDjrFCgI98agt4zStiKdo5gQdL62taKhDKfwXGGNAgUWN2x5uEU
         1y+uK/7jzGcbEo/xYi2BaeC94dTs/E4MGwAS7JnniBcCCte+5h2gqF5CzuFHKTTcMGiw
         PPo3uUBh5oNgjNMcjd8YF4Bm1VtfNGp+mYNV39S3IZneV8ZvHP65No72F3Ic0ncmv+K7
         ajheaJdVx34qn2hfa2jI18tx2B+YdWRInl/7qQ81Z086XdBx/Hk9qQO2PA3+xLW/xN42
         RClg==
X-Forwarded-Encrypted: i=1; AL+hErFnEOznFFSHs5z5lU6ZfkGDLN1eO95yIWeK1JXfEg2+D3LoPLEUPWUYWh/RAW3Eolf1KOqLsPwz1AuDzd0uhyA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uN50F2LHhxaLm0DM/aN0XyLsk/giLhM6buM5L8KY5ET2WkoAo
	ra9PUNr84ibn9+RJG3BU5gqOJMK3t/RifC25WpGz7/UEtfGbLhjnImIkrAQ8xfTMg7/JHdECS6M
	objS98GHJ79E0kbjq7noPiAYC6Fk3FhUDxhbsEtej5gRo3OvDQrcFiMDs3BxJIdcpGuO78IG4em
	yJXfc=
X-Gm-Gg: AZFdTZf8v9Hv2/qLjbKjHeu8gNqHC0Hy4iytBYYbHlDZV/GNHqrBp2MBAjW3z73C4Dq
	ieS3YASnH0HwWgu/SSv9lCTDckoCwNTuFr/nU9hs8oMEdpwFU4rTKcLOmmdRGnFHtuZtOeZz40C
	ENC74XyWV5wNz1BwdrFfPH9kwNQDgIIq+RJgrNvbrrAd+ns7Hi9H2P0ffyu8Am45HUiPfLXmX5g
	sJviVVsrCvmfsQQIRjvsiEm9GiF282SMejRl6S6SBPjNRNJhEuhoA4X7eVCooJA8HmiYAl4JTb3
	3lON6TQwm9JRtx91HxQd/JrF3PrB3vH2NDtZFCpG7qoKHT2Pd+SSA/oEjhI3d7cu2u12whZ96u6
	lBKvTM7jJrQvI/RsxXtNHU5uj2Cmf/eSSQfe5py4pEw9JsWqsyeBB3/gM/xMyoVY=
X-Received: by 2002:a05:620a:3950:b0:949:70ec:7e7b with SMTP id af79cd13be357-94a82cd2aecmr1293846685a.34.1796634509398;
        Mon, 07 Dec 2026 01:08:29 -0800 (PST)
X-Received: by 2002:a05:620a:3950:b0:949:70ec:7e7b with SMTP id af79cd13be357-94a82cd2aecmr1293844485a.34.1796634508919;
        Mon, 07 Dec 2026 01:08:28 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm401767445e9.6.2026.12.07.01.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:27 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:11 +0100
Subject: [PATCH nf-next v4 2/8] net: netfilter: nf_flow_table: refactor MTU
 check for tunnel offload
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
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-2-7c5cfc0eb94d@oss.qualcomm.com>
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
X-Proofpoint-GUID: urgB8Si8RoRPI_uy8cRQ99JOdciVTe9q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXwB38gmocQn0h
 Ce5L5avqcmr8/8KhkeSzNKy1v+4RhEcnQvgG5CqAaMzT7LQctFRNZPVq8Gql1Ng+zp/MufNdZaW
 0mqxlAxWowH3oqCB4fMetOcdMFProWo=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b16778e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=9AI-LCzJV_BIknmlFlkA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX1UqMZjaqIJXj
 L2/AANMKZmTvxxcygJnzJjgfF6SQxL8UHx0PG45biEVl0kimYwcGRn1I12hjhZN8/EbPdSTBIjF
 sr+pr1svP2xymSEyQSBqyrmosElo411JEWZ6vkblHORJ7bZmiO4+2DaGnHzyl4SQIw+2Ay34fVE
 sVrWfDoTDvIpGHmhchoy3MbgMeGgRfGiHb5KrQxWEB5pPgbo0AMNtnv2suLwe760xZpVvu5Cp2G
 sxHMj4hyJB2UYDN09BUIi2SUkjdOO/heIYJNY8ytj0AQ6BKkS4ofsHXCX/OjooqrmnA7dOcMu6j
 YRV2unGQfwKWYDJnuWsePgrJJuPWsSxfpTF+RG2Gpz1bj2BebUO+8bGAKfM0kBxjbzYfhPE1wpi
 KXFhrqOSIGwWa8mIXTE3wJBHVn8MPjP5cwkSXUcmRys0lI2STfVKDHIjvxbBczwRUimRndDSHBK
 BSUUX4g2TEthPwP526w==
X-Proofpoint-ORIG-GUID: urgB8Si8RoRPI_uy8cRQ99JOdciVTe9q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Introduce nf_flow_offload_check_mtu() helper and use the encapsulated
protocol (tun.encap_proto) to compute the tunnel overhead instead of
relying on tun_num, so the correct inner header size (IPv4 vs IPv6) is
accounted for. Use it in both the IPv4 and IPv6 forward paths.
This is a preliminary patch to support IPv4 over IPv6 and SIT flowtable
tunnel offload.
Please note IPv4 over IPv6 and SIT tunnel flowtable offloading is not
enabled yet.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/netfilter/nf_flow_table_ip.c | 41 ++++++++++++++++++++++++++++------------
 1 file changed, 29 insertions(+), 12 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index c3415f9da3a4..98c1ec3f8f6d 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -472,6 +472,31 @@ nf_flow_offload_lookup(struct nf_flowtable_ctx *ctx,
 	return flow_offload_lookup(flow_table, &tuple);
 }
 
+static int nf_flow_offload_check_mtu(struct nf_flowtable_ctx *ctx,
+				     struct flow_offload *flow,
+				     enum flow_offload_tuple_dir dir,
+				     struct sk_buff *skb)
+{
+	unsigned int mtu;
+
+	mtu = flow->tuplehash[dir].tuple.mtu + ctx->offset;
+	switch (flow->tuplehash[!dir].tuple.tun.encap_proto) {
+	case AF_INET:
+		mtu -= sizeof(struct iphdr);
+		break;
+	case AF_INET6:
+		mtu -= sizeof(struct ipv6hdr);
+		break;
+	default:
+		break;
+	}
+
+	if (unlikely(nf_flow_exceeds_mtu(skb, mtu)))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 				   struct nf_flowtable *flow_table,
 				   struct flow_offload_tuple_rhash *tuplehash,
@@ -479,17 +504,13 @@ static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 {
 	enum flow_offload_tuple_dir dir;
 	struct flow_offload *flow;
-	unsigned int thoff, mtu;
+	unsigned int thoff;
 	struct iphdr *iph;
 
 	dir = tuplehash->tuple.dir;
 	flow = container_of(tuplehash, struct flow_offload, tuplehash[dir]);
 
-	mtu = flow->tuplehash[dir].tuple.mtu + ctx->offset;
-	if (flow->tuplehash[!dir].tuple.tun_num)
-		mtu -= sizeof(*iph);
-
-	if (unlikely(nf_flow_exceeds_mtu(skb, mtu)))
+	if (nf_flow_offload_check_mtu(ctx, flow, dir, skb))
 		return 0;
 
 	iph = (struct iphdr *)(skb_network_header(skb) + ctx->offset);
@@ -1108,17 +1129,13 @@ static int nf_flow_offload_ipv6_forward(struct nf_flowtable_ctx *ctx,
 {
 	enum flow_offload_tuple_dir dir;
 	struct flow_offload *flow;
-	unsigned int thoff, mtu;
 	struct ipv6hdr *ip6h;
+	unsigned int thoff;
 
 	dir = tuplehash->tuple.dir;
 	flow = container_of(tuplehash, struct flow_offload, tuplehash[dir]);
 
-	mtu = flow->tuplehash[dir].tuple.mtu + ctx->offset;
-	if (flow->tuplehash[!dir].tuple.tun_num)
-		mtu -= sizeof(*ip6h);
-
-	if (unlikely(nf_flow_exceeds_mtu(skb, mtu)))
+	if (nf_flow_offload_check_mtu(ctx, flow, dir, skb))
 		return 0;
 
 	ip6h = (struct ipv6hdr *)(skb_network_header(skb) + ctx->offset);

-- 
2.56.1


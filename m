Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634514;
	b=sUbuqKjd+dYSLYesqXoKPTmCyH3VX9A7HhoEX9ZEKZD17pqCKqoOQtHU9RF0u9HX4gsy
	 KYz3xnYhjvM44NvHsYxRuOF+b9Hveda8R78OAfr1sE+PSIeKEWcStA9MCR9tLnI3TWnMG
	 VrqNL+MG9HWIQ1qjrlNSbYCDqqsoUrnbxwfxVA3946gqvfEVhF3tWaQ9pURq3owDeH8DJ
	 5iqpR/PrpH23ts9ZCND496oUOE+L4b8r8byXtG2jWYWjPtVp8huS1ienZt9K96wj+Vnut
	 Nhp58h6Y3mqu/RsLPzFe1DiLKdLMlkpOT2V5Q9+gskz6M8d6IZppQc+4/vEPXxLco6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cNQXPEt4hS8eAXQYriHTsFiS3z2de8MrHs7eQjrI3fY=;
	b=XRnBiqpzwM3SBXtqP2iDHfmjXHUSJf7hB3d6wy7oDtSmZg1MHugB0paRipaVQR/4T4ej
	 9nvOA49PRyi7EU3v4ndhr+fQ/5Ue32NIoHnC2pJDFXVbLNGIAQfncY78P5LBOZ58aglGz
	 tYMWKodUjm2asuoiT2lTJ+BMg58llAcP6hwgH7DcuUnxQykiDyKwjEGLJkcAoZdqcA5H8
	 cirCPe8joqFELeZL+mC+oTN9eehLiU8PYzC/ptFkxYwz6G0zmAhopyXI/RaY+bCiJHDQP
	 PvN5TdDEmd5iaaBI6kd0dRyOEqhIVtjCynXz24mPdIzR5Fn9cYzTqdDQCeDs8sp5rQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FRjka9xy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h3WDKvAM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79953606A332
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 09:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79953606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FRjka9xy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h3WDKvAM
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B791PXa4066785
	for <linux-kselftest@vger.kernel.org>; Mon, 7 Dec 2026 09:08:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cNQXPEt4hS8eAXQYriHTsFiS3z2de8MrHs7eQjrI3fY=; b=FRjka9xynL+3+Lou
	N9kMIYeeAvwwlgY701Lp9f5XeWLvkJsLbZvETqb0ZlFm4N2yBe5kfrzaAh6mcCyX
	yM+5874nKO3E6ynPeB9SREio+UvZMijMKCa8gQsfBkWwV3VYDnTJLrAuaqJOr3Tb
	Vw7aq3aC9SfKf+QaUgmujfSJ4GpXi4CwyTfhA4j+Mc3ZSbSl1aMGqYNjSxcFZcYa
	HIW15OSBxCs0dmDvQPIPwgcbiaSrCrCB7zWPO/4xXXxWW219LcBt1AZCnDWns3yX
	iiPuxlYfXccAtI4tif5ZAxewchzk7tu1f92HL394MLbI8VtbRonC/3nDise2lfrp
	OiExfA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8g114-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 09:08:33 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so437261241.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 01:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634513; x=1797239313; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cNQXPEt4hS8eAXQYriHTsFiS3z2de8MrHs7eQjrI3fY=;
        b=h3WDKvAMIJHjC7LUHEMyjUIeqQfa+V88LRopsPY13L64eDHEBJYSi0StbloZktznIQ
         AilyEVFQSmFnxZRbztGakpzPbm0PUPJUi1k617iNOuwNoKzsiD8XG1WOB50aQwgqWtqf
         us/8YbDfaQHlizgOpXtpXF8E6g7oH4MJee6nUmTNTDqWDNSMGnrFCMMj2iTEfXdc3klx
         hpMduTVqnI5g9RPuYbCA6amO1j9QNAP+/7Y5HFJhx9hduJqz4trKQIe76p442VGrlZTK
         s+q/LoUP9MyO7JuZMCmoY4XY2v21R3U80Nvimv05tPPR4/pXFOxbeCpB7Jg4UP+M53Fg
         kMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634513; x=1797239313;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNQXPEt4hS8eAXQYriHTsFiS3z2de8MrHs7eQjrI3fY=;
        b=ZvaxVJ3cR9x+zqcrcl7R1Z44dmbsISLwMAwgQjmafS36v+UiQzQZjJeePKzcWg3Dzr
         g9wTRbjuW+UbKRVOcQsL2rViHh+vF5/gsH837WkYNz7PdCnNt1x1NdYklG700PNPyh3O
         +XLK0VC+647vYYED497GbmFYNsvQ9Ko1oU4KY+nSN9QiQhjLM3cz2FLOErFKo8k4J51d
         Lti5gmzu3KxvR0hEfXrSG0xPub1Fe1oNJP6DyEj9CepyzEBvbmlUSh/543Gn8NqvCpp9
         4jMSDU4cYX06Wz99U/EVvmt+UK/LPUlacnvzRhagfg+BPGdTSkGi5llfp30XYwMiD5KT
         Zbhg==
X-Forwarded-Encrypted: i=1; AL+hErF+Cj4U22YywO8emTTZDHQD7olRrgaLcylbsEgUZoR4Rx8+M2VlQA/dYkftIfFZEa0XShuwc87IDomVL4WTM/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwinOfLL77rMl3Wc2m+KBQOV0MHCu4RDMgXni0GXlG3TQDWvPz
	4kl704tZY+6bcoZI0fgh9vYZ7afmUndFhOHj6hkQpjMe3wOM0e0zlVu5fmWIFUPxRPdq4D+63yN
	r8gvJEKuEj2AgIjSTh/twMSghmqR5yIJZFgAqEXtu7nBp54PTn8Yti31GGY/ehiq23in/hNw=
X-Gm-Gg: AZFdTZfqSjmvHQ1UvvzlEdBhUKf0SP3snoDQLnU3Vc/Zl05ivtMYbytuM/6BtvSL9rI
	iEbE4BCXWLaF/kZnqfskIB18vG7C2uDLed+NX0SQzOSSHjmF/c2usLVKfmi5VNUCCoZ09Rd/vyT
	1nyJLHQcEJCUZBAvfBmrs6PCugdxnUCmtHSGmTYnFmXe9UyZHwRHMVrW6t/jPdI8Q76JP2Wa1No
	Dmj117DEwScoyPNOP3bYgdNhFlQfv4YEi1InBh6Q55mfkNTUyEfhqS/2+fCgTAvv0bykwf1DllR
	dW+b7ovf/48rb3XsGCuVafpUuSqr5arQ9I1mKQalSEUMtc11qgyiDmt0X1yfMapzXV1Gc7g7cgL
	vCiV23cvEYE7aqY8Dn71rJpzcV21VEThsMCo7Wd9YZ6MvqyPVTGr7ULQVfidjmi0=
X-Received: by 2002:a05:6102:6110:20b0:7db:177e:826a with SMTP id ada2fe7eead31-7db177e9995mr1809784137.15.1796634512653;
        Mon, 07 Dec 2026 01:08:32 -0800 (PST)
X-Received: by 2002:a05:6102:6110:20b0:7db:177e:826a with SMTP id ada2fe7eead31-7db177e9995mr1809762137.15.1796634512013;
        Mon, 07 Dec 2026 01:08:32 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e0bsm23892745f8f.38.2026.12.07.01.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:31 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:13 +0100
Subject: [PATCH nf-next v4 4/8] net: netfilter: nf_flow_table: use tunnel
 encap proto for route lookup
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
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-4-7c5cfc0eb94d@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX9LCOZo0GQ5do
 nofMacVvGZI2ukV/7tCogn3yc+NGIsyA8tnOGvD8tuS10T5FPI0e1zwOlkzx+u4H/XHR8z/GKco
 RevEemPa2Luldv0w4JpQ5FXXSOEh0m4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXwY1CKLyuOTmZ
 5pkWgoRCH6GzvYwhJoDnLZSyWJ+sL55oJeEgzK2a/Ky1j8RR8tcUkRNv/ij8rT9R1LymxG4YBZa
 7uoZRK8xp/8JYcIOLe5ZJdpdBDoEdYFV+SY2EITFN8haHDWwdYLq0d2nvcmZgiw7UPr3WLdwkaa
 HhZng0+PQHgPOkhQ9cQ1kCXsuImikTFW12jESmzecH117ghCRtP3FU0ElHNfVg7knS39AMNg1yX
 Zp4AJ8rC3k6orTEUc/CfAnPlJPL+jmJEgiBC2Y+tPL9Lp1nkcTdqwEoz3tDX9vgYQrjMvm1fcHI
 ADxPUgROROoeh0CvDF4OXCqXcrZ/gyCHrlSn95qF2dfGHsZBddXBsKX3swUGbsqS/v8UoqQ8Tjg
 ST6eqvmMGf6DsTr7wGVhay1c0wX0pGrq2sVQxGzyLMc5TO6ZhBQEMeia2dZ/v0Zi4ZTJmHWYDlH
 IjWRNJykAJfxhz2DYzg==
X-Proofpoint-GUID: TDm9aMXBTP_Lm80nhZrDuqhO0TSj8kVf
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b167791 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=BwFUO5JFP4DfzLIXruUA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: TDm9aMXBTP_Lm80nhZrDuqhO0TSj8kVf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

For IP tunnels, resolve the MTU and the dst cookie against the tunnel's
inner IP protocol (tun.encap_proto) instead of the flow's l3proto, so
the correct header size and route cookie are used when the flow is
carried over a tunnel.
This is a preliminary patch to support IPv4 over IPv6 and SIT tunnel
flowtable offload.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/netfilter/nf_flow_table_core.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index d5652e45ee04..5a78c0c0a48a 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -76,9 +76,10 @@ struct flow_offload *flow_offload_alloc(struct nf_conn *ct)
 }
 EXPORT_SYMBOL_GPL(flow_offload_alloc);
 
-static u32 flow_offload_dst_cookie(struct flow_offload_tuple *flow_tuple)
+static u32 flow_offload_dst_cookie(struct flow_offload_tuple *flow_tuple,
+				   u8 l3_proto)
 {
-	if (flow_tuple->l3proto == NFPROTO_IPV6)
+	if (l3_proto == NFPROTO_IPV6)
 		return rt6_get_cookie(dst_rt6_info(flow_tuple->dst_cache));
 
 	return 0;
@@ -100,9 +101,15 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 {
 	struct flow_offload_tuple *flow_tuple = &flow->tuplehash[dir].tuple;
 	struct dst_entry *dst = nft_route_dst_fetch(route, dir);
+	u8 l3_proto = flow_tuple->l3proto;
 	int i, j = 0;
 
-	switch (flow_tuple->l3proto) {
+	if (route->tuple[!dir].in.tun.encap_proto) {
+		/* For IP tunnels we need to consider tunnel IP protocol. */
+		l3_proto = route->tuple[!dir].in.tun.encap_proto;
+	}
+
+	switch (l3_proto) {
 	case NFPROTO_IPV4:
 		flow_tuple->mtu = ip_dst_mtu_maybe_forward(dst, true);
 		break;
@@ -130,7 +137,7 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 		if (route->tuple[!dir].in.num_tuns) {
 			flow_tuple->dst_cache = dst;
 			flow_tuple->dst_cookie =
-				flow_offload_dst_cookie(flow_tuple);
+				flow_offload_dst_cookie(flow_tuple, l3_proto);
 		} else {
 			dst_release(dst);
 		}
@@ -144,7 +151,8 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 	case FLOW_OFFLOAD_XMIT_NEIGH:
 		flow_tuple->ifidx = route->tuple[dir].out.ifindex;
 		flow_tuple->dst_cache = dst;
-		flow_tuple->dst_cookie = flow_offload_dst_cookie(flow_tuple);
+		flow_tuple->dst_cookie = flow_offload_dst_cookie(flow_tuple,
+								 l3_proto);
 		break;
 	default:
 		WARN_ON_ONCE(1);

-- 
2.56.1


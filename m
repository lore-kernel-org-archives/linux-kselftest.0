Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634509;
	b=X7PS8iObOpMH01+rV0gopoX7FlWzY7tIvpkAA9vq3HbIu6dMbbHNEaoj/G0G/EtSNmNl
	 Y9vLjOkKgaKErPdXeIwBY9+1QJ14z50YlG1DBgeqmu7+Z3e3JGzmbRRRc9nRPpySzyGwp
	 IsPe1fIYbDxG+TWUNq1A7MN0YA15n809voIRAVM3TzGOpDX+OH2dG1lg+mWrSQ2R6adp5
	 xG8KzvRY0p5aN5gl5jdlagZGTFHSBVpz6auDo2K5JFdhVGp0bSkU0H0s6J9yNf4bi+zLf
	 A3Q6n11y9nLCmIrT5d/mbJ24+4WtwzKq1aR4YHA1+6Xid7wf8xCyrblA4GjJ6myQvvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lSO6nny0CdRBninp/z+LaklN65a98efCCXYMtXoGRgY=;
	b=hULjqE4l/yFPowcSKjfiN7D3JIwudfYSI4nwUTSGA9AY6zcCndwraBgoMswpeuMvje8X
	 k+vr2wxYzJ0c6t0JPclPuSxe/M7LwpYzrF8QloL2uojVWCLIsWzCfoNxaeEjn+Hp6pNVg
	 Fq/csuT0yNdS1C92NGVJxD1vWlr7fAz4CZ4JCPYae8b2dN/hahCTBRmC1wsnNR0JNwCfq
	 I59R9JCamDqlbyajTcnNSuKf5ONYEaU3d/zCfNboJFghrqiwBSnpkFY+EivE52MaweJyC
	 NTJbwlJyryQRO3CXXI4kXempNltNMExjiQySumL73r0L185Zair7f/mKGWvZm8KZrPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YM5WkU48;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cbaVRXE7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D4A606A332
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 09:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D4A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YM5WkU48;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cbaVRXE7
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k4BU2373801
	for <linux-kselftest@vger.kernel.org>; Mon, 7 Dec 2026 09:08:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lSO6nny0CdRBninp/z+LaklN65a98efCCXYMtXoGRgY=; b=YM5WkU48sTzYjA4Z
	faylI0JKWRIlPU2weqDNj1yqnkKFV2vd5MMaZXjLWS50LzSQORKzaclo6Vk+p96L
	0sU+1On0a6eHoxjEFA7APj8mzHXw+G0xYHWNwsIO10oT/aknP9Oh3Gxlsf/LC5Ed
	8Of4mTvuiYr24mbwckgFnl80VKPQrILyHqAfT1boM0e9IjYzVAskszlhrmDj4UK0
	4leVM9qgqyPeXWi/UTh8wDaVpZ+qJsAMGgzUdvbvf4ptbP8C983A1Oy6oeK2VSMA
	UyZ9RUycp6W0LwP4KhMcPVBsU2GqXvoW+H8QqMlp5QPvGeBlZI4xACtBNjxUvzKk
	lHLNKg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj6mxd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 09:08:28 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc01d48a1bso3160923137.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 01:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634507; x=1797239307; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSO6nny0CdRBninp/z+LaklN65a98efCCXYMtXoGRgY=;
        b=cbaVRXE774CjwFk7RvLuUPu5XvaOk8PePr2RcVE9wyGHq2NqVJdQLMHbZh9q4TAC0/
         1c5n5l5VLMWZNc5DAft8vwmx7QxRLHbLgtt/ZKZ6gh31eyMUnOh1daOtnPP64N42rHBS
         7cEUkMqPYtZIJvkbxHuZBuejwWxa2reZoNe3TCqLslXbi+xwATYT054yLo2jq752zlis
         z4oaPi1DiiXoOTaQmpQ0nBaIhAEgQs9OkY1n1IB++cd5ZbXRLWyXfFZxEpVrBiTFrxej
         yE+ENialJU6DEUaQAvsKkDz+9/ut1n3ZlK/jZa0QT8+tSQLFWBPhYKec0K+UuIUvjXwn
         y8SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634507; x=1797239307;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSO6nny0CdRBninp/z+LaklN65a98efCCXYMtXoGRgY=;
        b=lyhZ/XLWtU3nVZJM809CHO6IaStCWnG1WOLGtL9nuIhAQF213Kr1iv3zQGAqw+e0iP
         VTVMQMp1u2IGgujeIKn+epTRhGPKLn+3Xjj/8G4CKn8IznAUI8pJpL7mrKptx+ZRn6KM
         Msy/NRvWM0Ebl4EyZL8Mzhnas5sRuAvQgQuvkeJTY8/KQjsL7TnkwXATWZiXxDgwXv0u
         TzL/qLyndJHiCppxcGWOFvZ2+OF6wkpSLvmnWXn4Q1+JLPkQcey9rTIcBDOH1bojCGxN
         wQAYsgKni/9gEWy0Q0j2k2FBXKnej0IsTLoALeuXUGSUMyIuyyj36sbOpJg4sx/fCPuY
         dIlQ==
X-Forwarded-Encrypted: i=1; AL+hErGK3mX6ZuxLYzk0C/W1WIO0GwAH/2IM4SZ3+hREPV/LwpXC27H4vRzm1i7vqxlkF+IG0du+qyBMSt6GNJ0lZ+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQhqS+SsCXZO5fGKejGtRPN5RTsn4S9W/r4rwEqV6eFtzK452y
	5V6iJBwVw/8/kX4g+nv4vZ5rnp/smFybjDbFkPs2K0qpSCJq7T1qebaOs+4WrzpvqCbyQOLadlr
	ia9XIuK8pyxSo41fDGgwKXEODHVhbdb/LaUbxAQoyKcheWqk5iuZiRasBgDlYG7Fp6Q+OSGA=
X-Gm-Gg: AZFdTZcZwn9xVTM0hr2eqHDgqVTiaPOGcuerWQ+Tv35tqE5XM53b1VZGaAlG2+Zz75c
	BoX3uIr/INstD/lkcEL2kPmqyvvCWTrmlf38q/2LtxKLrOL4AajGVTysoRfo+uk80nocn0zWJax
	ntmn+wiMpSimiZmbaAZdev/6Ix48scmAspdrfD85aumojXNTHnJiBlqBhKKERgaGumuyPRoY/Iq
	2LPifqPO/bfRQG1SCLHK3EJY4+csaZkvEYn3dfaXJAXQ9LOUdVfD2LzMvishnuw0YQNPlSx5YTj
	PidgtiETLIQcITu9VxYhoEt7929tOhVvCfXAGlLHxETMK06RxDvjsTDyvzYdqzxiwpKFhtLCY+l
	Byz4GfRJZ+0qLKtcHDVWeq3K+xMLyqwhuofTG80uurSOrsTqegbgIG1F0Hs19KPk=
X-Received: by 2002:a05:6102:8695:10b0:7da:daa1:4725 with SMTP id ada2fe7eead31-7dadaa14d25mr5591041137.6.1796634507475;
        Mon, 07 Dec 2026 01:08:27 -0800 (PST)
X-Received: by 2002:a05:6102:8695:10b0:7da:daa1:4725 with SMTP id ada2fe7eead31-7dadaa14d25mr5591025137.6.1796634506968;
        Mon, 07 Dec 2026 01:08:26 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm24927377f8f.57.2026.12.07.01.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:26 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:10 +0100
Subject: [PATCH nf-next v4 1/8] net: netfilter: nf_flow_table: recognize
 IPv4/IPv6 in tunnel proto matching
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
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-1-7c5cfc0eb94d@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX+Icg38oimAB9
 Ukc5H0TZLCeoJeu8HsVSP0PnjlU2MyY+G5WZd/d5H0kRtlt6YaZuTtxl4zW1B6gPAAJbSrotmiz
 ij6dJSGTHo93AhVfjySelF5Xuozk9JU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX3LxUg3pRCw4Z
 tZNVsO32+lXtnX0bfXwecQrjFFw2Sr8vfxLQqN0FIs5Su/5hbadQm9+lsVyqETo6k3tUYzBh/3j
 hLxg7nRLNUWybHf+EaViYqm05qJirAFLm1pbjULPZfDY3SDFxaOaGSQBg7o2MhQjP9tNScIvhqN
 rylVXwY9QjXoq42/ImahpstCQAbhNdwaOhz8ia4e5uQ5xqKLZtj8yh07ZZfOxeDC3nuVGPrABZB
 RB6k/xpddSKuw+YCOq3duBIwOPgT2eX7Q0Bj+xEFIvj28I2Ov293Wae/+JMRRAOTRAFIQKPhSbk
 7wLL6zjSsHKd5XUJYpkF8kN7j3TcracN0S9iAVoy5V/hfzl41GjgjO21Vt9YClAKd7rarHYB+BO
 sWx1e6glITdLd5i8/fsljvRxA8m6iMyqWf+9WVcDcf8suMsqS9Siz+QAFpPDjzHpLtV05NXW3ri
 BoofuwqEedGEJt69rdQ==
X-Proofpoint-ORIG-GUID: 3U6-lv9P-o1yW8Mw5RUG3bRWof3xTrfy
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b16778c cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=m99eJ5p7w77CmUfuVTAA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: 3U6-lv9P-o1yW8Mw5RUG3bRWof3xTrfy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Allow the flowtable to parse IPv4-in-IPv6 and IPv6-in-IPv4 tunnels by
accepting both IPPROTO_IPIP and IPPROTO_IPV6 as the inner protocol when
walking the outer header in nf_flow_ip4_tunnel_proto() and
nf_flow_ip6_tunnel_proto(). This is a preliminary patch to support IPv4
over IPv6 and SIT tunnel flowtable offload.
Please note IPv4 over IPv6 and SIT tunnel flowtable offloading is not
enabled yet.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/netfilter/nf_flow_table_ip.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 78bba416dd5b..c3415f9da3a4 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -328,7 +328,7 @@ static bool nf_flow_ip4_tunnel_proto(struct nf_flowtable_ctx *ctx,
 	if (iph->ttl <= 1)
 		return false;
 
-	if (iph->protocol == IPPROTO_IPIP) {
+	if (iph->protocol == IPPROTO_IPIP || iph->protocol == IPPROTO_IPV6) {
 		ctx->tun.inner_proto = iph->protocol;
 		ctx->tun.hdr_size = size;
 		ctx->offset += ctx->tun.hdr_size;
@@ -353,7 +353,7 @@ static bool nf_flow_ip6_tunnel_proto(struct nf_flowtable_ctx *ctx,
 	if (ipv6_ext_hdr(ip6h->nexthdr))
 		return false;
 
-	if (ip6h->nexthdr == IPPROTO_IPV6) {
+	if (ip6h->nexthdr == IPPROTO_IPIP || ip6h->nexthdr == IPPROTO_IPV6) {
 		ctx->tun.inner_proto = ip6h->nexthdr;
 		ctx->tun.hdr_size = sizeof(*ip6h);
 		ctx->offset += ctx->tun.hdr_size;

-- 
2.56.1


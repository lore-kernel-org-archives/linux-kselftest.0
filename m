Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634508;
	b=i/NqbmLD7XwStksSdfbsZxOosF8MBl1uVnIKuC4lWG3Um/YRtYM9dbiS0vmYl3xTU2JO
	 +9zImKFA0ucLeYPhX7zorr1NxrF25pjzeIOXVMb8L2q0j/imVDii9VByxQPf9IcbBimsZ
	 tM4s7cpAO1sYkh+UXURn4fln1zFjwqoGT4w1eNQEG/DBhRiR3dw0IxK4nqnumhj7k6jra
	 oITiV9iSeETZIQpYYSeTU5uZty9xPckY3BPdisdvd1S7Jf8RpAe0aHnTQMrSI1+unkVYy
	 ZU9x9DyhwQ0+96/uKJkY7ryMj9q1rEghms3PkB1WOpov+ZeNdhbrKBl70FJp+38LLXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634508;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W0O6pXpZs470HeRAxuZFz3YeZR6fuHkCsaBynlFCaE8=;
	b=YYA85f96XP3nMe4mk3J3yscNFEIKWq8y6GWqgP5yAzF/9Pe6K1Z0wGauRcmO+0stOZWf
	 yhl/URYdKCpLJPLpCa3KlMeVi+5OECIjc0oneYoI8aArFV6dh7eh5RdYWitcvebqmuuWS
	 R41jHpyVXY1TFwV0NkBLKxbg+CJoF9ZcCkHR26H2zPrVN2dNtiGPg2O0Sew1Z3Va4Am9A
	 tJjElSyDwQ9iwAcEILJadXIQJK8meT7As5YZrvPZbzgCBlVwVtgdoGrn2LqhUVSYBj03l
	 czNqMGvKyhvCoOd3KmNwFFzB2qIQm8vW7qIEg0j/tjgZrkz7shnGauAD5DZv+T1AjGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wu1qBky6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPlMiTRG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AAD606A322
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 09:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59AAD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wu1qBky6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPlMiTRG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B791QIY4066796
	for <linux-kselftest@vger.kernel.org>; Mon, 7 Dec 2026 09:08:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=W0O6pXpZs470HeRAxuZFz3
	YeZR6fuHkCsaBynlFCaE8=; b=Wu1qBky6XhSp+OhUxXOnaGLGowzj+pVEtr5O0C
	Wm/3QL4Tjl4lLAL7DnqH26NicQerLs5y+CnFYoH7XqqAU7/7IENCEWlrCHHbRL/d
	NHNhxhFKuHDonnU06NOjVNXJ9uJlthZInL/0H6mkwmmhmNvgYEgSK/eay5ICrZoO
	f+CFsg4g2fPA/WY+eee8I/7dce6igKt8o0TyxUvzQoITw3R2VllJhuxicw3WEKs2
	+io59/XjNUrsJ6vaPpOOjAL2VPCuL0Th1JnEBedcLtOBgVQkeOfiPIbAVNGQSj9H
	D1ca89r94+HTGa0VZN82npJvzZd2G+HfPKeS+5B7Vu9jezpg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8g10k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 09:08:27 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d32175c486so408342137.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 01:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634506; x=1797239306; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W0O6pXpZs470HeRAxuZFz3YeZR6fuHkCsaBynlFCaE8=;
        b=bPlMiTRGOJ1to1v0TSNIwqzjvY4XCudgRVGgQamLzuEEtqnxezjY6oz72emARXAAhw
         EbAOVcE9htS3mJVLjFIJBtpE1Vkq0oDkR/+DI9Qdi8KZWteXXrCivAAbsiYq1fa3Crch
         ggAU09oKe8hdeJUFZEd0OVRotICXNHOrjY64TmUFwLoZG5cjhp2qDf54HyFIct2uIWoS
         zf+voa2C6kMxql5oehjcKFevibf/t84yxRckrXLrD3+TV5vwDAVk5vyzkQ7kqP7CS3ay
         OSatsWxgzlWSXu8sHvh8JxKEwN0qmFm7RCUVJwVRXE5YcLWoJBkuqaCWrYS2qGKEA7Ob
         yw8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634506; x=1797239306;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W0O6pXpZs470HeRAxuZFz3YeZR6fuHkCsaBynlFCaE8=;
        b=wJzJd1FmJqJ0N7W2nBdDLbPllcYBZLB+GWGLcLllOEgjJjn6pTuR/tykMcFzxq6Vsp
         Xaa9QepuEzAPmHjUzIHS0wYRoyIR1HSTbzOFJ+9SQBE3/YajGJz00ZFZrM6Pp8PXtRmr
         dccX3etrjAa0mLAjLZnFbcop6apqQ+wSQA61LOlN5D3+7ZDVzvPfrLzdkxNtgTkazkXL
         c5ZBURLaYnJtk6zk6o9Rb+pT2miGZMf2bG4tzarGC0X0awbofojeNU9nM3LVOIk75miB
         okUJw5Xe0roPa0RRQYC9w17us5yVfnLLCau9KdYRATLsAsGf+X9zqO1ADvr0Mj6qVSo6
         E3Dg==
X-Forwarded-Encrypted: i=1; AL+hErH1syKPMrTmzAkl4LdlsaSAw9D9lgZYBOwQCTCvspLzDpf/pSQ+uDJCfBbk09FfOaJkH//yuonb6kUUIKTHN7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSc9CJUc/t10x8mcWOvMREN9zmZKk88duEgXwKFxH+4q/in8mH
	H4kvYjQwPhMYToTy4+GdtLPODtSQCmxTfSDCuszM4NdN3Q4sKrcg9WlSZZHzKZNKh0D+ETbla2T
	qo1YlU7YK9yPznCqPZklsGjI1/S1Nt1zt0G68/TWFLhz/D1xoE555r/jhho+NEiIJJ8nrS+g=
X-Gm-Gg: AZFdTZdyxH0p6BOZrp+YajfrnGqkzvjkhzfGVYJypM85HbZwAi5M3XrEoJbuBJm1ulU
	AL4N8TPzzfVCrRgGDVFaQ0iqMR8bMt5FmrS8DSEhUkkcKF34KKbvQZ+cqhN6DvT8bJL6mCujMW6
	tdEnW3Taxyaj7x8tGumRXzQCmsEPBvPdavxpjl7bRotr3T1Hqi3MRcobl46pPrwgsuxmMM+9Rdy
	/czE7QxpR1x0RkNtV0pVDRNP9JBELyzvsEL84T854VtLPHnmuJ2n+3qnrd6LjcT3IpNbV0sntMw
	h9n+O9IiivHkEFF+r+hXaQUzwXaIIISmp8SxORfytrVASSqxcr6dqdGvwojSDdiLQhGmfxheE0f
	bOjs/aqMuzLKim1L7Sj2KC7Ld4k0cAVvUISpL5EOQ0ox3d26PzIe2l1/ToExq+NI=
X-Received: by 2002:a05:6102:2c14:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7daec8a2fd6mr8291159137.28.1796634506072;
        Mon, 07 Dec 2026 01:08:26 -0800 (PST)
X-Received: by 2002:a05:6102:2c14:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7daec8a2fd6mr8291131137.28.1796634505497;
        Mon, 07 Dec 2026 01:08:25 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm24129620f8f.10.2026.12.07.01.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:24 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH nf-next v4 0/8] Add IPv4 over IPv6 and SIT flowtable SW
 acceleration
Date: Mon, 07 Dec 2026 10:08:09 +0100
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43Oy27CMBCF4VexZp1BvhDnsup7VCzswQOWkjiN0
 wBCefeq2cCiFayP9P3nDjlMMWRoxR2msMQc0wCt2BcC6OyGU8B4hFaAltoqqRvkLl1m57uA+YK
 OKHQYRxtHzHFGNqYxVaXrWgYoBIxT4Hjd+E8YGIdwneFQCDjHPKfptmUXtc3vFRaFEq1TFZV7b
 thXHynn3de36yj1/Y5Sv/mLfphKqhemRolkSdeanC/J/2OaZ9O8MM3vT+lLltawOvIf5rquP/G
 2F0uAAQAA
X-Change-ID: 20261029-flowtable-sw-accel-ip6ip-sit-f3393772880e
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX+nsfBJksbLyp
 8h2JupipWF0Jya7N+bFmOyT4g+zmftScTJIh0BO4GwEqk7PFelX2xbUL1SMwYe4JArRD5tg1jwt
 3TEU+83hp4jdxcB5ve5TwdLXNpQMDJM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX7gzH+txHO6UM
 rrcs5Tm0xtM6D78pWsAdFm7k0zI2Dhho+YGFwqLVwAD88vyhV916lDvTZZLh6lU49xh52Gwrvf1
 XKtXM+qhj7bUrumnLgcOUAV4QsGRDv9Y2fpTnZh9zrJeXn7/lN9ZC+lQpDdidpkz2Jng2xYz2+r
 2sX2a5Kgugi7w9vQW+2Bjpai+bTwwmOefFuocGq7OujD4r0Q1YUyCKAmoHi0pvWHAjM2TaGLqRh
 RyOAwkqjEJFrMEh05wzlx7eudhTwShl/VrAj+8Yu8XWHo++4JKUIrER3rjt+H1+Zu37qeWsE5Mu
 udrRBoNu7xInGr35GmJ6YK7iZ9DhCsZhNuqNa76Io3nL5Bxj0JAE0ZMi1bceGCFw+1vWbHJX52m
 rtJZvjhNM4n0XrLMvluKkiaOSuUbzQWM7N88FsA4PdOR/jTrABe4eorHZHyGT3Dvq6o9z59T+32
 qB2R+3n0cpYTwU10mlA==
X-Proofpoint-GUID: Hgiq01Hwwch580hZ4jS4tIiHL6KWJEKB
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16778b cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0NjSq69fhTiTEQ34yAwA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: Hgiq01Hwwch580hZ4jS4tIiHL6KWJEKB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Similar to IPIP and IP6I6 tunnels, introduce sw acceleration for IPv4 over
IPv6 and SIT tunnels in the netfilter flowtable infrastructure.

---
Changes in v4:
- Rebase on top of nf-next main branch
- Link to v3: https://lore.kernel.org/r/20261103-flowtable-sw-accel-ip6ip-sit-v3-0-60b5f063f1df@oss.qualcomm.com

Changes in v3:
- Fix FLOW_OFFLOAD_XMIT_XFRM for IPv6 in IPv6 and SIT tunnels.
- Link to v2: https://lore.kernel.org/r/20261101-flowtable-sw-accel-ip6ip-sit-v2-0-c6c282cab5cb@oss.qualcomm.com

Changes in v2:
- Fix skb dst configuration in nf_flow_queue_xmit{4,6}().
- Rely on tunnel->sit_parm pointer in ipip6_tunnel_fill_forward_path().
- Link to v1: https://lore.kernel.org/r/20261029-flowtable-sw-accel-ip6ip-sit-v1-0-6a17c54f9fb7@oss.qualcomm.com

---
Lorenzo Bianconi (8):
      net: netfilter: nf_flow_table: recognize IPv4/IPv6 in tunnel proto matching
      net: netfilter: nf_flow_table: refactor MTU check for tunnel offload
      net: ip6_tunnel: add IPv4 over IPv6 flowtable tunnel offload
      net: netfilter: nf_flow_table: use tunnel encap proto for route lookup
      net: netfilter: add IPv4 over IPv6 tunnel flowtable acceleration
      selftests: netfilter: nft_flowtable.sh: add IPv4 over IPv6 flowtable selftest
      net: netfilter: add SIT tunnel flowtable acceleration
      selftests: netfilter: nft_flowtable.sh: add SIT flowtable selftest

 net/ipv6/ip6_tunnel.c                              |  19 ++-
 net/ipv6/sit.c                                     |  72 ++++++++++
 net/netfilter/nf_flow_table_core.c                 |  18 ++-
 net/netfilter/nf_flow_table_ip.c                   | 157 +++++++++++++++++----
 tools/testing/selftests/net/netfilter/config       |   1 +
 .../selftests/net/netfilter/nft_flowtable.sh       |  86 ++++++++++-
 6 files changed, 310 insertions(+), 43 deletions(-)
---
base-commit: 994089a3fa3882f27f4bed9fc5815ee7df502e88
change-id: 20261029-flowtable-sw-accel-ip6ip-sit-f3393772880e

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


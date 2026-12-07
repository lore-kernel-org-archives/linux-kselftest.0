Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634519;
	b=JNbwxq67LZrNT4JGEqSnXEZVYfLbVfr8rARuvHIPvyjv4BsYUClHiwBqxOUV+Kep8/hI
	 kXGiiKx1W1hTCzxMOhg1kKvjQdZQJLSQ8RuQxQyzual7cug5wR1kgo84L7eP2PJpdCNkr
	 IWbxg/0FWv/7DS07D/MjQb5kauT8KVVKoNeVWbr/wDXB/WBKi32XJDcbrJ0tsxitOlKnZ
	 LOoyRzI6VrMMmc5VhIGH/MftCrkcQcWXoGnpJVyJ91Q9LGxWQnKRXWzbGUbyRAEUxbtnL
	 sz9fCPm6zUKdJpZS/7ZM6bdUGKvC911KEOSNT4INrzRmeUG//gb4iwukomEetn7v4NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XvSnENUnxolCTNh2oF+ypk7EM+7dOWGKNZ9cKQkZm9g=;
	b=h2yo38w6/AMrC7CfVfHBD3yh8stuO7D3VkY9prIKuE0h4LsCxmR4Ul9U/ZC4fvLLItqQ
	 EKqNxpXJ5lE7XVWPgy4FjlBW46p0dWcHkvavNnxLpG+k567YWUqQIsl/A1KDy8KzPNwh7
	 oKisWhG7XaKriM/YyVhzFXGTttwaYPP83e4Tkql+nYZ6NruaT8fwMDc2iyLAXGeYwi2Yl
	 ElodDT6+k3+GGZOt/ON9zdd9FdmkP+UiyD5lECcYwNoyRJXD1WlnEmk3PBH+RRB9CkJpb
	 WLQ7exasPM4m50W4j3HEqaUFprx6T0Ws+m7gHPdArq5M6N7RO90LsuZTLqWDXxFP9Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ud9+gXhu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btWwX4Fy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0806A606A6A7
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 09:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0806A606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ud9+gXhu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btWwX4Fy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kRe1333821
	for <linux-kselftest@vger.kernel.org>; Mon, 7 Dec 2026 09:08:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XvSnENUnxolCTNh2oF+ypk7EM+7dOWGKNZ9cKQkZm9g=; b=Ud9+gXhudOBVy20O
	JfEoHKUzqA3TF4yqlqqwqvgaK0mY6eXU3m2czkNFFUTxLlIDoTRm8uzx5Um6lcky
	2aSmhhHU0ggI1DWezuoqqURYctO2KnynEkHOp/4qKAn+XWzyh5XmEsA5yRKxQKr6
	FxKZZMckVX3UKnjLvVGzFVtjKJ57nYFRz7oy+TX4OX3ZZg1UjVT0c9fOjm6n1uyS
	vmHTUQuMetZEYAhIQq6MxUuoocvYNmJenHpl4YEw1ojP/XQEHIEsKoG2bQ3x85DM
	APeJLwIGOVhx58XvG6ck1WiJxbbVqbkE02U9AX4tusWdzWKf7MSVZXtN1YWxHbgq
	29yOSA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9gquh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 09:08:37 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d32175c486so408366137.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 01:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634517; x=1797239317; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XvSnENUnxolCTNh2oF+ypk7EM+7dOWGKNZ9cKQkZm9g=;
        b=btWwX4FyeDS9Nq01wTaZOk3CPHwQv2RIUI5Dy1uEnMVJdfDBefg6C09OWaoREB2V8Q
         VX4ieG0GXozFjZW1a/7/oEv14gfxocuBN/IKGd58hGAunI9nEZdJzfGzdZ2kxhbMSzS/
         XI7ttfftNf7oT//nqLgJxG4eXL+dZLXyWtUK26TN7Xari5njiTvzcjzTkYSX61SOJaUi
         np7Ai3qLFrcnAbp+yf+LCPBc1yrJ63N/T3kxr3oeikRm1oGLxuTVpEjiBaS4/iZDO0jO
         Ni8uSa3Y6NqNRq8beQbhKFwrunnEQizGrWExvfiFcmChuc27rmePqVgkTxjtUfr4AaSJ
         cPfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634517; x=1797239317;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XvSnENUnxolCTNh2oF+ypk7EM+7dOWGKNZ9cKQkZm9g=;
        b=kYNrpiq/x8RZoFTw/xp/YwlCGmAcgHx3AnVe5QzqOq1CU3nCtOaelp708qgHPuL2pI
         qZKKeZzetZFLd7csB8dFweJ6rRkiKVELwUie0yC0VlLyBibIjlMD+RrGU3kpltC0DcPS
         j/z9bXFjVon0nMFxGh+hs0q4sF8CGfZrlwfbG3E2/dtDc4TrrhOauPeuYVjE1zSjROGD
         X28Oc51Q+uBhWz9ehMpRH92j6i3sol6w5PE3pUEKX6cNS4m0duqYHG2/W/W+0rtKE2cm
         rjY/2KQuRT0YkURp9/jMSB+hB5+QWTX4qmFgtCwc62IsNb1S/TS/V+c+Cr+i4sA7Uq1L
         nyCQ==
X-Forwarded-Encrypted: i=1; AL+hErEWwVhfu/ACtrFDXRDmhf5RYca9SH9wxe4ozq5T4TvVZUizzT2jCEWrwAIEjdx1r3T1drDbkB3ppeMQ0oG9Q/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRNiKXgSjcg/tgFnX3la94uPI042WnxwUThjNyYszH7gyn5g7K
	RrAxSWQ8cDuXAIAL7Uf5ihDs12iCEDViz9k3TDjj1iiW5axN0BSzZV9glAK148iDyzNNGWRAha6
	Hm2FG4GLyAezKqku2wYiuT5J0u2VStFvtzuJRWgK2Vw9KAyMvSIzu2FfacPVB1DWWsQbWjpk=
X-Gm-Gg: AZFdTZdUJL0KYZCuF13SjP/TfpxJGnqqSZTcl8MHfc3s2xf/LOcJOObZTHX61Me2m9F
	R/3OCShT3w8AzAp1dGAYoLehHDweoCoR5NsI0qI6dihiQ9MfBP9zBty7CWesTyUsW7LzKSAz/Ja
	M2PZoyxjw/m0XiRfFmuQThephXZ2Vae7IQbqhcz0lpsMYNgqiy8Z3pjdx8FawnIIk1btKiauxrA
	kqwXBsQ+CcVSto4Ju3HGzf33U8OU1h4CzIjWBe7RsXlyRWDR73wudw24fYtv5sAtxrjeRdSA6Sg
	gQXeunjCVgjdYfkHkB1nGK87szvS/Bd8aysxs7UUP14rYmU+r5RnGKcmAbZUYMOdomOq1N7Oc+g
	D9y9OZ+UEafnmL264iqL/qQT4aBhepXgYI1a0aAV2h/4hrmeeIvQjLKyc2ONnm9A=
X-Received: by 2002:a67:e115:0:b0:7cc:776:6c41 with SMTP id ada2fe7eead31-7daec85e887mr6596212137.22.1796634517126;
        Mon, 07 Dec 2026 01:08:37 -0800 (PST)
X-Received: by 2002:a67:e115:0:b0:7cc:776:6c41 with SMTP id ada2fe7eead31-7daec85e887mr6596202137.22.1796634516650;
        Mon, 07 Dec 2026 01:08:36 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm22398404f8f.20.2026.12.07.01.08.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:35 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:16 +0100
Subject: [PATCH nf-next v4 7/8] net: netfilter: add SIT tunnel flowtable
 acceleration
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
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-7-7c5cfc0eb94d@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX6CDCPvTXYbQj
 cxzKoVlL3YSEnioxZAO8PCx2aUV7tD6jpbu0n6dPJq2t0FIJl8zXNGRVZMDELUhB6biUdTY2Ph3
 cRQ9plbgmX2F7H88A7VgetQbND7e9qXujjHyBJEBaZKR1QqG7uzR18DD32WLbi7q/QXvZb4yw3u
 KqasGM5Ewej78XJ7rx6JYBMJdbjbBUt/15xjTA6nx8622OV+CsawPc9DlWUQdFcxqsObLesy8Qn
 SAgzvhZNXWWrDKbLyiHXKiqCqjJKiDwBJkdizugtnOM9PZOlsl2IH8HbbRV00a+nM9o1uLcoLSJ
 SaTxOf8d/A+QivHpY6o6RcpDNULKETDGkzcQmRKW6K7idXE84HoRGndQMC6mSEbGgwgiHo29rks
 wOu5BBc0bewwK1lj3MLnp6GtHuL2D1UEi1e/SfetB+jJEFtCpRGrWEoFUyxu6JFIOXZa8MOekAG
 BDE8NhaWEVIuf3wl5HQ==
X-Proofpoint-ORIG-GUID: JBx8LyJjWMQtGF3-BLSNZPH5cEcILLvZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX914G2XBJxqti
 DOUaoRiN0i/j2tQCZm/Vek68NQMBYN8CAGEb17hRBNkaP86z1Wx0pPi1ZQLIsreCCgvTymhFnik
 1LrinsGvHr+fXsx9fl3lnLMVjGLC1gE=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b167795 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=zZ2q_vh7tRSsUQjCfn8A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: JBx8LyJjWMQtGF3-BLSNZPH5cEcILLvZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Introduce sw flowtable acceleration for the TX/RX paths of
SIT tunnels, relying on the netfilter flowtable infrastructure.

Only plain SIT tunnels are offloaded: NBMA tunnels (ISATAP, 6to4, 6rd),
FOU/GUE encapsulation, inherited TOS, and packets whose inner protocol
does not match the configured SIT mode are rejected.  Tunnel parameters
are read from the RCU-protected snapshot and the outer route is resolved
in the tunnel netns using its fwmark, mirroring the slow path.

The feature can be tested with a forwarding scenario between two
NICs (eth0 and eth1), where a SIT tunnel is used to reach a remote
site via eth1 as the underlay device:

    ETH0 -- TUN0 <==> ETH1 -- [IP network] -- TUN1 (192.168.2.2)

[IP configuration]

6: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether 00:00:22:33:11:55 brd ff:ff:ff:ff:ff:ff
    inet6 2001:db8:1::2/64 scope global nodad
       valid_lft forever preferred_lft forever
7: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether 00:11:22:33:11:55 brd ff:ff:ff:ff:ff:ff
    inet 192.168.2.1/24 scope global eth1
       valid_lft forever preferred_lft forever
8: tun0@NONE: <POINTOPOINT,NOARP,UP,LOWER_UP> mtu 1480 qdisc noqueue state UNKNOWN group default qlen 1000
    link/sit 192.168.2.1 peer 192.168.2.2
    inet6 2001:db8:200::1/64 scope global nodad
       valid_lft forever preferred_lft forever

$ ip route show
192.168.2.0/24 dev eth1 proto kernel scope link src 192.168.2.1

$ ip -6 route show
2001:db8:1::/64 dev eth0 proto kernel metric 256 pref medium
2001:db8:200::/64 dev tun0 proto kernel metric 256 pref medium
default via 2001:db8:200::2 dev tun0 metric 1024 pref medium

$ nft list ruleset
table inet filter {
    flowtable ft {
        hook ingress priority filter
        devices = { eth0, eth1 }
    }

    chain forward {
        type filter hook forward priority filter; policy accept;
        meta l4proto { tcp, udp } flow add @ft
    }
}

When reproducing this scenario using veth interfaces, the following
results were observed:

- TCP stream received from SIT tunnel:
  - net-next (baseline):                ~118 Gbps
  - net-next + SIT flowtable support: ~148 Gbps

- TCP stream transmitted to SIT tunnel:
  - net-next (baseline):                ~131 Gbps
  - net-next + SIT flowtable support: ~147 Gbps

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/ipv6/sit.c                   | 72 ++++++++++++++++++++++++++++++++++++++++
 net/netfilter/nf_flow_table_ip.c | 22 ++++++++++--
 2 files changed, 92 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/sit.c b/net/ipv6/sit.c
index a7ec800216ad..9e6ef3b72cfc 100644
--- a/net/ipv6/sit.c
+++ b/net/ipv6/sit.c
@@ -1483,6 +1483,77 @@ ipip6_tunnel_ctl(struct net_device *dev, struct ip_tunnel_parm_kern *p,
 	}
 }
 
+static int ipip6_tunnel_fill_forward_path(struct net_device_path_ctx *ctx,
+					  struct net_device_path *path)
+{
+	struct ip_tunnel *tunnel = netdev_priv(ctx->dev);
+	const struct ip_tunnel_parm_kern *parms;
+	const struct iphdr *tiph;
+	struct flowi4 fl4;
+	struct rtable *rt;
+
+	/* NBMA tunnels (ISATAP, 6to4, 6rd) resolve the outer destination
+	 * per-packet from the inner IPv6 address; not offloadable.
+	 */
+	if (ctx->dev->priv_flags & IFF_ISATAP)
+		return -EOPNOTSUPP;
+
+	parms = rcu_dereference(tunnel->sit_parms);
+	tiph = &parms->iph;
+	if (!tiph->daddr)
+		return -EOPNOTSUPP;
+
+	if (tiph->tos & 0x1)
+		return -EOPNOTSUPP;
+
+	/* FOU/GUE encapsulation is handled in the slow path by
+	 * ip_tunnel_encap(); the fast path only pushes a plain
+	 * IPv4 header and would skip the UDP encapsulation.
+	 */
+	if (READ_ONCE(tunnel->encap.type) != TUNNEL_ENCAP_NONE)
+		return -EOPNOTSUPP;
+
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
+	if (parms->iph.protocol &&
+	    parms->iph.protocol != path->tun.inner_proto)
+		return -EOPNOTSUPP;
+
+	flowi4_init_output(&fl4, parms->link, READ_ONCE(tunnel->fwmark),
+			   tiph->tos & INET_DSCP_MASK, RT_SCOPE_UNIVERSE,
+			   path->tun.inner_proto, 0, tiph->daddr,
+			   tiph->saddr, 0, 0,
+			   sock_net_uid(tunnel->net, NULL));
+	rt = ip_route_output_key(tunnel->net, &fl4);
+	if (IS_ERR(rt))
+		return PTR_ERR(rt);
+
+	if (dst_xfrm(&rt->dst)) {
+		ip_rt_put(rt);
+		return -EOPNOTSUPP;
+	}
+
+	path->type = DEV_PATH_TUN;
+	path->tun.src_v4.s_addr = fl4.saddr;
+	path->tun.dst_v4.s_addr = tiph->daddr;
+	path->tun.encap_proto = AF_INET;
+	path->dev = ctx->dev;
+	path->tun.dst = &rt->dst;
+
+	ctx->dev = rt->dst.dev;
+
+	return 0;
+}
+
 static int
 ipip6_tunnel_siocdevprivate(struct net_device *dev, struct ifreq *ifr,
 			    void __user *data, int cmd)
@@ -1533,6 +1604,7 @@ static const struct net_device_ops ipip6_netdev_ops = {
 	.ndo_siocdevprivate = ipip6_tunnel_siocdevprivate,
 	.ndo_get_iflink = ipip6_get_iflink,
 	.ndo_tunnel_ctl = ipip6_tunnel_ctl,
+	.ndo_fill_forward_path = ipip6_tunnel_fill_forward_path,
 };
 
 static void ipip6_dev_free(struct net_device *dev)
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 50d8c95063d8..5be7e3726af4 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -158,6 +158,16 @@ struct nf_flowtable_ctx {
 	} tun;
 };
 
+static int nf_flow_tuple_ipv6(struct nf_flowtable_ctx *ctx,
+			      struct sk_buff *skb,
+			      struct flow_offload_tuple *tuple);
+
+static int
+nf_flow_offload_ipv6_forward(struct nf_flowtable_ctx *ctx,
+			     struct nf_flowtable *flow_table,
+			     struct flow_offload_tuple_rhash *tuplehash,
+			     struct sk_buff *skb);
+
 static void nf_flow_tuple_encap(struct nf_flowtable_ctx *ctx,
 				struct sk_buff *skb,
 				struct flow_offload_tuple *tuple)
@@ -466,8 +476,12 @@ nf_flow_offload_lookup(struct nf_flowtable_ctx *ctx,
 {
 	struct flow_offload_tuple tuple = {};
 
-	if (nf_flow_tuple_ip(ctx, skb, &tuple) < 0)
+	if (ctx->tun.inner_proto == IPPROTO_IPV6) {
+		if (nf_flow_tuple_ipv6(ctx, skb, &tuple) < 0)
+			return NULL;
+	} else if (nf_flow_tuple_ip(ctx, skb, &tuple) < 0) {
 		return NULL;
+	}
 
 	return flow_offload_lookup(flow_table, &tuple);
 }
@@ -969,7 +983,11 @@ nf_flow_offload_ip_hook(void *priv, struct sk_buff *skb,
 	if (!tuplehash)
 		return NF_ACCEPT;
 
-	ret = nf_flow_offload_forward(&ctx, flow_table, tuplehash, skb);
+	if (ctx.tun.inner_proto == IPPROTO_IPV6)
+		ret = nf_flow_offload_ipv6_forward(&ctx, flow_table, tuplehash,
+						   skb);
+	else
+		ret = nf_flow_offload_forward(&ctx, flow_table, tuplehash, skb);
 	if (ret < 0)
 		return NF_DROP;
 	else if (ret == 0)

-- 
2.56.1


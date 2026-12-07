Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634516;
	b=EybW53bhcamVinXrZyV+q1MQ5O2SVWcdWYRcuqrI+ttz9vqr4tTIC4idP3QCmedD5vED
	 xXo2eNo4VbPirpK6UhYO8JNfH0cSLIJ0R/XNQb0qzUm6diUSCs1EY2z38X6MuxGPzS2R/
	 +p5sowZIViKLiQ7A9ZG26y99yTvG3WsoE1hI0ZZnkk3UKkzQII4/OcPhEJoGkzTpgwvdW
	 9TMJNqE09rRFShXI/X8DvZcydv3mdtaYqPP+xEW4/YEw86sO6TUVV/BmIe4wb249acPr4
	 m7Ant9OgrnH+Ztmyi9vEuHPIhv6I85FBIce2YXoELZnpG4WAU/4TmV7fbz7rqBzncaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634516;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fibZhYPNrTq+Kvbgd2KC/HqtgjZoazZ5EUeyZiZvi9k=;
	b=J30zSPbmMSyb+pOXSbb1A+LUTcCg9trnzhddMXw8iPpTP5QgXhaV0Fou9Np6EvDs2vtf
	 iytf7X4kTlSqiufkbM08wlrh+QxhzNOgrrY1BdNP7hPWh7aVlzfVh0KCsXeThA8P9nx1y
	 QxdThYyoNnpHNFEm/MnYQ2LzVTsEkegy0Yj6EgiChBzrC0qrmhPGSZYRlkLxEi2TpziQE
	 HzoAOcTaA5k2fRegxxlUYlP+/HXig87gWuMHpMNKi5mejWT0WCbvwNrXU3rwUXiHJ9M6/
	 9yhKtKcL0jclk0uFRQLw0uxF/0Y8U7mB3VrXuDtBtpGOlEpHs69gStDeez8CoXxiPCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRWelxHk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKlOSbQW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE9D606A682
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 09:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE9D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRWelxHk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKlOSbQW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jxMi2933073
	for <linux-kselftest@vger.kernel.org>; Mon, 7 Dec 2026 09:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fibZhYPNrTq+Kvbgd2KC/HqtgjZoazZ5EUeyZiZvi9k=; b=jRWelxHka5Fi0i/i
	ZiT+hgJOa4fUNAKBlDJEzArPHxqbollhMe+5279LNPGcPYuhlrkWSXpq2UzxZfuH
	318DG3AruYBQig/of1Zo/txlzzdrSKAl5xXZYDiCANJ0PhLwUTu3zA2LEXQlJwhx
	hAN3wqpKEB/LVmUHqARi1OWaJj4wQ36pGiJt4oCJj77UAnXrfB049JtVRVyjRPxJ
	RHzou/PLdE7buxRnOCXbBu8nHmI5K3FRP6ulU1DmtYYBlTBpvVyjeoqKjLnpk49g
	qhDXUN/Bp4DWL+pBshEVlPacikKCSwui6KSJ3XvSxApI8+tyj21pBDzxu538pVMK
	AdTcAw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6rhp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 09:08:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a75bc3bf3so460349685a.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 01:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634514; x=1797239314; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fibZhYPNrTq+Kvbgd2KC/HqtgjZoazZ5EUeyZiZvi9k=;
        b=WKlOSbQWssol/qUN2MtHk/8yBZjZnfeUV9WfZodhcpAd92tX1gHIQ+r9qL6PY0g410
         ZqVS0p6c152XikTKM1sxRZc+f8LYZCfROw9rGRR2FeHZ8PIKWvkVz9Ydk/qEY4nybpCs
         yjVB0LlNL03TP8RgMcjYVm1095W8oIEvdXfPZf6+o1lsiaD8IxibHT+ycn7g4+nCLngv
         RO9/pTUe67M8WSWc/jwANv7eqYQY6hKMuPjOhcImJ/jQhvwpZQxYsgCax3sQW9BDNK19
         8qYhR0iPl+5d7WF9nXo18DhOAHhjER95/VH8EnKZHeYv/htpk4O7LFe6pXL/ADdEMg3m
         A/tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634514; x=1797239314;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fibZhYPNrTq+Kvbgd2KC/HqtgjZoazZ5EUeyZiZvi9k=;
        b=chGemNm38wTSWxatW0gCP9tZzTaMyXETQ3b2lgtZp+CnfjoxGlR5usMe7HnGV6FZF8
         ksMH76jgWNBUizqlWVf9+eVwOYv0updfKD3j18YNwZDrqvSHTahReOO0GnuIS8OY0Z2j
         EaglHx/R0kxlbslfS5IMYAwFwwJfzycqZ0yldPgGvetyqI/Zpgvxa1ag7dIwF+v5Cx+o
         ANrJr6HMrDXIVVM6Jsa5A1r3hvAQzUYaf8XYbqZSNTK1PFvhc5Ud3LW42MxIF91VVr3W
         nsGEBTYk0yLUZU5q0yA+whIPZbpKI3itbKpbQ43HMLoR8oom2TQblQ+s4LYnqpZnnwpm
         pZHA==
X-Forwarded-Encrypted: i=1; AL+hErG1mzsMMP/lIWdYNAnJqdLokUBUJ0rTkELJPiJ/IGcmAIG+taYCvxVMgFftVB8uUIDzyEkSZAUwxpt9m71Ae6s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/uz82mkzi4DOXJAdXS7Ff1Kgd52KHbLcU1FKmXsPN2mIg4MKE
	BuG2dS3Oz2OpRWXugOQRgrd8IIQ5SEib5kL8iIhvvZWs1RoHNuzNmfYZVpuU1oAJt4FCv67YX8w
	GwsG+wX53whTU+IPnFJKEOQQhxc831RcmMpo5iHQMJxnYQm8GNzcR12x0H+qLSUIJpMDr89I=
X-Gm-Gg: AZFdTZd7NZa3zhkKHPM25aRoj5P/tUWiJvI0yKt2D/KeCZ4Zuei1n+eYnv4tnA5T3Mg
	oY0ovmAYsJH2qHnYIETdmkO3aO60iDRQ4tHmTKOXFjEw5ZBctZUjZcFetJCrlU6NtXPTVZ/Ow9K
	Cj0siwYa+diSTlaq2UTg8kl9lCy+TFuQ6xJf+F+/VTs9+vt61shd4o5CLrZwUbhAeI1IFhInYpV
	rlZT9vKMtsZFD9dJhtUUhaBeARKkRtASZWIz8ES6I4isADE69cEEPUjoBRy1/pDZHJ7r3pRKPMq
	09jtbSCXR36P7bOemKnarVEAt9F30bBwI4MKMEJyjRHQEr9t6Sq2EZB+Roc235FclVvMoTB/NY/
	U5bFqOHw4iyGrM1sq4QlDztKS8ek6rjSDzkbvKOfsk1SwsBD1hrKAZjdLK96iSEU=
X-Received: by 2002:a05:620a:1a21:b0:94a:7b5d:a288 with SMTP id af79cd13be357-94a827cceb3mr1510256585a.32.1796634514162;
        Mon, 07 Dec 2026 01:08:34 -0800 (PST)
X-Received: by 2002:a05:620a:1a21:b0:94a:7b5d:a288 with SMTP id af79cd13be357-94a827cceb3mr1510253585a.32.1796634513567;
        Mon, 07 Dec 2026 01:08:33 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm278431705e9.5.2026.12.07.01.08.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:32 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:14 +0100
Subject: [PATCH nf-next v4 5/8] net: netfilter: add IPv4 over IPv6 tunnel
 flowtable acceleration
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
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-5-7c5cfc0eb94d@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXz/aIcQRR1v1s
 DkdxqppCRBRXCagr8OpJqM9FN21eeM/jrpXIzBq5YzP8UkD66wtUrOehpXBwHIeUsdzlprRmlJP
 lSszy+gWaaaOP28BCaGPm889000BOCc=
X-Proofpoint-ORIG-GUID: 1MJTQKSRM4wEk51ISbG10RWQux4VnI4V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX1XWW3ipf7OGx
 9zutXIMU0yzAnwBzFgA1/ukjehkkouUaWZQCnJnwmFVjKgMI/CKohSjFqNuDCsIpkF2iNMi46RQ
 PRvFM8y8mEgdkPyRVa2RvWawgZ3NUpjyw91p7zIpynmMO08JzQlWm3WCnhsKu/e7fQ3Thk5Ej9r
 UihwsXbfiUaR46zmArO/fwYtPgSK6wKhXxxoqFlAyN56Uvl3D8uD+auG+QrJXYiVr0riPD0zqx3
 ZV45GMwFfgZa+Rt8XV7NtNZW9jVfX4LOHshbAY01QHxUjukWPMD5gYwtOERD5bW/76yuCDl2kjS
 i+csvUx6PGB7aJEhgcY42RPUCZQgcPCEcFTud0qTU2Y/8CFdEeFLAwYezLzRhxoTY2QtsptOmQu
 rbeVlvF202j5xF9DNo+qUj7eiH+zKrA7+VXJ9huSCwLUTUSL+gIXwoWHT6e73UEYYWE8k01iW40
 Xu57+yjciCrSmfi3TjA==
X-Proofpoint-GUID: 1MJTQKSRM4wEk51ISbG10RWQux4VnI4V
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b167792 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=D7r3e7iHu4DLkCbRepYA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Introduce sw flowtable acceleration for the TX/RX paths of
IPv4 over IPv6 tunnels, relying on the netfilter flowtable
infrastructure.
The feature can be tested with a forwarding scenario between two
NICs (eth0 and eth1), where an IPv4 over IPv6 tunnel is used to
reach a remote site via eth1 as the underlay device:

    ETH0 -- TUN0 <==> ETH1 -- [IP network] -- TUN1 (2001:db8:2::2)

[IP configuration]

6: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether 00:00:22:33:11:55 brd ff:ff:ff:ff:ff:ff
    inet 192.168.0.2/24 scope global eth0
       valid_lft forever preferred_lft forever
7: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether 00:11:22:33:11:55 brd ff:ff:ff:ff:ff:ff
    inet6 2001:db8:2::1/64 scope global nodad
       valid_lft forever preferred_lft forever
8: tun0@NONE: <POINTOPOINT,NOARP,UP,LOWER_UP> mtu 1480 qdisc noqueue state UNKNOWN group default qlen 1000
    link/tunnel6 2001:db8:2::1 peer 2001:db8:2::2 permaddr ce9c:2940:7dcc::
    inet 192.168.100.1/24 scope global tun0
       valid_lft forever preferred_lft forever

$ ip route show
default via 192.168.100.2 dev tun0
192.168.0.0/24 dev eth0 proto kernel scope link src 192.168.0.2
192.168.100.0/24 dev tun0 proto kernel scope link src 192.168.100.1

$ ip -6 route show
2001:db8:2::/64 dev eth1 proto kernel metric 256 pref medium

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

- TCP stream received from IPv4 over IPv6 tunnel:
  - net-next (baseline):                ~126 Gbps
  - net-next + IP4IP6 flowtable support: ~138 Gbps

- TCP stream transmitted to IPv4 over IPv6 tunnel:
  - net-next (baseline):                ~127 Gbps
  - net-next + IP4IP6 flowtable support: ~140 Gbps

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/netfilter/nf_flow_table_ip.c | 90 +++++++++++++++++++++++++++++++++-------
 1 file changed, 76 insertions(+), 14 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 98c1ec3f8f6d..50d8c95063d8 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -856,7 +856,8 @@ static unsigned int nf_flow_queue_xmit(struct net *net, struct sk_buff *skb,
 	return NF_STOLEN;
 }
 
-static int nf_flow_queue_xmit4(struct sk_buff *skb,
+static int nf_flow_queue_xmit4(struct nf_flowtable_ctx *ctx,
+			       struct sk_buff *skb,
 			       struct flow_offload_tuple_rhash *tuplehash,
 			       const struct nf_hook_state *state)
 {
@@ -869,6 +870,16 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
 	struct rtable *rt;
 
 	if (unlikely(tuplehash->tuple.xmit_type == FLOW_OFFLOAD_XMIT_XFRM)) {
+		if (tuplehash->tuple.l3proto == AF_INET6) {
+			struct rt6_info *rt6;
+
+			rt6 = dst_rt6_info(tuplehash->tuple.dst_cache);
+			memset(skb->cb, 0, sizeof(struct inet6_skb_parm));
+			IP6CB(skb)->iif = skb->dev->ifindex;
+			IP6CB(skb)->flags = IP6SKB_FORWARDED;
+			return nf_flow_xmit_xfrm(skb, state, &rt6->dst);
+		}
+
 		rt = dst_rtable(tuplehash->tuple.dst_cache);
 		memset(skb->cb, 0, sizeof(struct inet_skb_parm));
 		IPCB(skb)->iif = skb->dev->ifindex;
@@ -886,22 +897,38 @@ static int nf_flow_queue_xmit4(struct sk_buff *skb,
 		return NF_DROP;
 
 	switch (tuplehash->tuple.xmit_type) {
-	case FLOW_OFFLOAD_XMIT_NEIGH:
-		rt = dst_rtable(tuplehash->tuple.dst_cache);
+	case FLOW_OFFLOAD_XMIT_NEIGH: {
+		struct dst_entry *dst;
+
 		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.ifidx);
 		if (!xmit.outdev) {
 			flow_offload_teardown(flow);
 			return NF_DROP;
 		}
-		neigh = ip_neigh_gw4(rt->dst.dev, rt_nexthop(rt, ip_addr->ip));
+		if (other_tuple->tun.encap_proto ?
+		    other_tuple->tun.encap_proto == AF_INET6 :
+		    ctx->tun.inner_proto == IPPROTO_IPV6) {
+			struct rt6_info *rt6;
+
+			rt6 = dst_rt6_info(tuplehash->tuple.dst_cache);
+			neigh = ip_neigh_gw6(rt6->dst.dev,
+					     rt6_nexthop(rt6, &ip_addr->in6));
+			dst = &rt6->dst;
+		} else {
+			rt = dst_rtable(tuplehash->tuple.dst_cache);
+			neigh = ip_neigh_gw4(rt->dst.dev,
+					     rt_nexthop(rt, ip_addr->ip));
+			dst = &rt->dst;
+		}
 		if (IS_ERR(neigh)) {
 			flow_offload_teardown(flow);
 			return NF_DROP;
 		}
 		xmit.dest = neigh->ha;
 		skb_dst_drop(skb);
-		skb_dst_set_noref(skb, &rt->dst);
+		skb_dst_set_noref(skb, dst);
 		break;
+	}
 	case FLOW_OFFLOAD_XMIT_DIRECT:
 		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
 		if (!xmit.outdev) {
@@ -948,7 +975,7 @@ nf_flow_offload_ip_hook(void *priv, struct sk_buff *skb,
 	else if (ret == 0)
 		return NF_ACCEPT;
 
-	return nf_flow_queue_xmit4(skb, tuplehash, state);
+	return nf_flow_queue_xmit4(&ctx, skb, tuplehash, state);
 }
 EXPORT_SYMBOL_GPL(nf_flow_offload_ip_hook);
 
@@ -1175,13 +1202,18 @@ nf_flow_offload_ipv6_lookup(struct nf_flowtable_ctx *ctx,
 {
 	struct flow_offload_tuple tuple = {};
 
-	if (nf_flow_tuple_ipv6(ctx, skb, &tuple) < 0)
+	if (ctx->tun.inner_proto == IPPROTO_IPIP) {
+		if (nf_flow_tuple_ip(ctx, skb, &tuple) < 0)
+			return NULL;
+	} else if (nf_flow_tuple_ipv6(ctx, skb, &tuple) < 0) {
 		return NULL;
+	}
 
 	return flow_offload_lookup(flow_table, &tuple);
 }
 
-static int nf_flow_queue_xmit6(struct sk_buff *skb,
+static int nf_flow_queue_xmit6(struct nf_flowtable_ctx *ctx,
+			       struct sk_buff *skb,
 			       struct flow_offload_tuple_rhash *tuplehash,
 			       const struct nf_hook_state *state)
 {
@@ -1194,6 +1226,16 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
 	struct rt6_info *rt;
 
 	if (unlikely(tuplehash->tuple.xmit_type == FLOW_OFFLOAD_XMIT_XFRM)) {
+		if (tuplehash->tuple.l3proto == AF_INET) {
+			struct rtable *rt4;
+
+			rt4 = dst_rtable(tuplehash->tuple.dst_cache);
+			memset(skb->cb, 0, sizeof(struct inet_skb_parm));
+			IPCB(skb)->iif = skb->dev->ifindex;
+			IPCB(skb)->flags = IPSKB_FORWARDED;
+			return nf_flow_xmit_xfrm(skb, state, &rt4->dst);
+		}
+
 		rt = dst_rt6_info(tuplehash->tuple.dst_cache);
 		memset(skb->cb, 0, sizeof(struct inet6_skb_parm));
 		IP6CB(skb)->iif = skb->dev->ifindex;
@@ -1211,22 +1253,38 @@ static int nf_flow_queue_xmit6(struct sk_buff *skb,
 		return NF_DROP;
 
 	switch (tuplehash->tuple.xmit_type) {
-	case FLOW_OFFLOAD_XMIT_NEIGH:
-		rt = dst_rt6_info(tuplehash->tuple.dst_cache);
+	case FLOW_OFFLOAD_XMIT_NEIGH: {
+		struct dst_entry *dst;
+
 		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.ifidx);
 		if (!xmit.outdev) {
 			flow_offload_teardown(flow);
 			return NF_DROP;
 		}
-		neigh = ip_neigh_gw6(rt->dst.dev, rt6_nexthop(rt, &ip_addr->in6));
+		if (other_tuple->tun.encap_proto ?
+		    other_tuple->tun.encap_proto == AF_INET :
+		    ctx->tun.inner_proto == IPPROTO_IPIP) {
+			struct rtable *rt4;
+
+			rt4 = dst_rtable(tuplehash->tuple.dst_cache);
+			neigh = ip_neigh_gw4(rt4->dst.dev,
+					     rt_nexthop(rt4, ip_addr->ip));
+			dst = &rt4->dst;
+		} else {
+			rt = dst_rt6_info(tuplehash->tuple.dst_cache);
+			neigh = ip_neigh_gw6(rt->dst.dev,
+					     rt6_nexthop(rt, &ip_addr->in6));
+			dst = &rt->dst;
+		}
 		if (IS_ERR(neigh)) {
 			flow_offload_teardown(flow);
 			return NF_DROP;
 		}
 		xmit.dest = neigh->ha;
 		skb_dst_drop(skb);
-		skb_dst_set_noref(skb, &rt->dst);
+		skb_dst_set_noref(skb, dst);
 		break;
+	}
 	case FLOW_OFFLOAD_XMIT_DIRECT:
 		xmit.outdev = dev_get_by_index_rcu(state->net, tuplehash->tuple.out.ifidx);
 		if (!xmit.outdev) {
@@ -1267,12 +1325,16 @@ nf_flow_offload_ipv6_hook(void *priv, struct sk_buff *skb,
 	if (!tuplehash)
 		return NF_ACCEPT;
 
-	ret = nf_flow_offload_ipv6_forward(&ctx, flow_table, tuplehash, skb);
+	if (ctx.tun.inner_proto == IPPROTO_IPIP)
+		ret = nf_flow_offload_forward(&ctx, flow_table, tuplehash, skb);
+	else
+		ret = nf_flow_offload_ipv6_forward(&ctx, flow_table, tuplehash,
+						   skb);
 	if (ret < 0)
 		return NF_DROP;
 	else if (ret == 0)
 		return NF_ACCEPT;
 
-	return nf_flow_queue_xmit6(skb, tuplehash, state);
+	return nf_flow_queue_xmit6(&ctx, skb, tuplehash, state);
 }
 EXPORT_SYMBOL_GPL(nf_flow_offload_ipv6_hook);

-- 
2.56.1


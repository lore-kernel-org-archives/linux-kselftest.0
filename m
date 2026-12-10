Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934665;
	b=sNK52EH2Zhu4p97MPrM4KtSuYgTVsOSblqmH2tn9W9i+l1FTVQYvWCZJY7bSz7kBJc0O
	 u03iVi/hT2gOLt+bOvM6e1O2CgAIXYsRTKZ+RqqhGtkZkBQhO+EgQEMYX9fBy+vdwA70d
	 YMj5EDa8RRCG+2/kjF8UavkuvsX9vFjV+kQV0tRX05U5rUU0ymU10gBmN/zIfvTIkjrEt
	 VBEbp6xUdzKsNNCFlLwAWkCDF2NIWVqny3/BkJHolSSt6rkZp9wY74y7rcbA4bKFQeRc0
	 WHVcZm8keohEVOrcp7qm3UJVN8Qzrt53Bs9ZN4vrzo7eg7D/ZIlwnP+SRrKAiHWlqgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3oe+5I1KbEeirwUA+bl2ctaA2R+3F4aOEEgsaNQrCZQ=;
	b=AIjGwDMynU6X2dUfQFqXvVQ2bavOvpCBbxC+A7w1TSBYrm47soQ756M94EP5CFiykIPJ
	 seqC2w1sYt1OvzjZmjAHrJ9YF+1epkf48cue0CcfX4HaLVU9Yf2pOMr997few1GWARVvT
	 hMId5h//G4gEamWtQ2wutyi0OCisDzvF7LL6E0Bi2wOx3xrs5IB5ZjckgmbvYuUnKm8Ub
	 Fz5/V8HjJ7Y3eDsUtCCU1otQBPQL+i91VL/QlNO2TNthxSgc2oiI2Jt95exW2wFzEmZde
	 UHxH3aZmfMAd4belZn8cJqU4P8Qx2R0dF6R1L4YKKOmNs7zeA9UMHCwi9D2FMM5mupQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=EJuqlnFR;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84378606A33A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 20:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84378606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=EJuqlnFR
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so179611a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 12:31:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934664; x=1797539464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3oe+5I1KbEeirwUA+bl2ctaA2R+3F4aOEEgsaNQrCZQ=;
        b=EJuqlnFRQosaIiqYZzr0xYhqZ9ZUwGsha4Ylc3Ke14sxSbegVmgfzuVqnBSYv2BL+V
         EOXAF9a0v9+f3OHNr22Wv82RdbUtSNhQlHEti+puRtM3lCqaeqsTwBpdjPhydO2M9Wca
         CtAjLzCH4ZO+GYqmuNc/XMYbkh1R5SfcuFP7dTF8hzdMQ7+vzG/Jz6fzz46co0MdjtQo
         111r41nqjN6KDBCGuIBOKsjNNx9DXprSE1bEmZDW0VwPS1dkA6yuivbyNUZtWJI/1zjk
         hrxQMFP1ajojhJzqms6FVf/rEVjFdAA1iObWrBrIlYfaMulVHpcly16JbpTmL5yaNB4C
         avqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934664; x=1797539464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3oe+5I1KbEeirwUA+bl2ctaA2R+3F4aOEEgsaNQrCZQ=;
        b=zbIFg9O8+uqooGKd0IXFabQfpEZz5kl0SPVsEnq9HTH9YhD0rPEJqQDpgbGxZeLECv
         ANXOXTzjPb8v7zv1zoW/KjJdJncTppb4Cb+fuU3JLAoW6ItC6vCbB8gxOKYKMYtFf/Fe
         7RK3NCMeVH71YYM6MjWXGpo68zT15CxsJTGlfDWfFhUH2IuyenztvD2E69uCwv75Y5fJ
         TFuKBp5J5Zj+UX4N+Zbl0/CXNOXiMFkL8kWMz8gtM8nuvV8aIOwjtN6jf6C6fvfh6y1A
         M6oz+4wqy5MSZr3jTcaKNt3KUNOWQS1yFTVOEKWq3kOSfIFyT3nU01prvsDJB+XRTVdP
         OMwA==
X-Forwarded-Encrypted: i=1; AL+hErHT+LfAW1kgKk56xQczdsK9QhvqO4qv7NacITvAxN4CHQkHf9UbRxT1QylocA+S9AYDGOPs1H4H79lCkG71kPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHspUvuM3Mcm2nuFuisYilAZAs9X5i4j6kV/CZmlKLZyZjGBceJ
	DPhmTXkdxWcTTywoT6WL6j7FE1Cp0acr5orMfFaE3z3r/D5Nm7tuZZ1VlIYr+099nik=
X-Gm-Gg: AZFdTZd2qyyZT2rD1fD1nA32sWku7eoRzbZweVyNJzWmlw7q8gjoMBklkBoVl1grRi6
	0nzyLN8PHyTLOoiiDtqLM8sMmFSaEJf7Q6s9N4VdCoC6J5RDKM5XUAGcZkdIfutjcnWNjmC5Mcv
	F67AhNHirHknN8f1/AwV+WOI7yLVT/cC3KkOEJaJIRZBZKUZAFoJ2tT3hZo8w4lUmF4MKvjD4r6
	tCBmK10M43zk5fOiMYaCaT3SkJiEUvG4s/pD0u+9EYRpa0ieheTVMTYB9jODbEMo7RH/bqUucER
	JDfMf0dG2laPvTUo2HFt3yqZSgw7yRfEXVfAoN72qhs6PlURfFsO9iV+FCIs/djhUZxxMvGOLC6
	8fG/k9neOA8Y3/5S60UL+xI70DyX6MLTQz2LfYtIgBg0vHgXr9b4WFYhDNxqLpefoJ/AuznxMqe
	sSNi4eGj0C2AMKWqBRuTq9myrdd9yuXibpvX7BldHOSfFSz1Zfj41KpV9oELm5Lh3VGG/dP9BV9
	XQZAjCOT2wlIeZAExJtoIU5cUK/2hXTbkHcY7vVdjB733ksBL4tWZIJr3Uw2Cg1duzuF0vuvWrs
	PSWO3tS6Y3TtXtsWflTHDIP4dg+Oq4LwHBm/7omXwy8rmnw=
X-Received: by 2002:a05:6402:13d3:b0:6bc:df72:a55a with SMTP id 4fb4d7f45d1cf-6c16ed9866amr302050a12.42.1796934663869;
        Thu, 10 Dec 2026 12:31:03 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.31.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:31:03 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Keogh <dkeogh@amazon.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Nimrod Oren <noren@nvidia.com>,
	Alasdair McWilliam <alasdair@mcwilliam.dev>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Breno Leitao <leitao@debian.org>,
	=?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
	Danielle Ratson <danieller@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@cloudflare.com,
	nh-open-source@amazon.com,
	Stephen Hemminger <stephen@networkplumber.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	"Remy D. Farley" <one-d-wide@protonmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Roulin <aroulin@nvidia.com>,
	Anil Kaushik <anilkaushikwireless@gmail.com>,
	Demos Ra <demosthenes.ra@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Joe Damato <joe@dama.to>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Li RongQing <lirongqing@baidu.com>,
	Louis Scalbert <louis.scalbert@6wind.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	Matt Bobrowski <mattbobrowski@google.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Song Liu <song@kernel.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Wang Zhan <wang.zhan@smartx.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zhou Qiuyue <n0ps1edzz@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jeff Layton <jlayton@kernel.org>,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next v4 10/13] veth: add VETH_INFO_TX_EXTRA_HEADROOM
Date: Thu, 10 Dec 2026 20:30:13 +0000
Message-ID: <9d915100ffdd2dd6b5eebdedb1d4ba03382d8c7a.1796916434.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Packets that a namespace sends through a veth pair can be encapsulated
on another device, for example by a program at TC egress of the host
uplink. The veth device cannot see this, so the packets are reallocated
on the uplink.

Add VETH_INFO_TX_EXTRA_HEADROOM, so that the CNI plugin can set the
headroom for both devices when it creates the pair. It cannot be changed
later, like IFLA_NETKIT_HEADROOM.

Write the value to tx_extra_headroom of both devices before they are
registered, so no program at tcx egress is attached yet. Also keep it in
struct veth_priv to report it. The value is rounded up to the 4-byte
unit of tx_extra_headroom, and the rounded value is reported.

IFLA_NETKIT_HEADROOM, added by commit b9ed315d3c4c ("netkit: Allow for
configuring needed_{head,tail}room"), sets needed_headroom of a netkit
device. VETH_INFO_TX_EXTRA_HEADROOM sets tx_extra_headroom instead, so
it does not change the headroom of TCP or forwarded packets. It is a
uint and not a u16, as commit 374d345d9b5e ("netlink: add
variable-length / auto integers") recommends.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
The iproute2 patch for VETH_INFO_TX_EXTRA_HEADROOM will be posted after
this series is accepted.

v4:
- Write the value to tx_extra_headroom, and drop
  ndo_get_tx_extra_headroom (Willem). The patch no longer changes core
  code.
- Keep the value in struct veth_priv as a byte in units of 4 bytes
  (Willem).

v2:
- New patch, replaces IFLA_TX_EXTRA_HEADROOM for headers pushed on
  another device (Willem, Stephen).
---
 Documentation/networking/netdevices.rst |  6 ++++
 drivers/net/veth.c                      | 38 +++++++++++++++++++++++++
 include/uapi/linux/veth.h               |  1 +
 3 files changed, 45 insertions(+)

diff --git a/Documentation/networking/netdevices.rst b/Documentation/networking/netdevices.rst
index 2c886d5d4393..add02b23cce8 100644
--- a/Documentation/networking/netdevices.rst
+++ b/Documentation/networking/netdevices.rst
@@ -474,6 +474,7 @@ values, each rounded up to a multiple of 4 bytes:
 
 * the headroom that each program at tcx egress of the device declares,
   added up
+* ``VETH_INFO_TX_EXTRA_HEADROOM`` of a veth device
 
 The headroom of the tcx programs is limited so that the sum stays at
 most 512 bytes.
@@ -497,6 +498,11 @@ tail call targets, freplace programs and programs at tcx ingress are
 ignored. Loading a program whose tag is above 512 or does not parse fails
 with ``-EINVAL``. Loading a program with two tags fails with ``-EEXIST``.
 
+``VETH_INFO_TX_EXTRA_HEADROOM`` is for headers that are pushed on another
+device, for example at TC egress of the uplink. It is set for both
+devices of a veth pair when the pair is created. The kernel reports the
+value rounded up to a multiple of 4 bytes.
+
 NETDEV_INTERNAL symbol namespace
 ================================
 
diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 911da9893e82..627e948528e1 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -82,6 +82,7 @@ struct veth_priv {
 	struct bpf_prog		*_xdp_prog;
 	struct veth_rq		*rq;
 	unsigned int		requested_headroom;
+	u8			tx_extra_headroom; /* in units of 4 bytes */
 	netdevice_tracker	peer_tracker;
 };
 
@@ -1836,6 +1837,7 @@ static int veth_newlink(struct net_device *dev,
 	struct net *peer_net = rtnl_newlink_peer_net(params);
 	struct nlattr **data = params->data;
 	struct nlattr **tb = params->tb;
+	u8 tx_extra_headroom = 0;
 	int err;
 	struct net_device *peer;
 	struct veth_priv *priv;
@@ -1858,6 +1860,12 @@ static int veth_newlink(struct net_device *dev,
 		tbp = tb;
 	}
 
+	if (data && data[VETH_INFO_TX_EXTRA_HEADROOM]) {
+		u32 headroom = nla_get_uint(data[VETH_INFO_TX_EXTRA_HEADROOM]);
+
+		tx_extra_headroom = DIV_ROUND_UP(headroom, 4);
+	}
+
 	if (ifmp && tbp[IFLA_IFNAME]) {
 		nla_strscpy(ifname, tbp[IFLA_IFNAME], IFNAMSIZ);
 		name_assign_type = NET_NAME_USER;
@@ -1879,6 +1887,10 @@ static int veth_newlink(struct net_device *dev,
 
 	netif_inherit_tso_max(peer, dev);
 
+	priv = netdev_priv(peer);
+	priv->tx_extra_headroom = tx_extra_headroom;
+	peer->tx_extra_headroom = tx_extra_headroom;
+
 	err = veth_init_queues(peer, tbp);
 	if (err)
 		goto err_register_peer;
@@ -1912,6 +1924,10 @@ static int veth_newlink(struct net_device *dev,
 	else
 		snprintf(dev->name, IFNAMSIZ, DRV_NAME "%%d");
 
+	priv = netdev_priv(dev);
+	priv->tx_extra_headroom = tx_extra_headroom;
+	dev->tx_extra_headroom = tx_extra_headroom;
+
 	err = veth_init_queues(dev, tb);
 	if (err)
 		goto err_register_dev;
@@ -1976,9 +1992,29 @@ static void veth_dellink(struct net_device *dev, struct list_head *head)
 }
 
 static const struct nla_policy veth_policy[VETH_INFO_MAX + 1] = {
+	[VETH_INFO_UNSPEC]	= { .strict_start_type =
+				  VETH_INFO_TX_EXTRA_HEADROOM },
 	[VETH_INFO_PEER]	= { .len = sizeof(struct ifinfomsg) },
+	[VETH_INFO_TX_EXTRA_HEADROOM] =
+		NLA_POLICY_MAX(NLA_UINT, NETDEV_TX_EXTRA_HEADROOM_MAX),
 };
 
+static size_t veth_get_size(const struct net_device *dev)
+{
+	return nla_total_size(sizeof(u64)); /* VETH_INFO_TX_EXTRA_HEADROOM */
+}
+
+static int veth_fill_info(struct sk_buff *skb, const struct net_device *dev)
+{
+	const struct veth_priv *priv = netdev_priv(dev);
+
+	if (nla_put_uint(skb, VETH_INFO_TX_EXTRA_HEADROOM,
+			 priv->tx_extra_headroom * 4))
+		return -EMSGSIZE;
+
+	return 0;
+}
+
 static struct net *veth_get_link_net(const struct net_device *dev)
 {
 	struct veth_priv *priv = netdev_priv(dev);
@@ -2007,6 +2043,8 @@ static struct rtnl_link_ops veth_link_ops = {
 	.policy		= veth_policy,
 	.peer_type	= VETH_INFO_PEER,
 	.maxtype	= VETH_INFO_MAX,
+	.get_size	= veth_get_size,
+	.fill_info	= veth_fill_info,
 	.get_link_net	= veth_get_link_net,
 	.get_num_tx_queues	= veth_get_num_queues,
 	.get_num_rx_queues	= veth_get_num_queues,
diff --git a/include/uapi/linux/veth.h b/include/uapi/linux/veth.h
index 52b58e587e23..04cb408e5b3a 100644
--- a/include/uapi/linux/veth.h
+++ b/include/uapi/linux/veth.h
@@ -5,6 +5,7 @@
 enum {
 	VETH_INFO_UNSPEC,
 	VETH_INFO_PEER,
+	VETH_INFO_TX_EXTRA_HEADROOM,
 
 	__VETH_INFO_MAX
 #define VETH_INFO_MAX	(__VETH_INFO_MAX - 1)
-- 
2.56.0


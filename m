Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934668;
	b=WU54PNfktD4xY4yuoOna8wdEs0eXDm+TaKcHsoBX/Wn3KqxtAPV1y3GcyvpNTM1M1ivx
	 CE72EzIKZKBrAcQihUPQg7UwbcZKUR7lAbkVLZEEzEY68p6xFIstlhLAs8J7YO3d9+Yz3
	 LAkdLCT4+X97oaKKQGPmxnQttcPJ1gTaMecrW+63O455CGnFLU/jccMiqAW1SbHm052bH
	 Iy++AXlFavy1QDSwS9t3FCl877y3zvS3bDiqibue2PvMjUDkH8YicQWjC2BXlLaVyUZ0a
	 Z2WpMRHbJbJ4iZfSPOl3LcjZlqqT1exSaQY6AEFunlJkMh9cwS+40eFHQBt4OpfZ+Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uaTj/IgjFnkwmASVrKkLUw8romAE2cVY2R2st4Lr99E=;
	b=IS+/5v+6qnP3PcOOXPEcUecvm0R6jdZNR8nqb3RwA/xhhN5E3rFd0pa1c+9CEQ934+Hx
	 dzJauZ/2dYrsBi364dJMDKBI+m2mHB3TTOUDdmZ0FHI08gvrwOF9d7y8R44KITVUIisgZ
	 xkp5NX+gxKORpPMyMN0sswaL3kExR1a3ifGd3yk1pwGoqtNHC9XtX1nZ9MyG9eLzngZC5
	 kCTgItFI1cK99QFTUWp3ZKsijZTqaEBYS+3JUMC9j1Bl24BP/TzRh+x8J+j9iHNgboWFG
	 Wp04Vu2zxn5sccPkzZgt9kDPEUdSpRxlvauuqC/VoX1657bzTojsyeA3lnbEHcnW4Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=NXNs4b+e;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AB6606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 20:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AB6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=NXNs4b+e
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso165697a12.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 12:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934667; x=1797539467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uaTj/IgjFnkwmASVrKkLUw8romAE2cVY2R2st4Lr99E=;
        b=NXNs4b+etd4prQs9P883nveiwnw3cwv4T2Ewpjcb/PJV9nkldHKNGInyjelgpQ2aSS
         /hLb7/OK8J3gWh9x9pBxTPbcJJ8lhf9kpybY5lTUqWnAFDGnc/9IKUJR0BUs5tJVK0R8
         Semq3q1CbtCTDq4ou66PF8vy2/1wPynhI2o0+ZRziN5gUvxsssIjtU9MA/+zequISDps
         xpoXXW7kNgGB67sHd5JqZgsCtwFQJQy4gIx4Vp3hgARAP6mSL9KbHMO9AMbOCEKf4xSb
         H1FLIe67vBeTs6afF0TzjeWtBqybOBDexlJpQskuB1v6TktdWaYuPmtCrPdv2JQIzIGx
         O/tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934667; x=1797539467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uaTj/IgjFnkwmASVrKkLUw8romAE2cVY2R2st4Lr99E=;
        b=dWhhOusZBzFNbGerB3aSf7eue7T0LKHWK5/bTYvnwYE96wKXd9gOLB/INz7dubS1bo
         Ap0+5YHAEM8NapqqeuJsHeQ/zqtPJ/uOO2hEIAgJLx1CJ2d3Iyb2IHu+FXFZ9y5/CXjS
         zLhfATOQDRqW9g0Qph0qgUtsQ87xdR4pxBaRgNme/DPKYDieTWo9f6QNwEnaya09/mB3
         37QBGg1SK53QMxqWlkFuLvzWCj+VF44S5PBbd7Y/TdzJr2U8kBDNgR6whDaLUEq3D2vQ
         MzD0D7PNjCEG0Ako3FfBOZu7619ErRdOtD3bIiCEYsFE9/zBacvO4NvBzbxCh2ytc/04
         nhUA==
X-Forwarded-Encrypted: i=1; AL+hErHl2nP2x0qARIrDf7gMPoWMIkCbCp80LYak6Q3uqyVOHDsQlayWc6mPWfLVfkD0XN7dQ1u9DzCn/wumdOH4wzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTlbTimVJuwNSC3ccbaNV9M7B+rJCfKBZydxBVgPzsOFgIY37c
	nReEhS3nzsEUibmQ2/keE9wf9rOdzWt1qoohgvFHp//mNRAsTK8ZdSNa9apATZOsj2w=
X-Gm-Gg: AZFdTZcFS/7spEP6r6vnQzrcxfZfk8nU2ZWVlwi6UUvhSwlrOTnnzwFNCcn2nzQVoEs
	8Drj9NNr3zGHYteaeowkDOWNGx/xK8KIRruG7bPHhZ4J6tCsQaapEXX66REPCcTD7oRbq/J90e/
	6vQT7bs3DTfLauWHr0TR+DdPwKZMrjmTEOPVUg+YV4loOgJ7vhpnNfCDEXZxLj99LksBfmGqEEZ
	/jYurd9DCBP7QWKhPG8dExVBNRxVggEotIZHwnWXGNIN/ZCK/s/uFntpx5JLyJ9vHRlmIJOxFoM
	c8o3LK25N8oxz3B1t9p+tKScoEfri8BzDeV1dg0lUcCf1FaTzgpn+EDlu0GbqZodfRs7fe+l+3H
	KxNt72fi3QleN4q39/w09yQnUGD+Dy1wo/RyVIYVPMNV5yALmqYc1ATgGtdDMeZG98b3LO7BsCX
	fo4jOji4yuBWqi8Zp0bwWhPie+rl+wO58EhkWaIZWsEMYJBFIXBbWqzXEcF/J4ejqYxNm8A913r
	bw64rkrhRFQ4V/2OfgX8831jdG24rYAPO/eDDe5OVXaaC0TtJHabpjXE3WSs5HdlWZCOdtf1GP5
	5lmPHo/8Qm3Vi80nUBgEixkhrrSu5cmkUIjEPEC+cX9K/Yq89rS2jovaQlj4LMsjGBR6
X-Received: by 2002:a05:6402:c882:20b0:6ba:a79a:348 with SMTP id 4fb4d7f45d1cf-6c16d268e3dmr230773a12.28.1796934666708;
        Thu, 10 Dec 2026 12:31:06 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.31.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:31:06 -0800 (PST)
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
Subject: [PATCH net-next v4 11/13] netlink: specs: rt-link: add veth attributes
Date: Thu, 10 Dec 2026 20:30:14 +0000
Message-ID: <6d7e103a5f9818cb42c227a0317481ff3d43d3af.1796916434.git.tianyi@cloudflare.com>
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

Describe the veth attributes in rt-link.yaml, so that YNL can set and
read them. The next patch uses them to test VETH_INFO_TX_EXTRA_HEADROOM.

YNL includes linux/veth.h from the source tree with get_hdr_inc, which
needs the source header guard to differ from the installed one. Prefix
the guard with _UAPI, as commit 8066e388be48 ("net: add UAPI to the
header guard in various network headers") did for other network
headers. headers_install strips the prefix, so the installed header does
not change.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v3:
- Add the maximum of tx-extra-headroom (Sashiko).

v2:
- New patch.
---
 Documentation/netlink/specs/rt-link.yaml | 16 ++++++++++++++++
 include/uapi/linux/veth.h                |  4 ++--
 tools/net/ynl/Makefile.deps              |  3 ++-
 3 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/Documentation/netlink/specs/rt-link.yaml b/Documentation/netlink/specs/rt-link.yaml
index 81b58633911d..c7967a9b3cc6 100644
--- a/Documentation/netlink/specs/rt-link.yaml
+++ b/Documentation/netlink/specs/rt-link.yaml
@@ -2368,6 +2368,19 @@ attribute-sets:
         name: mode
         type: u8
         enum: ovpn-mode
+  -
+    name: linkinfo-veth-attrs
+    name-prefix: veth-info-
+    header: linux/veth.h
+    attributes:
+      -
+        name: peer
+        type: binary
+      -
+        name: tx-extra-headroom
+        type: uint
+        checks:
+          max: 512
 
 sub-messages:
   -
@@ -2427,6 +2440,9 @@ sub-messages:
       -
         value: ovpn
         attribute-set: linkinfo-ovpn-attrs
+      -
+        value: veth
+        attribute-set: linkinfo-veth-attrs
   -
     name: linkinfo-member-data-msg
     formats:
diff --git a/include/uapi/linux/veth.h b/include/uapi/linux/veth.h
index 04cb408e5b3a..d22a29b1bbb2 100644
--- a/include/uapi/linux/veth.h
+++ b/include/uapi/linux/veth.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef __NET_VETH_H_
-#define __NET_VETH_H_
+#ifndef _UAPI__NET_VETH_H_
+#define _UAPI__NET_VETH_H_
 
 enum {
 	VETH_INFO_UNSPEC,
diff --git a/tools/net/ynl/Makefile.deps b/tools/net/ynl/Makefile.deps
index f8850444d240..39abd83c014f 100644
--- a/tools/net/ynl/Makefile.deps
+++ b/tools/net/ynl/Makefile.deps
@@ -43,7 +43,8 @@ CFLAGS_psp:=$(call get_hdr_inc,_LINUX_PSP_H,psp.h)
 CFLAGS_rt-addr:=$(call get_hdr_inc,__LINUX_RTNETLINK_H,rtnetlink.h) \
 	$(call get_hdr_inc,__LINUX_IF_ADDR_H,if_addr.h)
 CFLAGS_rt-link:=$(call get_hdr_inc,__LINUX_RTNETLINK_H,rtnetlink.h) \
-	$(call get_hdr_inc,_LINUX_IF_LINK_H,if_link.h)
+	$(call get_hdr_inc,_LINUX_IF_LINK_H,if_link.h) \
+	$(call get_hdr_inc,__NET_VETH_H_,veth.h)
 CFLAGS_rt-neigh:=$(call get_hdr_inc,__LINUX_RTNETLINK_H,rtnetlink.h) \
 	$(call get_hdr_inc,__LINUX_NEIGHBOUR_H,neighbour.h)
 CFLAGS_rt-nexthop:=$(call get_hdr_inc,__LINUX_RTNETLINK_H,rtnetlink.h) \
-- 
2.56.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934677;
	b=PJ+dyMnIEcDn7pyA0Ns1abGGs5dOSgFmfiFAHJ0DP+Gbshc26ce/YJ7LNarDnwpXsUxb
	 AphaaSVEzmWI+By95lMOU+rb9FfD94Ljt/z80eYXIYVzCvQhKF2INmlTSYUI8rEbPWFl1
	 sFmXSw39tcwDUySSdL3YOEojClDpPC10/M/4Ouv8EV389O9/LTGuaDhRVStw03i+gSdHv
	 kVAX1hx3VrT7FkuXDbeaJJ8toRVDtbwarfdDw063sih38s4ZcOF63D29OvZGOLSPhCbkd
	 6qejR4ocBgWiAPg7GD3dc5fbicjIuKVQ+/INkuhNK9pz8Z2xyqJWagTSZAGcqRI5AGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tSsi4fo3flD8N1D53Ai75h3LvEDAqty5S1nlqmutWXI=;
	b=dM+WWtjrO88gteCdQeFfGXVdHyAY+R3ouLYpNt1FFH3nwc7fRSAigFoEBSZaTpFPOqZP
	 j/dMiEyy44zTY+CIMW5ttcQD4o49SoPdy5x6TsrHfwW9xQSrLpCWjUnWavQ0gemo01//8
	 AU35u/CUzvYVqYyH5kF0aJWb9Z/h+JWuqY8XB9VVv2DG0niNAUWicvlKuzxiNdKipBRdB
	 2RevlAeCZDjKHtnkmCi/c+vi54WlVglp4CxpeGKkcywpRFnAyjkTzvbp1SF/WZXj3iU2q
	 o65m5T22vMvm06oA7H9e7hFYhZWvkyUNLpCCuro67ysgK4sLC+tztQeHD1h9Kq+Dfdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=OjwGP0zH;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3377B606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 20:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3377B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=OjwGP0zH
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so159137a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 12:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934675; x=1797539475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSsi4fo3flD8N1D53Ai75h3LvEDAqty5S1nlqmutWXI=;
        b=OjwGP0zH3gc1DCEjYqGxEz+vzvxlzab09ao6mA/bwK+IVgzGpkteaKxLPZNbbhYksJ
         A8j79dyt20TEFZGKx8dQpuH3i2NccufpJvdss5i/4qDFOjq2YA+716IiNwvU2ZGQG4C2
         HBrE2K4Tu33kgE8pZoKtQOIa86uFOdFd320BT+Wrvjr59s8j5yt2h/sa/wnCd1puYfXT
         3zZ7PCtgTNVyj5XL29t2F55Jtap8EPwk5vqXnQyEdGXC/HDeT1SsgKENGfZ64XbixmQR
         PpJwzsXAv1qC/7KVXHr9OoEP7wEIG6vX5I3AJvQQ3fci3wde5p39e2NxhKnh1pf3PtvQ
         CEZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934675; x=1797539475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSsi4fo3flD8N1D53Ai75h3LvEDAqty5S1nlqmutWXI=;
        b=j5gObfp+jAeqHEDAYuqAS1DX6/Ou8DGNV+1lNkiywyohGJH/X6bThQ08kRX54bUq21
         PVGS3ZV8AkRvcQoZcGFP9tdZvK1UuLMzn0Zu2o7Jrs8j7npaxylGAp05RUghn34bg/gJ
         AU+kRFyv+ErXwBsO89jS4j6kcESHdxWr+O2kJhESKQO9yxtgZyt8gtylX8OLFZV9djxz
         YS3L1v0dNXyZgmhArJMpvLwqKUc6KE8sGp13HbT/qzyD2QIbfoFxch/yf+wFViF9kVYm
         6KTWOt8EHETRrquINsRJrpCnmIXk+b+x3NpD+zr2hs5bb+NKHWF0aZHGJjI297rnZ/hm
         ncYg==
X-Forwarded-Encrypted: i=1; AL+hErEYKZhxVLfKwNZf00v1eI6uAMWQYDQSrKjBiIZBlsa+CKn1addFqUErqW7CrYBJZgDeCvI1G5pIrqgXuIhllLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyBN/gUaR1KhQVNwnBkVurRWtBE2Idtd63uhxpLcLWFwZ5aA45
	oh0TkhYt8ZD38IF4tTfBP9ZXbiBMpq3DvVvKNSPmaSiy+/b1TzqDFxKKQw4yYAV8sT8=
X-Gm-Gg: AZFdTZe9YcKedVuMrXlfBbijtlbZF/qzBsXsI6rSoXzP8xIpk8uq9TpODLKc1q11WLG
	SzXoQEagq3blFO/LM5OE1tGLzaBT7rFlXfMwCIlegwKbDZXtlP3l9zN0PrVR/JbCND1v9OPohmU
	p/l78XaliHsdnZosCDsDkLwa832CQykZwgsqIiLsjDJ8Sy2lwstOlhgmczxQlInqMiR112aDBpd
	TBFPVga5KSvzIcDPfRoQmdZ5rxYdLg3zICm+/57euw9sMmeu7P8jAXk4QQbPDJ+ANF7af70s8Ti
	t4UT+pbSYvXXNC3d3wCgn+GcEjlZtbb5QZKDNxE86fQhlReS6ddQjsWTHle67IPpGOxMiFCpvYD
	duDF4v5EjuRTGIPspaNr/aq7nCuyJDs4kVmcZ7tPqItEiWV5+P1SYzuv6/Cm3SdQ2CU3He2x7u1
	dIfaTkdvf29bgOH9EHSoeLit+NhfUqGP16bphOhsPo+EBI+bQeXpTOyPcq+0OtcLZPHBAeyedIH
	ONveFEGro6IZAVOZjT/Kl3s69jW9eDCSJbGqQ4xyK3El11fUdGNhPvR/H4+WbRMUK0kh+s+k+lo
	ePOjkp5Ky3PFa97KevCcFDndf156g6vGxePdvVMz0NqCiJg=
X-Received: by 2002:a05:6402:2105:b0:6b8:ac39:bb7b with SMTP id 4fb4d7f45d1cf-6c16e0075e4mr297364a12.45.1796934674622;
        Thu, 10 Dec 2026 12:31:14 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.31.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:31:13 -0800 (PST)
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
Subject: [PATCH net-next v4 13/13] selftests: net: tx_extra_headroom: test that TCP is unchanged
Date: Thu, 10 Dec 2026 20:30:16 +0000
Message-ID: <fc1315d407e8a2c4534dbfb87d443386490bec52.1796916434.git.tianyi@cloudflare.com>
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

TCP reserves MAX_TCP_HEADER of headroom when it allocates an skb, and
tx_extra_headroom does not change that. ip_finish_output2() and
ip6_finish_output2() check the headroom against LL_RESERVED_SPACE(),
so a large tx_extra_headroom must not make them reallocate a TCP skb.

Send a TCP SYN over IPv4 and over IPv6 and record its headroom at tcx
egress of veth0. Then attach a program with a decl tag of 512 bytes,
send another SYN and check that the headroom is the same.

The test packet filter matches TCP as well as UDP, so UDP_TEST_PORT
becomes TEST_PORT.

Suggested-by: David Keogh <dkeogh@amazon.com>
Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v4:
- New patch.
---
 .../selftests/net/tx_extra_headroom.bpf.c     |  9 +++--
 .../selftests/net/tx_extra_headroom.py        | 37 ++++++++++++++++++-
 2 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/net/tx_extra_headroom.bpf.c b/tools/testing/selftests/net/tx_extra_headroom.bpf.c
index d04f4fad7de8..5860fffbdfaf 100644
--- a/tools/testing/selftests/net/tx_extra_headroom.bpf.c
+++ b/tools/testing/selftests/net/tx_extra_headroom.bpf.c
@@ -10,7 +10,7 @@
 #include <bpf/bpf_endian.h>
 #include <bpf/bpf_helpers.h>
 
-#define UDP_TEST_PORT 9999
+#define TEST_PORT 9999
 #define PUSH_LEN 20
 #define PUSH_LONG_LEN 102
 #define PUSH_MARK 0x1d
@@ -49,23 +49,24 @@ static bool is_test_packet(struct __sk_buff *skb)
 	if (skb->protocol == bpf_htons(ETH_P_IP)) {
 		if (bpf_skb_load_bytes(skb, ETH_HLEN, &iph, sizeof(iph)))
 			return false;
-		if (iph.protocol != IPPROTO_UDP)
+		if (iph.protocol != IPPROTO_UDP && iph.protocol != IPPROTO_TCP)
 			return false;
 		off = ETH_HLEN + sizeof(iph);
 	} else if (skb->protocol == bpf_htons(ETH_P_IPV6)) {
 		if (bpf_skb_load_bytes(skb, ETH_HLEN, &ip6h, sizeof(ip6h)))
 			return false;
-		if (ip6h.nexthdr != IPPROTO_UDP)
+		if (ip6h.nexthdr != IPPROTO_UDP && ip6h.nexthdr != IPPROTO_TCP)
 			return false;
 		off = ETH_HLEN + sizeof(ip6h);
 	} else {
 		return false;
 	}
 
+	/* TCP has the destination port at the same offset as UDP. */
 	if (bpf_skb_load_bytes(skb, off, &udph, sizeof(udph)))
 		return false;
 
-	return udph.dest == bpf_htons(UDP_TEST_PORT);
+	return udph.dest == bpf_htons(TEST_PORT);
 }
 
 /* Attached at tcx ingress and at tcx egress. */
diff --git a/tools/testing/selftests/net/tx_extra_headroom.py b/tools/testing/selftests/net/tx_extra_headroom.py
index e0a54c7c881c..3b0399efcd3d 100755
--- a/tools/testing/selftests/net/tx_extra_headroom.py
+++ b/tools/testing/selftests/net/tx_extra_headroom.py
@@ -19,7 +19,7 @@ BPF_OBJ = Path(__file__).parent / "tx_extra_headroom.bpf.o"
 XDP_OBJ = Path(__file__).parent / "lib/xdp_dummy.bpf.o"
 XDP_HELPER = Path(__file__).parent / "lib/xdp_helper"
 PIN_DIR = Path("/sys/fs/bpf/tx_extra_headroom")
-PORT = 9999  # UDP_TEST_PORT in tx_extra_headroom.bpf.c
+PORT = 9999  # TEST_PORT in tx_extra_headroom.bpf.c
 PUSH_LEN = 20  # PUSH_LEN in tx_extra_headroom.bpf.c
 PUSH_LONG_LEN = 102  # PUSH_LONG_LEN in tx_extra_headroom.bpf.c
 ETH_P_ALL = 0x0003
@@ -112,6 +112,20 @@ def _send_udp6():
         s.sendto(b"x", ("2001:db8::2", PORT))
 
 
+def _send_tcp4():
+    """Send one TCP SYN from veth0 to veth1."""
+    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
+        s.setblocking(False)
+        s.connect_ex(("192.0.2.2", PORT))
+
+
+def _send_tcp6():
+    """Send one TCP SYN from veth0 to veth1 over IPv6."""
+    with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
+        s.setblocking(False)
+        s.connect_ex(("2001:db8::2", PORT))
+
+
 def _csum(data):
     """Return the Internet checksum of data."""
     data += b"\0" * (len(data) % 2)
@@ -388,6 +402,26 @@ def test_tag_max() -> None:
     ksft_eq(bss_xdp["headroom"], bss["headroom"])
 
 
+@ksft_variants([
+    KsftNamedVariant("tcp4", _send_tcp4),
+    KsftNamedVariant("tcp6", _send_tcp6),
+])
+def test_tcp(send) -> None:
+    """Check that tx_extra_headroom does not change the headroom of TCP."""
+    with NetNS() as send_ns, NetNS() as peer_ns, NetNSEnter(str(send_ns)):
+        _setup_veth(peer_ns)
+        map_id = _load_progs()
+        _attach_tcx("veth0", "egress", "record")
+        send()
+        headroom = _read_bss(map_id)["headroom"]
+        _attach_tcx("veth0", "egress", "tag_max")
+        send()
+        bss = _read_bss(map_id)
+
+    ksft_eq(bss["tx_extra_headroom"], TX_EXTRA_HEADROOM_MAX)
+    ksft_eq(bss["headroom"], headroom)
+
+
 def test_veth_info() -> None:
     """Check VETH_INFO_TX_EXTRA_HEADROOM on both devices of the pair."""
     with NetNS() as send_ns, NetNS() as peer_ns, NetNSEnter(str(send_ns)):
@@ -475,6 +509,7 @@ def main() -> None:
               test_push_peer_xdp,
               test_push_two_progs,
               test_tag_max,
+              test_tcp,
               test_veth_info,
               test_veth_info_tag,
               test_veth_info_forward,
-- 
2.56.0


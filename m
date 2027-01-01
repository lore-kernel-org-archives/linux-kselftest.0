Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844185;
	b=LtbqTFDL6nOFYaoM4t3+WXZ3ro9c1/5/E0u97vL4kSMxNdJb3ZNjasXAXcOOsrOwWPQA
	 OTSjPI7T7f8cH2IU4vbwKtbMFr5biZp0q/r7+nT8YMafCPRBSRiC4vnKuyfW8+GGWprCQ
	 nfEaKYI8S0S14U/zj1w8yGebdsnfedla+BnbxtkymGIT3k0h5kSO3DC0y5I3NCtwh5ITd
	 VeyGAvHB9hhwt9rZzzU5mX9gdC5uvgPejbkc6TXGpOyh/S4U4MyRccyfUjdEVLN7Ve4wR
	 nz2xK4zdYm0qyhiUX9FjaOnv0/I9ZmeEfm00irrFm9PIVzvDqJVlFl2JKwcyj2X/8mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ea8SK5jN1RmJfoVm9ymG1I5/eYrjVuqrETd1lxKukWc=;
	b=uRqrwtfvQZhDEeOJRjy+gfyK/hFAV1ae4PK35tSoiHawA9SPGnO1+Sch8Dr7AlgS7gnR
	 WGfGvkkJLHNk5nTHmPIEk7YMlJ4RqDCydKBw5S8bP1qxULLUVNvMuXwSQC5jtcCfS7A+k
	 lb1A3NNg8bX7pCxcp616I/zPPtr7izVZX2GBZ9QhwYjNilxg0NOpzAlniKm9uYStkbeez
	 i+dTQsv2Rr5dk3AFbfLQgjKNJ6kMl6TVOE9tl2KQJzb4xwFTDdCC7ZVdMQzKYnbamf1Mi
	 MzylQL7LQpfWcJcDrczYYTsQidPCy8kJxaYEo7j8jr+3278C/InSuNYazcjZwBiKUAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lance0.com;
	spf=none smtp.mailfrom=lance0.com;
	dkim=pass header.d=lance0-com.20260707.gappssmtp.com header.i=@lance0-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Pnl5slSB;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDEB606A683
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 22:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDEB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lance0.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=lance0.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lance0-com.20260707.gappssmtp.com header.i=@lance0-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Pnl5slSB
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9525216ba0bso1103347785a.1
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 14:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lance0-com.20260707.gappssmtp.com; s=20260707; t=1798844184; x=1799448984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ea8SK5jN1RmJfoVm9ymG1I5/eYrjVuqrETd1lxKukWc=;
        b=Pnl5slSBVMJFH1QbjNUZNX6lFLozz35KgxhqHm/Cfn05KZ8PtTl52dCHKP0wV46W+j
         7gnDgLwO75Ee5gG7ryH/510TwyASdmW57z1Pm19y1NykaxDBNASeGdUB2IoKjxLYfpE1
         dnDJrwG6ia+49UMPSJEYAs0axZtGNT7ObLuMTQ6A2fqP3LpZ4gK9gf2rt9RduJwJuBE0
         kMzPW+91czigyyVOc0Bpceb09rqlrIXK21IbcwEqd8TIKqWRDBooI8/ePJvIuIQcuKrb
         IdaTPUCOczx3u4vB3ZwqFqJtBlYYPdXVaC3FD8jsLVUyjbpUW9VHWyZbEGjMQ9HxQ8dQ
         APMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844184; x=1799448984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ea8SK5jN1RmJfoVm9ymG1I5/eYrjVuqrETd1lxKukWc=;
        b=l5RWxmtKIfbOZLBXY1/ey0PAZEJVQA5ge48IkcoMZuBE+LiMglPPU/YHHdp9CEHSnp
         ffyCcUY+qpaYxVdgkVn6OwoQVYgjYDQ0VPqKV6GAveZTtyDttHGecYk6Ty6GyrszREME
         4JOnzYpHW+oAf5ef+hoE4PcvOC/0CMQVpDtxE/UgV3aNN6RdK6p7UNderEGUr1h4ViSA
         m57MrGeNo9gCkXOaoCPjZJjKpjKnIU2tlsriDWlSDAcwubtCJC1wss+sZ9xcn2gi1njV
         wPdB5pXwFdgFhGCOyE9jJfd60Jze8b9y0xRtNtw6fjbM+LJ3NvJX+OEYZNR4a1Am6dn1
         /MZQ==
X-Gm-Message-State: AB4q+uERNzx3SUoQZvU6YzGz5VxvNXQZeI57sgroPFstQSDj1nKCC18Z
	vpzqAh28AepFTJZin/+rsaRbk+rmqJZCz6L8kW2pUnjpLLqTY9/KgYqggO0cJHHc2/yU
X-Gm-Gg: AZFdTZegjx1WDKdA6lTB/t4TFzv//nyoSFIjRXbCHHdP6eihb4awDi6sxpsPoFORk4w
	wLdFOBew8VTV7YjNoQG2jHRxpBrWeWDvet69VwEIt86r4EoUqvi3UR8Vwx30fZUDOoxptAec/ts
	GwvqUrcYmo7arARBByHRraw3uygcd+VmVTrwTA+WggtrNmxiIIZmQAfIMOFCghcf5wB2x+Jk3E3
	hXP1Ck0Z70odlRw5xN2ucf7xwt2pV6Ydy1KNCNV5AL8lA6FarFWYWFcVNplzk7AWADCCbaEL3rP
	FQciLyMgI8e8+qV95glZ4EepW8AkNq9GxeDA08CQNBkUyF0jdKic5cXnn7x8GMH7cLdwwqfySPo
	D9kUoljnK485+tkPc8L9kyawaMR4JEaE0JA2wa+8kcw3nEQ21SUZdya2a2ou5VK4UDJpAeAB5nT
	E2EVVBu26pygmK3Sq06KJ/DA+wzw+4QQzsV/kK3Cj907TAsk78Iia6OJZoyIgLylhwhHcy+LwqT
	LuCQUvgK7USzeQAO8e3Ryu7nPrgENuUQuCn5CpYXI0X4vbqMQErZtCPdq9DqXmx+dBmTfNlejwg
	rAmAfXqausSIMFLlRrtKvH1uAqE7m6nKpxfJzhu78W7YfWRTVnIU3Y4aq8vtbu9ax9htVqM=
X-Received: by 2002:a05:620a:1981:b0:952:d0da:3e99 with SMTP id af79cd13be357-955a2ef340bmr6518114985a.42.1798844184077;
        Fri, 01 Jan 2027 14:56:24 -0800 (PST)
Received: from lancebox.tail9a75c6.ts.net ([2600:4040:2078:2800:3cb4:7811:fe6a:a57b])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm2953835185a.38.2027.01.01.14.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:56:23 -0800 (PST)
From: Lance Tuller <lance@lance0.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	mason@kernel.org,
	Lance Tuller <lance@lance0.com>
Subject: [PATCH net 2/2] selftests: net: check for silent omissions in IPv6 route dumps
Date: Fri,  1 Jan 2027 17:50:12 -0500
Message-ID: <20270101225012.699827-3-lance@lance0.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101225012.699827-1-lance@lance0.com>
References: <20270101225012.699827-1-lance@lance0.com>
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

Populate an IPv6 table with blackhole routes followed by unreachable
routes. After the first read, remove the blackhole routes and insert
one later prefix to force a restart. Check that the dump either
returns all untouched routes or reports NLM_F_DUMP_INTR.

Leave one unreachable route to exercise a restart with no more data,
then 1024 to require further rounds of a filtered dump. Also verify
that an unmodified table dumps completely without interruption.

On an unpatched x86-64 guest the two cases returned 0 of 1 and 713 of
1024 untouched routes without warning. Both pass with the fix.

AI tools helped prepare and test this change.

Signed-off-by: Lance Tuller <lance@lance0.com>
---
 tools/testing/selftests/net/rtnetlink.py | 58 +++++++++++++++++++++++-
 1 file changed, 57 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/rtnetlink.py b/tools/testing/selftests/net/rtnetlink.py
index 0228057bc..5d53f4b57 100755
--- a/tools/testing/selftests/net/rtnetlink.py
+++ b/tools/testing/selftests/net/rtnetlink.py
@@ -9,7 +9,7 @@ import time
 from lib.py import bkg, ip, ksft_exit, ksft_run, ksft_eq, ksft_ge, ksft_true, KsftSkipEx
 from lib.py import ksft_in, ksft_not_in, ksft_not_none
 from lib.py import CmdExitFailure, NetNS, NetNSEnter, RtnlAddrFamily, RtnlRouteFamily
-from lib.py import defer
+from lib.py import defer, ksft_variants, Netlink
 
 IPV4_ALL_HOSTS_MULTICAST = b'\xe0\x00\x00\x01'
 IPV4_TEST_MULTICAST = b'\xef\x01\x01\x01'
@@ -23,7 +23,10 @@ ETH_PEER_MULTICAST = bytes.fromhex(ETH_PEER_MULTICAST_STR.replace(':', ''))
 NLMSG_ERROR = 2
 NLMSG_DONE = 3
 RTM_GETADDR = 22
+RTM_GETROUTE = 26
+RTN_UNREACHABLE = 7
 NLM_F_REQUEST = 0x1
+NLM_F_DUMP_INTR = 0x10
 NLM_F_DUMP = 0x300
 
 
@@ -255,6 +258,58 @@ def dump_addr6_unregister_check() -> None:
     _addr_dump_unregister(socket.AF_INET6, addrs, "2001:db8:2::1/64 nodad")
 
 
+def _dump_route6(change: bool) -> tuple[int, bool]:
+    """Count the unreachable routes in table 100 and check for interruption."""
+    count = 0
+    flags = 0
+    with socket.socket(socket.AF_NETLINK, socket.SOCK_RAW,
+                       socket.NETLINK_ROUTE) as sock:
+        sock.setsockopt(Netlink.SOL_NETLINK, Netlink.NETLINK_GET_STRICT_CHK, 1)
+        sock.send(struct.pack("=IHHIIB3xB7x", 16 + 12, RTM_GETROUTE,
+                              NLM_F_REQUEST | NLM_F_DUMP, 1, 0, socket.AF_INET6, 100))
+        while True:
+            buf = sock.recv(65536)
+            off = 0
+            while off < len(buf):
+                length, msg_type, msg_flags = struct.unpack_from("=IHH", buf, off)
+                flags |= msg_flags
+                if msg_type in (NLMSG_DONE, NLMSG_ERROR):
+                    err = struct.unpack_from("=i", buf, off + 16)[0]
+                    if err < 0:
+                        raise OSError(-err, os.strerror(-err))
+                    return count, bool(flags & NLM_F_DUMP_INTR)
+                # rtm_type in the rtmsg following the nlmsghdr
+                if buf[off + 16 + 7] == RTN_UNREACHABLE:
+                    count += 1
+                off += (length + 3) & ~3
+
+            if change:
+                ip("-6 route flush table 100 type blackhole")
+                ip("-6 route add blackhole 2001:db8:3::1 table 100")
+                change = False
+
+
+@ksft_variants([1, 1024])
+def dump_route6_restart(stable: int) -> None:
+    """A restarted dump must not silently skip unchanged routes."""
+    with NetNS() as ns, NetNSEnter(str(ns)):
+        # The second round is already queued when the first recv() returns.
+        # Delete enough earlier prefixes to make the old position overshoot.
+        # With one remaining route the restart can produce just NLMSG_DONE;
+        # with many, the interruption must survive further filtered rounds.
+        with tempfile.NamedTemporaryFile("w", encoding="utf-8") as f:
+            for kind, subnet, size in (("blackhole", 1, 1024), ("unreachable", 2, stable)):
+                f.writelines(f"route add {kind} 2001:db8:{subnet}::{i:x}/128 table 100\n"
+                             for i in range(size))
+            f.flush()
+            ip(f"-6 -batch {f.name}")
+
+        ksft_eq(_dump_route6(False), (stable, False))
+        seen, interrupted = _dump_route6(True)
+        ksft_true(interrupted or seen == stable,
+                  f"dump returned {seen} of {stable} unchanged routes without NLM_F_DUMP_INTR")
+
+
 def ipv4_devconf_notify() -> None:
     """
     Configure an interface and set ipv4-devconf values through netlink
@@ -576,6 +631,7 @@ def ipv6_verify_inter_scope_addr_order() -> None:
 def main() -> None:
     ksft_run([dump_mcaddr_check, dump_mcaddr6_check, dump_mcaddr_l2_check,
               dump_addr_unregister_check, dump_addr6_unregister_check,
+              dump_route6_restart,
               ipv4_devconf_notify,
               ipv6_route_del_reason_expired,
               ipv6_route_del_reason_ra_withdrawn,

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801291;
	b=jFyEEgIC7/Lg82pWudkYTfcIOueHYFu6YcCgjFE0gYxch0ywz5le2dO4s8xzidmZeXLr
	 hL/zNAblebGMF2o3Dr6j7vQcd3RPPs0cv7W4uK9CRc9vGbvSQSFIZZsruO3M7u/AOxXLx
	 Puu+FAlKA8C6gReZ0Dy9KZRENKyWmVFConx1wzGmFzgD1sdgkQuX3pcSdm8HGxdQTQW+i
	 ifVOUxlITyTohG7ihU4cGBCkCjLja8zKYN3khe9bT8UuZtCJ5ErAJ6ap8edCfyGwWCtyh
	 2xIGfPV1BXBQ/IiZRsxyY74G7oB1x0oV7imqAWXKSfxIUflyyStDRRdZiHJzJgIB2ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WeFWbQCsy70U3RwEYltnlg2r6FYO3zNgU82V+W3zTPA=;
	b=XNY5geqzL8y0xQ4ar3M47Wmm5h7r58k6NhwSPKV+VY3LU4yT6h0S+/0I/jE7aG8WoEbH
	 BYhMGGiZt0za4m673Eq0CVtS03cdj6SKh3KrCrJKkHd8szMGmx0Zo2tvLvOWyxiQrHpAU
	 SRp90rFcgkg/J2llxvkp/k1KILvJ4lWlTZAqSWd7QeCcc+vYaIB/AtYhZdQXlh6cyCTLf
	 39c+6iY9qknRhH3E/Z1N/CyNF6roLOPib8Km9Uuf9xBLOVhYnUSjyETH0MPm0uwJIBYV5
	 ClLnT/SAswctakhFy5FdWVVW0ZJskpxan4/OTMAHWTcWMkdQFPOSoU8RLGXgWbDJ+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HNgOM5Ou;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1782606A31D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 07:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1782606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HNgOM5Ou
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e009724a28so557452b3a.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 23:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796801290; x=1797406090; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WeFWbQCsy70U3RwEYltnlg2r6FYO3zNgU82V+W3zTPA=;
        b=HNgOM5Ou+aRB0X0hfUkdVhM0QLU5KDnq8P47AJLAgob0h85Dt19OGQYawBneYzcNF4
         9jf15DLwELgFEvZAckSumMTsvbr3mf3ScdDs3xxsrv1v1wOwG2bKJvCarELDhE94ynCt
         CxbzPRKKWCSNsjkt5mRpv1/EI52RsbXZ2MAbX1xjzEi0t/L7aJYjAl02sgiuDvPxFnAW
         q0qLX8zu0K3Vay8YE2b3IEONcnOYub2A1pzcd3KQLQpBSHoAVDOKzrwPzXppmIzVwAqC
         nLr0q/0VrvF2IlX9TaN+pqNnXGX3+1hs8obgBsvtphKNanJPNaTMMcxkqjVmlyUEy0CK
         v7JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801290; x=1797406090;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WeFWbQCsy70U3RwEYltnlg2r6FYO3zNgU82V+W3zTPA=;
        b=DLM2vIGZdEvmCqD4cMclHRw9pq0sa/8dMoaE0VRbW87XZyNGnQo23qdAwHvB5SMq/G
         7J9WQhaxyHoWqiqR0Bq8f0julLCnDT7Imy0nwsXpCunF8tN+5tCcrSMrFMbVrA6XRF9d
         8X3f4RPqK6rEcwiTjsw4NGyT08pdN/wYtovD4/kouY0Bm8pXkElwqKfhyuVrLTgRyyl0
         Ie9rfFdu8kiuGKUwM08m9aLLWTCZJuTRq4HPKvPhYvIvhhx1M/J5HlGpcWEbq7h1MWAf
         ZbGs60u5Zqn3l/GrI/JEuoPnnhDBRvFDmsBOeqUkWqmeC8tOf9MVkoN8ocJTTLwEqXw+
         Ppcg==
X-Forwarded-Encrypted: i=1; AL+hErHzBiEClrHnHfMP1UWgDD13IhaWxw+drYZ5z79PLuKL7MPE0rlUhoYWcLVfji+qxip0c7ge2Ah1ly+d8DKrB8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkFr46lshG4nvuFQdLWXMH2qKnE8OMH2m/2xdVpT/KxMoL6HhC
	We5uLdZTZA6Sz6s1NI/HvlpVpELP6rcnjVWxYoO++BaWNX9/f29XbW0jpFE0pokZjZLHKhKBz7U
	zdDKmAoraS4+rlbsnN4xqeGPk4g==
X-Received: from pfbhu51.prod.google.com ([2002:a05:6a00:69b3:b0:8e2:54c:98a8])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:27a0:b0:8e2:b392:2e30 with SMTP id d2e1a72fcca58-8e4ff0fb7d0mr2365975b3a.16.1796801289946;
 Tue, 08 Dec 2026 23:28:09 -0800 (PST)
Date: Wed,  9 Dec 2026 16:27:57 +0900
In-Reply-To: <20261209072757.564319-1-yuyanghuang@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209072757.564319-1-yuyanghuang@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209072757.564319-3-yuyanghuang@google.com>
Subject: [PATCH net-next 2/2] selftests: net: test address dumps when a device
 goes away
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, David Ahern <dsahern@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Put 1000 addresses on dummy1 so an RTM_GETADDR dump takes more than
two rounds. Delete dummy1 between two recv() calls on a raw netlink
socket, while the dump is still in dummy1. Check that the address of
dummy2 is still returned. Test both IPv4 and IPv6.

Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
---
 tools/testing/selftests/net/rtnetlink.py | 83 ++++++++++++++++++++++++
 1 file changed, 83 insertions(+)

diff --git a/tools/testing/selftests/net/rtnetlink.py b/tools/testing/selftests/net/rtnetlink.py
index 5534ade056a5..0228057bcbee 100755
--- a/tools/testing/selftests/net/rtnetlink.py
+++ b/tools/testing/selftests/net/rtnetlink.py
@@ -1,8 +1,10 @@
 #!/usr/bin/env python3
 # SPDX-License-Identifier: GPL-2.0
 
+import os
 import socket
 import struct
+import tempfile
 import time
 from lib.py import bkg, ip, ksft_exit, ksft_run, ksft_eq, ksft_ge, ksft_true, KsftSkipEx
 from lib.py import ksft_in, ksft_not_in, ksft_not_none
@@ -18,6 +20,12 @@ ETH_TEST_MULTICAST = bytes.fromhex(ETH_TEST_MULTICAST_STR.replace(':', ''))
 ETH_PEER_MULTICAST_STR = '01:00:5e:02:02:02'
 ETH_PEER_MULTICAST = bytes.fromhex(ETH_PEER_MULTICAST_STR.replace(':', ''))
 
+NLMSG_ERROR = 2
+NLMSG_DONE = 3
+RTM_GETADDR = 22
+NLM_F_REQUEST = 0x1
+NLM_F_DUMP = 0x300
+
 
 def _users_for(rtnl: RtnlAddrFamily, family: int, grp: bytes, ifindex: int):
     """Return mc-users for grp on ifindex, or 0 if absent."""
@@ -173,6 +181,80 @@ def dump_mcaddr_l2_check() -> None:
                     "target-netnsid did not dump the peer device")
 
 
+def _dump_addr_ifindexes(family: int, after_round) -> list[int]:
+    """
+    RTM_GETADDR dump on a raw socket, so that after_round() runs between
+    two rounds. Return the ifindex of each address.
+    """
+
+    ifindexes = []
+    with socket.socket(socket.AF_NETLINK, socket.SOCK_RAW,
+                       socket.NETLINK_ROUTE) as sock:
+        sock.send(struct.pack("=LHHLLB3xI", 16 + 8, RTM_GETADDR,
+                              NLM_F_REQUEST | NLM_F_DUMP, 1, 0, family, 0))
+        while True:
+            buf = sock.recv(65536)
+            off = 0
+            while off < len(buf):
+                length, msg_type = struct.unpack_from("=LH", buf, off)
+                if msg_type in (NLMSG_DONE, NLMSG_ERROR):
+                    err = struct.unpack_from("=i", buf, off + 16)[0]
+                    if err < 0:
+                        raise OSError(-err, os.strerror(-err))
+                    return ifindexes
+                # ifa_index of the ifaddrmsg after the 16 byte nlmsghdr
+                ifindexes.append(struct.unpack_from("=I", buf, off + 20)[0])
+                off += (length + 3) & ~3
+            after_round(ifindexes[-1])
+
+
+def _addr_dump_unregister(family: int, addrs: list[str], addr2: str) -> None:
+    with NetNS() as ns, NetNSEnter(str(ns)):
+        ip("link add name dummy1 type dummy")
+        ip("link add name dummy2 type dummy")
+        idx1 = socket.if_nametoindex("dummy1")
+        idx2 = socket.if_nametoindex("dummy2")
+        with tempfile.NamedTemporaryFile("w", encoding="utf-8") as f:
+            f.writelines(f"addr add {addr} dev dummy1\n" for addr in addrs)
+            f.flush()
+            ip(f"-batch {f.name}")
+        ip(f"addr add {addr2} dev dummy2")
+
+        deleted = False
+
+        def del_dummy1(last_ifindex):
+            nonlocal deleted
+            # The next round is queued before recv() returns, so dummy1
+            # needs more addresses than the first two rounds can hold.
+            if last_ifindex == idx1 and not deleted:
+                ip("link del dummy1")
+                deleted = True
+
+        ifindexes = _dump_addr_ifindexes(family, del_dummy1)
+        ksft_true(deleted, "dump did not stop in dummy1")
+        ksft_eq(ifindexes.count(idx2), 1, "dump skipped the dummy2 address")
+
+
+def dump_addr_unregister_check() -> None:
+    """
+    Delete the device an IPv4 address dump stopped in. The dump must still
+    return the address of the next device.
+    """
+
+    addrs = [f"10.1.{i // 256}.{i % 256}/32" for i in range(1000)]
+    _addr_dump_unregister(socket.AF_INET, addrs, "10.2.0.1/24")
+
+
+def dump_addr6_unregister_check() -> None:
+    """
+    Delete the device an IPv6 address dump stopped in. The dump must still
+    return the address of the next device.
+    """
+
+    addrs = [f"2001:db8:1::{i:x}/128 nodad" for i in range(1000)]
+    _addr_dump_unregister(socket.AF_INET6, addrs, "2001:db8:2::1/64 nodad")
+
+
 def ipv4_devconf_notify() -> None:
     """
     Configure an interface and set ipv4-devconf values through netlink
@@ -493,6 +575,7 @@ def ipv6_verify_inter_scope_addr_order() -> None:
 
 def main() -> None:
     ksft_run([dump_mcaddr_check, dump_mcaddr6_check, dump_mcaddr_l2_check,
+              dump_addr_unregister_check, dump_addr6_unregister_check,
               ipv4_devconf_notify,
               ipv6_route_del_reason_expired,
               ipv6_route_del_reason_ra_withdrawn,
-- 
2.56.1.987.g2ec0ab4260-goog


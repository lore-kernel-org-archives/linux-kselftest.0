Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009118;
	b=XfYnuKpbA6kmVU4zx4xGYStLxbz9Ts9ZmUIUUSeIQldYovY6rJSAhcY+fWgXPmup10EE
	 t+ZAWIDXymxkPJLT5HRZ5uppaT/0z/dzDVJGxNzI5T534dXIu5NoFls1uxzgsw22ZiK7t
	 1zwZVsxjfG36qWOde57pidzVk5ztnURUbI/p3nlL9FCU7Uob/dQVOeFo8x+2b9DZyXuJ/
	 GqMOpRkqhcDfvrIKUdjk7r/XyXSoaVeLijiBKOCil//yTyWVsdPJF6yMrP+GKREQp/IpI
	 Tj8LenYHTA94k9C4FKkLkFIX3TvQBXTjEZzCI+4hYtQeExkWZHDWw0YdsmrztfyDI3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NNMdEqSZPcKhB3MPhAEOUNJuPvw4Szyy1uheXINcz/s=;
	b=G+LiX1lY63ByuHKUWdFqA3OEoD6gYUT+Q+jSaokbmEdNdLuyfJK/7f71rxSd31D+/YhK
	 B4g4nH7h/WejwxSt75hmaXlGgtwc7m7mHaLUq8krSx+hyy9jdjUU2/usYclnVnlGNteB6
	 ngpYlvMwtgVBmnDt3Voso0v5JvKfWXGv5+UDsQhZgJ5KlcOOVtsSJzXGzcavrtbyUp070
	 P79gXDAJi2rQRsT+zKHTaWELQx7rWGna3q0sL1v/RZhIQ07CZZ4rMYhPT6FE2hXYpmliI
	 JNh2gUOL7EG8+icGVGi/9VETuNevrfvMxVugK00ETcKAM9XcaDFKYTVoZsE/TcHDRBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cP9NZF9w;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC04960A3834
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 06:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC04960A3834
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cP9NZF9w
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so942318f8f.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 22:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009116; x=1798613916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNMdEqSZPcKhB3MPhAEOUNJuPvw4Szyy1uheXINcz/s=;
        b=cP9NZF9wbfpLuRjT2n/drEA2JwstOOVWSXMR9drhuYnGJkSj9Oz7Oo8DB6tk4vwP1c
         UF6djWY/f5NPy1Mvulf65U1z3aX51W2MJnU0dc51tBV51lPooGzr0oZVc48FKD1ecWaK
         DqBe80kRKZ/uKlRm6SAkel8rkshw4z+9nLAUuxctpFkAWTajoUM6RPIxVhMYvQVNBaJW
         4NGalIGDwlWqxCrH87/KfKOL49ifPTq4cefhVLWcG4IJrA8nx9CvRxGlhfGknSRtwtVo
         EoXqxWG9zO8x6NNtFl0WTWu8/5Jh6c0LUhX59GyqhG/XjL0esI0Ayv00rIuTI1TcuA+E
         YtXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009116; x=1798613916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNMdEqSZPcKhB3MPhAEOUNJuPvw4Szyy1uheXINcz/s=;
        b=oYvfx1y5MWaeUEExK97GPlL4vaRq+bFn8POc7PglDx4QDlZRuGNVGBLhAPPHH75sNN
         BVdltZ5pwDv4E0Ftau2Th2alK1ql4q8jONDM/uXasgOfo3LvEVjijzGCO8kLxzJFUjlB
         ZNRd6/cc0Fmmo03HBO2ovDIPi6kg+aPWjDiLkHxtaSufHBHRxf83ZrkH2Wfz+TYuab7o
         u+XTPH6kbjJN3SmqhmjySSu7wF3fyMOltqzOglA3i/jqIaK/Fz5hFJX0prBJhqvTHslI
         ayqmvWqxpIinKA5HXFcAkEvjrrIlQ/w8/ze9nHjpaQRdS5c4kAKLaSpklrKvtAfrcZyR
         7OGg==
X-Forwarded-Encrypted: i=1; AL+hErHD/97s8OmJ9abQHQ/gFhfReYmSWMNk9zrln5LmjV3pBarFnokUZ9Nn5hiPNQMIfxZUkuYlacuUSijseCQYy7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uG07tYa5KpAx1C1DeO/1rCS9jrL517PnE75NFUMQpXc8YV8ppo8
	vYbdGsWf7VHIV73X0GbY5kvoKaXwNEJIbggLjqevK65In4CEiujWqvay
X-Gm-Gg: AZFdTZd9ZT8fRlxhlDAlQBvOHrGm09cQX77l8c/9rVRpCuTvnNXOes7DBHD4oZ0MHwG
	FXVC0q6pYDuL0UU7/37r4hBx01zAzM4rioix10fzgdZEZV8/LWfv9RQK530dR2q5Pxt4uuilu53
	nCy/s0LSrQSZN/FDnkXN+TmSqRFcruH9OF9booNx1fGJONBRJB1kGiqmSZKZP6G1REGw0blD/wv
	4i5aGVMpm5rHJyplLb5EIJzfkZqHz5PopBLzzp5dgQxrJxaryuq5FrD4B81k0hEHyOoTHvv0P/r
	8VAFSD50i+iWen+nvCSIodAmpGvtyWmI+HAFxL1w6zvaCDk/0/joNeJHzPyuSwrQdLqA+2s6gMo
	0VmCpDLbM3Hs60XYTJC+HSloSf6fHj/36WmQEdRF/Lhk7U60wk+GxCIq0VBi3AFkNuxZJcC3AJq
	jNtgQVcTHm1URIxJhNkzx3P6i5WRxCV2saVZU9zBlgel7kU7cyaJmRT35Xc1BzNJdXDBNkfMGzj
	i1UyputFHmx1MuGJB7zfgayLTGrsKrv/TRrNf5mmjFbNhAeMeWFK8EL+juab1nxQaJAzUXaNb+b
	LVlh9jWDqQr6pPNeXzIltxje+oKuP8Ct4M+4zUyBTKaMYSsIWyOp9pQQxm4kFxryP/Mm+HuXxSu
	3ZPSRMf+Ce3SsmxAVhlxDzdO3jRBF4Qf73Fhcpy6rSKoPRI0=
X-Received: by 2002:a05:6000:4905:b0:4ef:fa23:1529 with SMTP id ffacd0b85a97d-4effe8bf817mr8532125f8f.20.1798009116049;
        Tue, 22 Dec 2026 22:58:36 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it (host-5-99-65-66.business.telecomitalia.it. [5.99.65.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm24504339f8f.12.2026.12.22.22.58.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:58:35 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: netdev@vger.kernel.org
Cc: Michele Dionisio <michele.dionisio@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 2/2] selftests: net: test which ARP replies confirm reachability
Date: Wed, 23 Dec 2026 07:58:07 +0100
Message-ID: <20261223065811.94575-3-michele.dionisio@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223065811.94575-1-michele.dionisio@gmail.com>
References: <20261223065811.94575-1-michele.dionisio@gmail.com>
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

Add a test for the neighbour state set by an ARP reply.  The host under
test is a namespace; the test answers its ARP requests through a packet
socket on the other end of a veth pair, so it can choose the link-layer
destination and the target hardware address of the reply.

The test checks that:
 - a reply to the request that resolves a new entry makes it REACHABLE,
   both when the reply is unicast and when it is broadcast;
 - the same for a reply to the unicast probe of an existing entry;
 - a broadcast reply to the request of another host still does not
   confirm reachability.

Without "net: arp: let broadcast replies to our requests confirm
reachability" the two broadcast cases fail and the others pass.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../testing/selftests/net/arp_bcast_reply.py  | 146 ++++++++++++++++++
 2 files changed, 147 insertions(+)
 create mode 100755 tools/testing/selftests/net/arp_bcast_reply.py

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 5c9bec88f8cd..30abc1c0dac1 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -9,6 +9,7 @@ CFLAGS += -I../
 TEST_PROGS := \
 	altnames.sh \
 	amt.sh \
+	arp_bcast_reply.py \
 	arp_ndisc_evict_nocarrier.sh \
 	arp_ndisc_untracked_subnets.sh \
 	bareudp.sh \
diff --git a/tools/testing/selftests/net/arp_bcast_reply.py b/tools/testing/selftests/net/arp_bcast_reply.py
new file mode 100755
index 000000000000..03ce0e401e73
--- /dev/null
+++ b/tools/testing/selftests/net/arp_bcast_reply.py
@@ -0,0 +1,146 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0
+
+"""
+Test which ARP replies confirm the reachability of a neighbour.
+
+The host under test is a namespace with one end of a veth pair.  The other
+end has no IP address: the test itself answers the ARP requests from there
+with a packet socket, so that it controls the destination of the reply (link
+layer unicast or broadcast) and its target hardware address.
+"""
+
+import socket
+import struct
+import time
+
+from lib.py import KsftNamedVariant, NetNS, NetNSEnter
+from lib.py import ip, ksft_eq, ksft_exit, ksft_not_in, ksft_run, \
+    ksft_variants
+
+HOST_IF = "veth-host"
+PEER_IF = "veth-peer"
+HOST_IP = "192.0.2.1"
+PEER_IP = "192.0.2.2"
+HOST_MAC = "02:00:00:00:00:01"
+PEER_MAC = "02:00:00:00:00:02"
+OTHER_MAC = "02:00:00:00:00:03"
+BCAST_MAC = "ff:ff:ff:ff:ff:ff"
+
+ETH_P_ARP = 0x0806
+ARPOP_REQUEST = 1
+ARPOP_REPLY = 2
+ARP_FMT = "!HHBBH6s4s6s4s"
+TIMEOUT = 5
+
+
+def mac(addr):
+    """Convert a MAC address to bytes."""
+    return bytes.fromhex(addr.replace(":", ""))
+
+
+class Link:
+    """The host under test, and the packet socket on the other end."""
+
+    def __init__(self):
+        self.host = NetNS()
+        self.peer = NetNS()
+
+        ip(f"link add {HOST_IF} address {HOST_MAC} netns {self.host} "
+           f"type veth peer name {PEER_IF} address {PEER_MAC} "
+           f"netns {self.peer}")
+        ip(f"addr add {HOST_IP}/24 dev {HOST_IF}", ns=self.host)
+        ip(f"link set {HOST_IF} up", ns=self.host)
+        ip(f"link set {PEER_IF} up", ns=self.peer)
+
+        with NetNSEnter(self.peer):
+            self.sock = socket.socket(socket.AF_PACKET, socket.SOCK_RAW,
+                                      socket.htons(ETH_P_ARP))
+        self.sock.bind((PEER_IF, ETH_P_ARP))
+
+    def __enter__(self):
+        return self
+
+    def __exit__(self, ex_type, ex_value, ex_tb):
+        self.sock.close()
+        del self.peer
+        del self.host
+
+    def wait_request(self):
+        """Wait for a request for PEER_IP, return its destination MAC."""
+        end = time.monotonic() + TIMEOUT
+        while (left := end - time.monotonic()) > 0:
+            self.sock.settimeout(left)
+            frame = self.sock.recv(2048)
+            arp = struct.unpack_from(ARP_FMT, frame, 14)
+            if arp[4] == ARPOP_REQUEST and arp[8] == socket.inet_aton(PEER_IP):
+                return frame[:6]
+        raise TimeoutError("no ARP request received")
+
+    def send_reply(self, dst, tha):
+        """Send the reply for PEER_IP to dst, with target MAC tha."""
+        eth = mac(dst) + mac(PEER_MAC) + struct.pack("!H", ETH_P_ARP)
+        arp = struct.pack(ARP_FMT, 1, 0x0800, 6, 4, ARPOP_REPLY,
+                          mac(PEER_MAC), socket.inet_aton(PEER_IP),
+                          mac(tha), socket.inet_aton(HOST_IP))
+        self.sock.send(eth + arp)
+
+    def resolve(self, dst, tha):
+        """Make the host resolve PEER_IP and answer its request."""
+        with NetNSEnter(self.host):
+            with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as udp:
+                udp.sendto(b"x", (PEER_IP, 9))
+        ksft_eq(self.wait_request(), mac(BCAST_MAC),
+                "the first request is broadcast")
+        self.send_reply(dst, tha)
+
+    def wait_state(self, done):
+        """Wait until done(state) is true, return the last state seen."""
+        end = time.monotonic() + TIMEOUT
+        while True:
+            neigh = ip(f"neigh show {PEER_IP} dev {HOST_IF}", json=True,
+                       ns=self.host)
+            state = neigh[0]["state"][0] if neigh else "NONE"
+            if done(state) or time.monotonic() > end:
+                return state
+            time.sleep(0.01)
+
+
+@ksft_variants([
+    KsftNamedVariant("unicast", HOST_MAC),
+    KsftNamedVariant("broadcast", BCAST_MAC),
+])
+def resolve_confirms(dst):
+    """A reply to our own request makes a new entry REACHABLE."""
+    with Link() as link:
+        link.resolve(dst, HOST_MAC)
+        state = link.wait_state(lambda s: s not in ("NONE", "INCOMPLETE"))
+        ksft_eq(state, "REACHABLE")
+
+
+@ksft_variants([
+    KsftNamedVariant("unicast", HOST_MAC),
+    KsftNamedVariant("broadcast", BCAST_MAC),
+])
+def probe_confirms(dst):
+    """A reply to our own unicast probe makes the entry REACHABLE again."""
+    with Link() as link:
+        ip(f"neigh add {PEER_IP} lladdr {PEER_MAC} dev {HOST_IF} nud probe",
+           ns=link.host)
+        ksft_eq(link.wait_request(), mac(PEER_MAC), "the probe is unicast")
+        link.send_reply(dst, HOST_MAC)
+        state = link.wait_state(lambda s: s != "PROBE")
+        ksft_eq(state, "REACHABLE")
+
+
+def other_host_does_not_confirm():
+    """A broadcast reply to the request of another host does not confirm."""
+    with Link() as link:
+        link.resolve(BCAST_MAC, OTHER_MAC)
+        state = link.wait_state(lambda s: s not in ("NONE", "INCOMPLETE"))
+        ksft_not_in(state, ("NONE", "INCOMPLETE", "FAILED", "REACHABLE"))
+
+
+if __name__ == "__main__":
+    ksft_run([resolve_confirms, probe_confirms, other_host_does_not_confirm])
+    ksft_exit()

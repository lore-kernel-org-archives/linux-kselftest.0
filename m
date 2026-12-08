Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719999;
	b=w7vtS/ZcOI7cgLXHZLbVzx0A6oPWLxLDO9dtzGvG7v4Iy9+eRk02G/IrLkE6uv69eZhi
	 uVal0sVKpUTSgiWPul2F6+7g1RcogEJpXMD52sUgAk+EoXUu3OqOJt+b6o0ob7iEPIHfp
	 /YnC5mxfuAulXRYl+t4p6bM7+KjdrLdQ5QPzDbjXC0G5PK1cZIQWqWBZnxp4jg0eAlCS5
	 5VzI+1aahPAVEMxPW/vz46eMfpkvogMjyiBhdJmrp0CpSE0sGx4bpj/L6QRFW1/6flup5
	 xxcD7PidKCdwB8L4P8sJmAYffhe4qiwZ7PWxieNeDJaKpKBpn+vWsNkDMQG7IswRmTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719999;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kFtRINzz1DeAigxWBcFXU+lqzt6O3ZuufVIdSJA6l0M=;
	b=iwdbeEv/AEB2UgZXfWe2bsRmTYvZO8nZLXvCLktaTM2o8wtrINeoofz6ujacor66sIOj
	 ZgiUSEqzO2ZDyn33Oiy+sm6+5GVl1N6PMHxyjwCjKIb0dUB38j235cYYPLeKNTqYddWh0
	 VQbqKaZjEVPnrX3m/JLobVK1azOed7Q8tGm452bhtP+Lv1+rfF/GqrTkYoiPpdh3Dv1//
	 anklv79NyxuEPSuf+CQwGNXy8o9KSEKCZn2fxf38PvPnXuQjs259lQgKmD1M1BQvlK3v9
	 Wy6FwLFw2CrQPSyEXd0qI2jGWRUOWUgqg5whvWneYx9+x7VhQdl8U5OdG/wvcf39PEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oo6EsL2O;
	arc=none smtp.remote-ip=95.215.58.198
Received: from mta1.migadu.com (out-198.mta1.migadu.com [95.215.58.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AF9606A334
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 08:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41AF9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oo6EsL2O
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oGA6Y+GfREAABf1JCG3eJURrIBuxt/db1ua4oUNtRuw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719997; v=1; x=1797324797;
 b=oo6EsL2OA9GE3//LLHvat+SsxFE22/k4C0V2DeR/c2xv8yYf4vKgpRr6hKf26gR31JaKl8l3
 VIhnXjM6QCL2KOFJ1j4F74flg9whvVex1jpQgUNAUp0tq6EmbzY7ytYlyGu6q+ZqGBe4b4S3XO6
 5FhpPE+tPFHHT2J4CctzUZfE=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cb3f7d27c4df5965;
	Tue, 08 Dec 2026 08:53:17 +0000
X-Mizu-Trace-ID: cb3f7d27c4df5965
X-Migadu-Flow: FLOW_OUT
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Subject: [PATCH net v1 2/2] selftests: net: packetdrill: add test for post-FIN segments
Date: Tue,  8 Dec 2026 17:52:42 +0900
Message-ID: <20261208085242.826100-2-xuanqiang.luo@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208085242.826100-1-xuanqiang.luo@linux.dev>
References: <20261208085242.826100-1-xuanqiang.luo@linux.dev>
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

From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Add a packetdrill regression test covering post-FIN segment handling in
TCP_CLOSE_WAIT, TCP_LAST_ACK, and TCP_CLOSING:

- Overlapping segments with after(end_seq, tp->rcv_nxt), with or without
  FIN, are ignored without advancing tp->rcv_nxt or SIOCINQ and without
  sending an RST.
- Pure retransmitted FINs (seq < tp->rcv_nxt && end_seq == tp->rcv_nxt)
  still trigger D-SACK and an immediate ACK.
- TCP_FIN_WAIT2 with RCV_SHUTDOWN set still accepts an overlapping
  retransmission carrying the peer's initial FIN.

The test fails without the fix (the post-FIN segments advance tp->rcv_nxt
and SIOCINQ) and passes with it via ksft_runner.sh across IPv4, IPv6,
and IPv4-mapped IPv6.

Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
---
 .../net/packetdrill/tcp_rcv_post_fin.pkt      | 152 ++++++++++++++++++
 1 file changed, 152 insertions(+)
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt

diff --git a/tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt b/tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt
new file mode 100644
index 000000000000..7bae9dfa79ee
--- /dev/null
+++ b/tools/testing/selftests/net/packetdrill/tcp_rcv_post_fin.pkt
@@ -0,0 +1,152 @@
+// SPDX-License-Identifier: GPL-2.0
+//
+// Verify that TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK ignore
+// overlapping segments extending past tp->rcv_nxt (RFC 9293 section 3.10.7.4),
+// while pure retransmissions up to tp->rcv_nxt still trigger D-SACK and an
+// immediate ACK, and TCP_FIN_WAIT2 with RCV_SHUTDOWN still accepts an
+// overlapping retransmission carrying the peer's initial FIN.
+
+`./defaults.sh`
+
+// ------------------------------------------------------------------
+// Test 1: TCP_CLOSE_WAIT and TCP_LAST_ACK
+// ------------------------------------------------------------------
+   0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
+  +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
+  +0 bind(3, ..., ...) = 0
+  +0 listen(3, 1) = 0
+
+  +0 < S 0:0(0) win 32792 <mss 1000,sackOK,nop,nop>
+  +0 > S. 0:0(0) ack 1 <...>
++.01 < . 1:1(0) ack 1 win 32792
+  +0 accept(3, ..., ...) = 4
+
+// Peer sends 5 bytes + FIN; server enters TCP_CLOSE_WAIT with rcv_nxt = 7.
+  +0 < F. 1:6(5) ack 1 win 32792
+   * > . 1:1(0) ack 7
+  +0 %{ assert tcpi_state == TCP_CLOSE_WAIT, tcpi_state }%
+  +0 ioctl(4, SIOCINQ, [5]) = 0
+
+// Overlapping 1-byte payload + FIN (seq = rcv_nxt - 1, end_seq = rcv_nxt + 1)
+// must be ignored: rcv_nxt and SIOCINQ must not advance.
++.01 < F. 6:7(1) ack 1 win 32792
++.01 < F. 7:8(1) ack 1 win 32792
+  +0 %{ assert tcpi_state == TCP_CLOSE_WAIT, tcpi_state }%
+  +0 ioctl(4, SIOCINQ, [5]) = 0
+
+// Overlapping multi-byte payload + FIN ending at rcv_nxt + 1 must be ignored.
++.01 < F. 2:7(5) ack 1 win 32792
+  +0 %{ assert tcpi_state == TCP_CLOSE_WAIT, tcpi_state }%
+  +0 ioctl(4, SIOCINQ, [5]) = 0
+
+// Overlapping post-FIN payload without FIN must also be ignored (no RST).
++.01 < P. 6:8(2) ack 1 win 32792
+  +0 %{ assert tcpi_state == TCP_CLOSE_WAIT, tcpi_state }%
+  +0 ioctl(4, SIOCINQ, [5]) = 0
+
+// Pure retransmitted FIN (seq < rcv_nxt, end_seq == rcv_nxt) must still
+// trigger D-SACK and an immediate ACK.
++.01 < F. 6:6(0) ack 1 win 32792
+  +0 > . 1:1(0) ack 7 <nop,nop,sack 6:7>
+  +0 ioctl(4, SIOCINQ, [5]) = 0
+
+// Drain the 5 bytes and verify clean EOF with SIOCINQ == 0.
+  +0 read(4, ..., 100) = 5
+  +0 ioctl(4, SIOCINQ, [0]) = 0
+  +0 read(4, ..., 100) = 0
+  +0 ioctl(4, SIOCINQ, [0]) = 0
+
+// Transition to TCP_LAST_ACK and repeat post-FIN checks.
+  +0 shutdown(4, SHUT_WR) = 0
+  +0 > F. 1:1(0) ack 7
+  +0 %{ assert tcpi_state == TCP_LAST_ACK, tcpi_state }%
+
++.01 < F. 6:7(1) ack 1 win 32792
+  +0 %{ assert tcpi_state == TCP_LAST_ACK, tcpi_state }%
+  +0 ioctl(4, SIOCINQ, [0]) = 0
+
++.01 < P. 6:8(2) ack 1 win 32792
+  +0 %{ assert tcpi_state == TCP_LAST_ACK, tcpi_state }%
+
+// Pure retransmitted FIN in TCP_LAST_ACK still gets D-SACK and ACK.
++.01 < F. 6:6(0) ack 1 win 32792
+  +0 > . 2:2(0) ack 7 <nop,nop,sack 6:7>
+
+// Final ACK completes TCP_LAST_ACK -> TCP_CLOSE.
++.01 < . 7:7(0) ack 2 win 32792
+  +0 %{ assert tcpi_state == TCP_CLOSE, tcpi_state }%
+  +0 close(4) = 0
+  +0 close(3) = 0
+
+// ------------------------------------------------------------------
+// Test 2: TCP_CLOSING (simultaneous close)
+// ------------------------------------------------------------------
+  +0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
+  +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
+  +0 bind(3, ..., ...) = 0
+  +0 listen(3, 1) = 0
+
+  +0 < S 0:0(0) win 32792 <mss 1000,sackOK,nop,nop>
+  +0 > S. 0:0(0) ack 1 <...>
++.01 < . 1:1(0) ack 1 win 32792
+  +0 accept(3, ..., ...) = 4
+
+  +0 shutdown(4, SHUT_WR) = 0
+  +0 > F. 1:1(0) ack 1
+  +0 %{ assert tcpi_state == TCP_FIN_WAIT1, tcpi_state }%
+
+// Simultaneous FIN from peer transitions server to TCP_CLOSING (rcv_nxt = 2).
++.01 < F. 1:1(0) ack 1 win 32792
+  +0 > . 2:2(0) ack 2
+  +0 %{ assert tcpi_state == TCP_CLOSING, tcpi_state }%
+
+// Overlapping post-FIN segments in TCP_CLOSING must be ignored.
++.01 < F. 1:2(1) ack 1 win 32792
+  +0 %{ assert tcpi_state == TCP_CLOSING, tcpi_state }%
+  +0 ioctl(4, SIOCINQ, [0]) = 0
+
++.01 < P. 1:3(2) ack 1 win 32792
+  +0 %{ assert tcpi_state == TCP_CLOSING, tcpi_state }%
+
+// Pure retransmitted FIN in TCP_CLOSING still gets D-SACK and ACK.
++.01 < F. 1:1(0) ack 1 win 32792
+  +0 > . 2:2(0) ack 2 <nop,nop,sack 1:2>
+
+// Final ACK transitions TCP_CLOSING -> TCP_TIME_WAIT (socket closes).
++.01 < . 2:2(0) ack 2 win 32792
+  +0 %{ assert tcpi_state == TCP_CLOSE, tcpi_state }%
+  +0 close(4) = 0
+  +0 close(3) = 0
+
+// ------------------------------------------------------------------
+// Test 3: TCP_FIN_WAIT2 with RCV_SHUTDOWN still accepts overlapping
+// retransmission carrying the peer's initial FIN.
+// ------------------------------------------------------------------
+  +0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
+  +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
+  +0 bind(3, ..., ...) = 0
+  +0 listen(3, 1) = 0
+
+  +0 < S 0:0(0) win 32792 <mss 1000,sackOK,nop,nop>
+  +0 > S. 0:0(0) ack 1 <...>
++.01 < . 1:1(0) ack 1 win 32792
+  +0 accept(3, ..., ...) = 4
+
+  +0 < P. 1:11(10) ack 1 win 32792
+   * > . 1:1(0) ack 11
+  +0 read(4, ..., 100) = 10
+
+  +0 shutdown(4, SHUT_RDWR) = 0
+  +0 > F. 1:1(0) ack 11
+  +0 %{ assert tcpi_state == TCP_FIN_WAIT1, tcpi_state }%
+
++.01 < . 11:11(0) ack 2 win 32792
+  +0 %{ assert tcpi_state == TCP_FIN_WAIT2, tcpi_state }%
+
+// Retransmitted last byte + initial FIN (end_seq - fin == rcv_nxt) must be
+// accepted without RST and move to TIME_WAIT.
++.01 < F. 10:11(1) ack 2 win 32792
+  +0 > . 2:2(0) ack 12 <nop,nop,sack 10:11>
+  +0 %{ assert tcpi_state == TCP_CLOSE, tcpi_state }%
+  +0 close(4) = 0
+  +0 close(3) = 0
-- 
2.43.0


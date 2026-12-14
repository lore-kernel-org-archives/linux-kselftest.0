Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273919;
	b=I0tyPINOqnFjuG2MkJByonbqa2bErHWMRg8hCOocqTvSCrGsMdhk0YZ7IUjs3kfrxojO
	 GRhNzVqDDRXB3GAl6gGGkYN5uMgebOK2QyIvjBojKbUV0K6x0AlJEqFPEmfWfolmswSxB
	 U49nAvTIDs0GC+zd+PMqdGVanlluw6ZpeDrSFcqY56vr0o0zGVTfED+HOLVLTz8hlP9Zp
	 KV+0+2IHVzLIAU5hpYrM5KcfBIlSr0hcq/cV19skNdqmI6AYr1tTNOOi5Wl0eVVIM1Ej9
	 lIueZEd2i3ic88fA4QnRoFU86XI0KiHOGidBNH+qYeahXEQuIdq3A3tqCb2hDn+pU/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273919;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VYMegqKM5HjPdw0jrK0crzgJ2CqT4vnQ53GCI3ZB45k=;
	b=spRXxWeXUQguDySpi99S8GUyFEOKdVnZmboSZRwkuLzqamsnWHHkSfBglGlBSOptDOfk
	 Qk23fmMUrogRFzng0fKKi3/ybCg1MZrLURCoZMja4Okn5/2UdsuNde2SvVseTb6K4ijW7
	 85uMHm0D2qQB3wBPZYu1dhKWpYGM0MQGKs6hO3DzdzD74X3milwlMYZWUAH9G4oZ7h7MX
	 XEkxr5VfEJG/U/n4fO6ZNP8p0ynzshaqpjAZVJUDbgvRSqAYaQATti2YYOkZQrULy6L3P
	 CFcWMTITU/zC6oycMRlQv06SOpBDkMkax/qg4U0DMk7Mpozu+vtyBjh6HygBHaVeH8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0WxGZ7w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B39606A339;
	Mon, 14 Dec 2026 18:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0WxGZ7w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797273919;
	b=HevZ2L6sz0kKSpKRmP8RTBgWaqRkum7P6pxGJq1Q7hN7az6fcbMVhwA5lDsUksH5s2N/
	 3xwparsZ6JEByDLbx/O0O8Zj9ThMYAuLfxN0uOdYt3Hp5VrgVACGvBHzrAGjYWRFrUQIc
	 23NFKS37hpF2zDuXXuImQ96aiiolL6uFgITabYCGNs6RkyJskkIejiGOXj4Wy0SU+X4Af
	 YRaJn851mbRDzNY+s/6skX8NF6zhSamCGH3NgNRJ22LLsFXr37ppgDWQGcyW/8WJYe3Vm
	 Rnt+pRbrj044HqMINT905jS6KekweQNpZ48rAo5tfXzOdgbZvxwbiK1YnjeRvV+JbzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797273919;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VYMegqKM5HjPdw0jrK0crzgJ2CqT4vnQ53GCI3ZB45k=;
	b=MKcSUiMkk1xzp8bJUM25sPzXQwmiWNKY7NKMw3wzq3EW/Tr47YD8G0mPNnQdAB+EO/U1
	 XHbYyU5yKe2czj/ozmbdjAhA03wdUe21fQbzCzC8i4HAzKvUWvWYClEhJneiQS87V69uG
	 OajQVB4P3DqSJ5eO9BRKGzj/OVzV7BysNQfA+TEfMYf3y3N3WszPxlyTb1jKZ4CpoYL9n
	 nFyi52UpKVindkC/1V0dFFs3xZJA76TtGmGezI9jElmBrfblvdYQHwTcqC1Af2YSbM22L
	 ejvwq2n1XJpUMbLK/A8fuYahxsCoL8M/W80M+xBQnf58+7QoBWUOMkI9hJ0PyiAua/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79CC21F01566;
	Mon, 14 Dec 2026 18:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273919;
	bh=VYMegqKM5HjPdw0jrK0crzgJ2CqT4vnQ53GCI3ZB45k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e0WxGZ7w417WjlxC42bhzek1aYgiz0/Wa6pz9HlCt7/es7Iw/+l76C2lal1lDBC39
	 3FaBjklTUrHURcA75k2MePRzW9bLZ1qXLTLeKXdI8kTlDi+Hc8Ksx6UDAATJZ7rpoG
	 fnS+a+aNS+e5lkFeYV/zRq+rtZe3EGCJEBUPRxzzTSUDKhY1B5H4dunhgUrWlYSPIi
	 EWHyNqFqHgUtcLAzYnvJGyyPYKKBFIa10nXRa235w32opLpJ2zfxrePFqKr/WmnsVo
	 KBABQ8QUM8AsqmVtC0ka85FecOgXwEZz4bmzFcGCqdGHgkyWhdVYKBgbEHJM8GvlFc
	 XOf2UPVpdRsuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 09B7953CDD;
	Mon, 14 Dec 2026 18:45:18 +0000 (UTC)
From: Tobias Wiesing via B4 Relay <devnull+tobias.hueske.digital@kernel.org>
Date: Mon, 14 Dec 2026 19:45:15 +0100
Subject: [PATCH net 2/2] selftests/net: packetdrill: add a TSecr test for
 ACKs of a request socket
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
Message-Id: <20261214-tsecr-reqsk-ack-v1-2-de83533e284d@hueske.digital>
References: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital>
In-Reply-To: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital>
To: Eric Dumazet <edumazet@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Tobias Wiesing <tobias@hueske.digital>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797273916; l=2015;
 i=tobias@hueske.digital; s=20261214; h=from:subject:message-id;
 bh=G4+oik5+1Chbcp9op0R+elRWKp0RwdMwg9maJLRqHdw=;
 b=zsiOd5bpUI2RF3JAZVixW/15WaKaNLP1+MD3cxstX8U/o4Iuin4mKGjaKgHkH+w+BBIU2pzLp
 VTV5hovgwovCHO6EDv81EiSE6JSekNkuFSIQv4TKFKd3DKy0Q7CFZXe
X-Developer-Key: i=tobias@hueske.digital; a=ed25519;
 pk=lB2Y4ypQoRXtPVaWuTqeApFTGBeNRUtOBOkAd6ysrGE=
X-Endpoint-Received: by B4 Relay for tobias@hueske.digital/20261214 with
 auth_id=1877
X-Original-From: Tobias Wiesing <tobias@hueske.digital>
Reply-To: tobias@hueske.digital
Content-Transfer-Encoding: 7bit

From: Tobias Wiesing <tobias@hueske.digital>

A request socket held in SYN_RECV by TCP_DEFER_ACCEPT answers a
keepalive probe with an ACK that carries a new TSval. Data that echoes
it must complete the connection.

Without the previous patch the data is dropped and accept() returns
EAGAIN, for ipv4, ipv4-mapped-ipv6 and ipv6.

Signed-off-by: Tobias Wiesing <tobias@hueske.digital>
---
 .../net/packetdrill/tcp_ts_tsecr_reqsk_ack.pkt     | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/tools/testing/selftests/net/packetdrill/tcp_ts_tsecr_reqsk_ack.pkt b/tools/testing/selftests/net/packetdrill/tcp_ts_tsecr_reqsk_ack.pkt
new file mode 100644
index 00000000000..0910fdf367d
--- /dev/null
+++ b/tools/testing/selftests/net/packetdrill/tcp_ts_tsecr_reqsk_ack.pkt
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0
+//
+// A request socket answers an out-of-window segment, such as a keepalive
+// probe, with an ACK that carries a new TSval. A segment that echoes it
+// must pass the TSecr check of the request socket.
+
+`./defaults.sh`
+
+    0 socket(..., SOCK_STREAM|SOCK_NONBLOCK, IPPROTO_TCP) = 3
+   +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
+   +0 setsockopt(3, SOL_TCP, TCP_DEFER_ACCEPT, [5], 4) = 0
+   +0 bind(3, ..., ...) = 0
+   +0 listen(3, 1) = 0
+
+   +0 < S 0:0(0) win 20000 <mss 1000,sackOK,TS val 100 ecr 0>
+   +0 > S. 0:0(0) ack 1 <mss 1460,sackOK,TS val 100 ecr 100>
+
+// TCP_DEFER_ACCEPT drops the bare ACK: the request stays in SYN_RECV.
+  +.1 < . 1:1(0) ack 1 win 20000 <nop,nop,TS val 200 ecr 100>
+
+// A keepalive probe, one byte below the window, gets an ACK with a newer TSval.
+  +.1 < . 0:0(0) ack 1 win 20000 <nop,nop,TS val 300 ecr 100>
+   +0 > . 1:1(0) ack 1 <nop,nop,TS val 300 ecr 100>
+
+// Data that echoes that TSval completes the connection.
+  +.1 < P. 1:11(10) ack 1 win 20000 <nop,nop,TS val 400 ecr 300>
+   +0 accept(3, ..., ...) = 4
+   +0 read(4, ..., 10) = 10
+   +0 close(4) = 0
+   +0 close(3) = 0

-- 
Git-157)



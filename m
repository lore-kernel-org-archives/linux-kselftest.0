Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=189.12.113.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663357;
	b=MxY0A2Bt0nMegyFPn4X4o+CpOhIkXwoV4QeWjRGPObDBTMaEVSaG3h+rUkQonLsLP7Td
	 rviRfaEQVavne/KEDhRk42N5G2d35hREYrO7i69eHpryx7M+Iyx4bvbh+4d7q7abtUIta
	 H8/DdmSGNFaDNH07OAf65d7AOmlmdO56MBRP0Q7jEtuvMoV0w+8814zNjmc1YqfG4XCHT
	 rcU86CcoqBYV6RVCBiRQZ+vub4lPBSnH2aeMuj7TZDK3xDgjztOs3RwALIbUiuzWB72bE
	 M4KhKqq3Vww5ouj1EPhq3XR9E4u866k3ifBVyTQ/+SBITifCZNMUOuxCmh6ORgNByeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663357;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version;
	bh=9glg7OSjhWtDWfPoONQ9arwbPgVU7blT8PbuENoHQ7I=;
	b=0xhn4lBWMnNt3sG7qSH8sf8xw6SiEMko4b1nx9Ll2zADZRNsF3KBNItRumKV7gIHZLyI
	 YJmRBsctpEtFpZgZwA68I71k+viWbUjFhcbkW0sYFy02paikEJnLLwGAzoyCXz4daF9zO
	 VAV2ABQ89yW90UUFQeJUhfEwFpS+ArMHEwjaOM7san/iYYxeKwFJMwn16HmBb93+XQVPE
	 WCqSIdFcXRqr64dYm/ZxgN9ssXFiyVEX8Xvm8u4Wm3ryOXWCwK6ba0iTN3YhoDlutDVsr
	 GJr6khpynkP+KnvJu7m7h8U/2ushg44oQUv+0Ao8v5+Px9lHt7SRURZTWYtXz7B9pkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=marliere.net;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=jb5+iF+P;
	arc=none smtp.remote-ip=189.12.113.213
Received: from mail.marliere.net (srv2254331.hstgr.cloud [189.12.113.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEC7606A684;
	Wed, 30 Dec 2026 20:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CEC7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marliere.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=jb5+iF+P
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B3A65E34D3;
	Wed, 30 Dec 2026 20:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1798661483;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=9glg7OSjhWtDWfPoONQ9arwbPgVU7blT8PbuENoHQ7I=;
	b=jb5+iF+PDev7XuFidja+a9Xp5ZTabVqvUUAbMq/sRIT8urhN3lrqJTbT7o4n4uzb6cOPh4
	fG4TkNP0Fqiyft4uFvQktZzkrbzGgJIZ3wGT+ztCE1twhvJdBdWvlmtGMOo/eyxr2hjEqO
	3MpZEhCmYdn1P0RYvZCJZilp2U5INl8WR+T4LWhmPkqpx09rP5yKYkLF8cXJ5kRNmCKduS
	vfnN5Ro0xzw0Xaaotn293x8SgCXFFihObPBjQr2fphYB89zOCA7SNKWr4p77dn98ASwSWw
	eFWCpE/n9qQgm41yR2x+UUhvv0pzydFPGp1JdjWB6nVsi+sP39XDQQSb+3fs3Q==
From: =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
Date: Wed, 30 Dec 2026 17:11:13 -0300
Subject: [PATCH 6/6] selftests: net: fib_tests: Wait for the mangle test
 server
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-selftests-net-sporadic_fixes-v1-6-9ab985826116@marliere.net>
References: <20261230-selftests-net-sporadic_fixes-v1-0-9ab985826116@marliere.net>
In-Reply-To: <20261230-selftests-net-sporadic_fixes-v1-0-9ab985826116@marliere.net>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798661473; l=2910;
 i=ricardo@marliere.net; h=from:subject:message-id;
 bh=MbluSb/iE9SA2OvtQUVQQa28xeWy7XZOBvvpTm4D3cQ=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgguRCc5X8/UX9M40lkMnr//aFGOhce
 x5ezt8MFNUFlqYAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QHIloaJtnBOi2EoY5LGFIpaKJWcdpbcXMTUHzgT5vtleCdOsJs5xWfi8vhNT1skYMJnc/kDEB9v
 UKvsp136C0AE=
X-Developer-Key: i=ricardo@marliere.net; a=openssh;
 fpr=SHA256:pzhe0fJpYLz+3cZ33FFPhIfaUElk9CXPFFXmalIH+1g
X-Last-TLS-Session-Version: TLSv1.3

The IPv4 and IPv6 mangling tests start a background socat UDP server and,
right after the last client send, require its output file to hold three
lines. The client exits 0 even if a datagram is not delivered, and nothing
waits for the server to bind or to write the file. If delivery is late, the
check fails although all client-side checks passed:

 TEST:     Connection with correct parameters - no mangling          [ OK ]
 TEST:     Connection check - server side                            [FAIL]

This was seen once in a CI run and passed on rerun. Adding netem delay on
the client's egress reproduces it: 400 ms passed in 10 of 10 runs, 700 ms
failed in 10 of 10, and the file had three lines shortly after the check.

Wait for the listener before sending and poll the file for up to 5 seconds
instead of reading it once.

Other net selftests already wait for a listener or poll with slowwait()
instead of using a fixed delay, e.g.:

 commit 4acffb66630a ("selftests: net: explicitly wait for listener ready")
 commit dc170da3347e ("selftests: net: Wait for netserver to launch")
 commit 2f186dd5585c ("selftests: Replace sleep with slowwait")

Signed-off-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
---
 tools/testing/selftests/net/fib_tests.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/fib_tests.sh b/tools/testing/selftests/net/fib_tests.sh
index 84d7b5cd15ea..e2bc2b2f23bb 100755
--- a/tools/testing/selftests/net/fib_tests.sh
+++ b/tools/testing/selftests/net/fib_tests.sh
@@ -2529,6 +2529,7 @@ ipv4_mangle_test()
 
 	local tmp_file=$(mktemp)
 	ip netns exec $ns2 socat UDP4-LISTEN:54321,fork $tmp_file &
+	wait_local_port_listen $ns2 54321 udp
 
 	# Add a FIB rule and a route that will direct our connection to the
 	# listening server.
@@ -2559,7 +2560,7 @@ ipv4_mangle_test()
 	log_test $? 0 "    Connection with correct parameters - no mangling"
 
 	# Verify connections were indeed successful on server side.
-	[[ $(cat $tmp_file | wc -l) -eq 3 ]]
+	slowwait 5 sh -c "[ \$(wc -l < $tmp_file) -eq 3 ]"
 	log_test $? 0 "    Connection check - server side"
 
 	$IP route del unreachable 172.16.101.2/32
@@ -2587,6 +2588,7 @@ ipv6_mangle_test()
 
 	local tmp_file=$(mktemp)
 	ip netns exec $ns2 socat UDP6-LISTEN:54321,fork $tmp_file &
+	wait_local_port_listen $ns2 54321 udp
 
 	# Add a FIB rule and a route that will direct our connection to the
 	# listening server.
@@ -2617,7 +2619,7 @@ ipv6_mangle_test()
 	log_test $? 0 "    Connection with correct parameters - no mangling"
 
 	# Verify connections were indeed successful on server side.
-	[[ $(cat $tmp_file | wc -l) -eq 3 ]]
+	slowwait 5 sh -c "[ \$(wc -l < $tmp_file) -eq 3 ]"
 	log_test $? 0 "    Connection check - server side"
 
 	$IP -6 route del unreachable 2001:db8:101::2/128

-- 
2.98.0


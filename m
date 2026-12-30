Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=189.12.113.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663357;
	b=JmNQQf+6zpttBnFcpGq9j5irJ5zu3RTFS0y95i0kdcW3ENl7Ltg9TtZaYZcIiEdkpeh7
	 kQDv1HI5C4Hkq8vVtVLxcD3qSf0+VABLj5huEOinnD0Z9y5J4kwTbQaMWY1WbE6+n3C/q
	 fxoV62LvLZy8AszMF+1Xx6I/HJWUcLkPr9Qo7BLxupQB1pZJ7GnccexywV2NyEifmdVKK
	 lVlFMSJzmMuGK9F3wTvmC3QuCr727WMyGMe1sRdwhySf5S9dwDfzrLDtKDkvgrtT/fbgC
	 IkxoHTX98aOhH3+7GaYV2toApZ/DpZ2VwJG8Zj/BLVnmjZTJhVeLRTD3vNu+etSkOoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663357;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version;
	bh=u9UnEWPHuCXwmBvFaZ8UoZiPy7LNbxBNpyOF74AM9nQ=;
	b=BEEugtsf8B3HfXp7fbgEUSM4un4I+6qIWGr8o65YfNRFubpoqJdJYg+vvU04IQN1BgLU
	 M5VHPQHr0nT0y57vxuPm1nBGz50ocC+NS3DdPbzkeFQDqnyzdFuVrLxsHEQUphGwP0sNn
	 zYi/Kc3EKlRcc1yHWJ68uho7DgqBCN4XWqE87DgOyKlhLYcqNE13HWupdmPZsOMwOD7hY
	 VeCqWPWEj9b1veiVFBeSZ7ZG5asjl+R9hREPNnDVBfSy64MfKabJPNPBbbmjTC1YZ9aC5
	 4WguK3prrKYEmvWRvmWYG7hoPOfuuNbQoKosHktwUQXalHNojL0wx7OZUyeaNNw0M6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=marliere.net;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=X+fRkG7O;
	arc=none smtp.remote-ip=189.12.113.213
Received: from mail.marliere.net (srv2254331.hstgr.cloud [189.12.113.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFFC606A685;
	Wed, 30 Dec 2026 20:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFFC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marliere.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=X+fRkG7O
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7986DE34CA;
	Wed, 30 Dec 2026 20:11:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1798661481;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=u9UnEWPHuCXwmBvFaZ8UoZiPy7LNbxBNpyOF74AM9nQ=;
	b=X+fRkG7O/6GpmtMNYCM5gDfoZHCXC7DjSSzGZj+gCQUpbwCKhfmYxhDVDkG7dpyyXSeT4Z
	YeDJOgQBNXyKJ+69+ywZyjb2IOd+BlAPM96Un8aG/e8QQJQU0ZchoJmzzIUzex0MDv3/2c
	YsHnmtz2AycnZEUHzXT469HgKY1biANx7kehDAzo3S0bm7JLxwbKBvHK6n+LDcAokopCWd
	/gmZLs2+xYCJi/1DlnNzl0lzgsCew3ULPsaJmbv3l0Eb94w5jP4F73hnkMhFJU6gLCFvWG
	jcDkszGpKEdYm+dnuJgp5tR79Eh+M6x/EHTHLYQmyoD9FN1hhgsHEhRZWQNJtg==
From: =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
Date: Wed, 30 Dec 2026 17:11:09 -0300
Subject: [PATCH 2/6] selftests: forwarding: bridge_locked_port: Flush
 neighbours in MAB test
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
Message-Id: <20261230-selftests-net-sporadic_fixes-v1-2-9ab985826116@marliere.net>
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
X-Developer-Signature: v=1; a=openssh-sha256; t=1798661473; l=1915;
 i=ricardo@marliere.net; h=from:subject:message-id;
 bh=jr0Zy9n/0dKDEhECRC9ZmeCm5tdoIHmeQi7otAc0Ing=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgguRCc5X8/UX9M40lkMnr//aFGOhce
 x5ezt8MFNUFlqYAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QAGVMq9/Mr3aDumkM3j8JV8hOOJVzgvZaG5jjLmwUNDYCmnDMVbLU2bTdYl+liOgwBwlwWgaC+1
 ik8BX2Ga07wk=
X-Developer-Key: i=ricardo@marliere.net; a=openssh;
 fpr=SHA256:pzhe0fJpYLz+3cZ33FFPhIfaUElk9CXPFFXmalIH+1g
X-Last-TLS-Session-Version: TLSv1.3

locked_port_mab() intermittently fails at "Ping did not work after
replacing FDB entry".

At failure, $h1's entry for 192.0.2.2 is INCOMPLETE with all probes used.
The ping before the FDB replace, which is expected to fail, sent them. The
verifying ping's packets are queued behind that entry and no new probe is
sent. When the entry becomes FAILED, the queued packets get a host
unreachable error, and ping exits after about half a second, well before
its 5 second deadline:

 From 192.0.2.1 icmp_seq=1 Destination Host Unreachable
 5 packets transmitted, 0 received, +1 errors, 100% packet loss

Looping the ipv4, ipv6 and vlan subtests followed by the MAB sequence
reproduced this in 41 of 200 iterations on one kernel and 2 of 100 on a
later one. Every failure had this state, while 22 iterations that started
from a FAILED entry passed.

Flush $h1's neighbour cache right before the verifying ping, so that it
resolves 192.0.2.2 from a new entry.

Signed-off-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
---
 tools/testing/selftests/net/forwarding/bridge_locked_port.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/net/forwarding/bridge_locked_port.sh b/tools/testing/selftests/net/forwarding/bridge_locked_port.sh
index c62331b2e006..7df19e333c00 100755
--- a/tools/testing/selftests/net/forwarding/bridge_locked_port.sh
+++ b/tools/testing/selftests/net/forwarding/bridge_locked_port.sh
@@ -202,6 +202,11 @@ locked_port_mab()
 
 	bridge fdb replace `mac_get $h1` dev $swp1 master static
 
+	# The ping above may leave $h1's neighbour entry for 192.0.2.2
+	# incomplete with all probes used. Packets queued behind it get a
+	# host unreachable error when it fails, so start from a new entry.
+	ip neigh flush dev $h1
+
 	ping_do $h1 192.0.2.2
 	check_err $? "Ping did not work after replacing FDB entry"
 

-- 
2.98.0

